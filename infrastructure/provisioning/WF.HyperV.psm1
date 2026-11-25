#requires -Version 5.1
Set-StrictMode -Version Latest

function Import-WFConfiguration {
    [CmdletBinding()]
    param([Parameter(Mandatory)][string]$Path)
    $data = Import-PowerShellDataFile -LiteralPath $Path -ErrorAction Stop
    Test-WFConfiguration -Configuration $data
    return $data
}

function Test-WFConfiguration {
    param([Parameter(Mandatory)][System.Collections.IDictionary]$Configuration)
    $types = @{
        SchemaVersion = 'Integer'; Name = 'String'; Generation = 'Integer'
        ProcessorCount = 'Integer'; MemoryStartupBytes = 'Integer'; DynamicMemoryEnabled = 'Boolean'
        VhdSizeBytes = 'Integer'; VhdType = 'String'; InfrastructureRoot = 'String'; IsoPath = 'String'
        IsoExpectedSha256 = 'String'; SwitchName = 'String'; SecureBootEnabled = 'Boolean'
        SecureBootTemplate = 'String'; AutomaticCheckpointsEnabled = 'Boolean'; AutomaticStartAction = 'String'
    }
    foreach ($key in $Configuration.Keys) {
        if (-not $types.ContainsKey($key)) { throw "Unknown configuration property: $key" }
    }
    foreach ($key in $types.Keys) {
        if (-not $Configuration.Contains($key)) { throw "Missing configuration property: $key" }
        $value = $Configuration[$key]
        switch ($types[$key]) {
            'Integer' {
                if ($value -isnot [int] -and $value -isnot [long]) { throw "$key must be an integer, not a string or floating point number." }
            }
            'Boolean' { if ($value -isnot [bool]) { throw "$key must be Boolean." } }
            'String' {
                if ($value -isnot [string] -or ($key -ne 'IsoExpectedSha256' -and [string]::IsNullOrWhiteSpace($value))) { throw "$key must be a nonempty string." }
            }
        }
    }
    if ($Configuration.SchemaVersion -ne 1 -or $Configuration.Generation -ne 2) { throw 'Only schema 1 and generation 2 are supported.' }
    if ($Configuration.Name -notmatch '^[A-Za-z0-9][A-Za-z0-9_-]{0,62}$') { throw 'Invalid VM name.' }
    if ($Configuration.ProcessorCount -lt 1 -or $Configuration.ProcessorCount -gt 64) { throw 'ProcessorCount must be 1..64.' }
    if ($Configuration.MemoryStartupBytes -lt 512MB -or $Configuration.MemoryStartupBytes -gt 1TB -or $Configuration.MemoryStartupBytes % 1MB -ne 0) { throw 'Memory must be 512 MiB..1 TiB in whole MiB.' }
    if ($Configuration.VhdSizeBytes -lt 1GB -or $Configuration.VhdSizeBytes -gt 64TB -or $Configuration.VhdSizeBytes % 1MB -ne 0) { throw 'Disk must be 1 GiB..64 TiB in whole MiB.' }
    if ($Configuration.DynamicMemoryEnabled -or $Configuration.VhdType -cne 'Dynamic') { throw 'This version supports fixed memory and Dynamic VHDX only.' }
    if ($Configuration.AutomaticCheckpointsEnabled -or $Configuration.AutomaticStartAction -cne 'Nothing') { throw 'Automatic checkpoints and automatic start are not supported.' }
    if ($Configuration.SecureBootTemplate -notin @('MicrosoftUEFICertificateAuthority', 'MicrosoftWindows')) { throw 'Unsupported Secure Boot template.' }
    if ($Configuration.IsoExpectedSha256 -ne '' -and $Configuration.IsoExpectedSha256 -notmatch '^[A-Fa-f0-9]{64}$') { throw 'Invalid expected SHA256.' }
    $repository = [IO.Path]::GetFullPath((Join-Path $PSScriptRoot '..\..')).TrimEnd('\')
    $target = Join-Path $Configuration.InfrastructureRoot $Configuration.Name
    $paths = @{
        InfrastructureRoot = $Configuration.InfrastructureRoot; IsoPath = $Configuration.IsoPath
        ContainerPath = $target; ConfigurationPath = (Join-Path $target $Configuration.Name)
        VhdPath = (Join-Path $target ($Configuration.Name + '.vhdx'))
    }
    foreach ($key in $paths.Keys) {
        $value = $paths[$key]
        if ($value -notmatch '^[A-Za-z]:\\' -or $value -match '[*?\[\]]|(^|\\)\.\.?($|\\)' -or $value.Substring(2).Contains(':')) { throw "Unsafe local absolute path: $key" }
        if ($value -match '[<>|"\x00-\x1F]') { throw "Invalid characters in path: $key" }
        foreach ($segment in ($value.Substring(3).TrimEnd('\') -split '\\')) {
            if ($segment -match '[. ]$|^(?i:CON|PRN|AUX|NUL|COM[1-9]|LPT[1-9])(?:\..*)?$') { throw "Ambiguous or reserved path component: $key" }
        }
        $full = [IO.Path]::GetFullPath($value).TrimEnd('\')
        if ($full.Equals($repository, [StringComparison]::OrdinalIgnoreCase) -or $full.StartsWith($repository + '\', [StringComparison]::OrdinalIgnoreCase)) { throw "$key must be outside the repository." }
        if ($key -eq 'InfrastructureRoot' -and ($full.Length -le 3 -or $full -match '(?i)(^|\\)\.git($|\\)')) { throw 'Infrastructure root cannot be a drive root or .git path.' }
        if ($key -eq 'IsoPath' -and [IO.Path]::GetExtension($full) -ine '.iso') { throw 'IsoPath must reference an ISO.' }
    }
    $target = Join-Path $Configuration.InfrastructureRoot $Configuration.Name
    if ($Configuration.IsoPath.StartsWith($target.TrimEnd('\') + '\', [StringComparison]::OrdinalIgnoreCase)) { throw 'ISO cannot be inside the new VM directory.' }
}

function New-WFCheck {
    param([string]$Property, $Expected, $Observed, [bool]$Matches, [string]$Description = '')
    [pscustomobject]@{
        Property = $Property; Expected = $Expected; Observed = $Observed
        Status = $(if ($Matches) { 'PASS' } else { 'BLOCKED' }); Description = $Description
    }
}

function Get-WFCommandRequirements {
    @{
        'Get-VM' = @('Name'); 'Get-VMSwitch' = @('Name')
        'Get-VMProcessor' = @('VM'); 'Get-VMMemory' = @('VM')
        'Get-VMHardDiskDrive' = @('VM'); 'Get-VHD' = @('Path')
        'Get-VMNetworkAdapter' = @('VM'); 'Get-VMFirmware' = @('VM'); 'Get-VMDvdDrive' = @('VM')
        'New-VM' = @('Name', 'Generation', 'MemoryStartupBytes', 'Path', 'NoVHD', 'SwitchName')
        'New-VHD' = @('Path', 'SizeBytes', 'Dynamic')
        'Add-VMHardDiskDrive' = @('VMName', 'Path', 'ControllerType', 'ControllerNumber', 'ControllerLocation')
        'Set-VMProcessor' = @('VMName', 'Count'); 'Set-VMMemory' = @('VMName', 'DynamicMemoryEnabled', 'StartupBytes')
        'Set-VMFirmware' = @('VMName', 'EnableSecureBoot', 'SecureBootTemplate', 'BootOrder')
        'Add-VMDvdDrive' = @('VMName', 'Path', 'ControllerNumber', 'ControllerLocation')
        'Set-VM' = @('Name', 'AutomaticCheckpointsEnabled', 'AutomaticStartAction')
    }
}

function Test-WFAncestors {
    param([string]$Path)
    $current = [IO.Path]::GetFullPath($Path)
    while ($current) {
        if (Test-Path -LiteralPath $current) {
            $item = Get-Item -LiteralPath $current -Force -ErrorAction Stop
            if ($item.Attributes -band [IO.FileAttributes]::ReparsePoint) { return $false }
        }
        $current = [IO.Path]::GetDirectoryName($current)
    }
    return $true
}

function Get-WFPathSafetyChecks {
    param([System.Collections.IDictionary]$Configuration)
    $target = Join-Path $Configuration.InfrastructureRoot $Configuration.Name
    $paths = [ordered]@{
        ContainerPath = $target
        ConfigurationPath = (Join-Path $target $Configuration.Name)
        VhdPath = (Join-Path $target ($Configuration.Name + '.vhdx'))
        IsoPath = $Configuration.IsoPath
    }
    foreach ($key in $paths.Keys) {
        $safe = Test-WFAncestors $paths[$key]
        New-WFCheck ($key + 'Safe') 'No reparse point in path or ancestors' $paths[$key] $safe
    }
}

function Get-WFHostState {
    param([System.Collections.IDictionary]$Configuration)
    $checks = New-Object System.Collections.Generic.List[object]
    $target = Join-Path $Configuration.InfrastructureRoot $Configuration.Name
    $vhdPath = Join-Path $target ($Configuration.Name + '.vhdx')
    $state = @{
        Checks = $checks; VmExists = $false; Observed = $null; InventoryComplete = $false
        TargetExists = $false; VhdExists = $false; FreeMemoryBytes = 0L; FreeDiskBytes = 0L
        CpuCount = 0; TotalMemoryBytes = 0L; IsoSha256 = $null; IsoProvenance = 'Not verified'
    }
    $checks.Add((New-WFCheck 'Windows' 'Win32NT' ([Environment]::OSVersion.Platform.ToString()) ([Environment]::OSVersion.Platform -eq 'Win32NT')))
    $checks.Add((New-WFCheck 'PowerShell' '>=5.1' $PSVersionTable.PSVersion.ToString() ($PSVersionTable.PSVersion -ge [version]'5.1')))
    try {
        $principal = New-Object Security.Principal.WindowsPrincipal([Security.Principal.WindowsIdentity]::GetCurrent())
        $checks.Add((New-WFCheck 'Administrator' $true ($principal.IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)) ($principal.IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator))))
        $computer = Get-CimInstance Win32_ComputerSystem -ErrorAction Stop
        $os = Get-CimInstance Win32_OperatingSystem -ErrorAction Stop
        $state.CpuCount = [int]$computer.NumberOfLogicalProcessors
        $state.TotalMemoryBytes = [long]$computer.TotalPhysicalMemory
        $state.FreeMemoryBytes = [long]$os.FreePhysicalMemory * 1KB
        $checks.Add((New-WFCheck 'WindowsVersion' '>=10.0' $os.Version ([version]$os.Version -ge [version]'10.0')))
        $checks.Add((New-WFCheck 'HypervisorPresent' $true $computer.HypervisorPresent ([bool]$computer.HypervisorPresent)))
        $drive = [IO.Path]::GetPathRoot($target).TrimEnd('\')
        $volume = Get-CimInstance Win32_LogicalDisk -Filter ("DeviceID='" + $drive + "'") -ErrorAction Stop
        if ($null -eq $volume) { throw 'Target volume not found.' }
        $state.FreeDiskBytes = [long]$volume.FreeSpace
        $checks.Add((New-WFCheck 'TargetVolume' 'Local fixed disk' $volume.DriveType ($volume.DriveType -eq 3)))
        $state.TargetExists = Test-Path -LiteralPath $target
        $state.VhdExists = Test-Path -LiteralPath $vhdPath
        $parentExists = Test-Path -LiteralPath $Configuration.InfrastructureRoot -PathType Container
        $checks.Add((New-WFCheck 'InfrastructureRootExists' $true $parentExists $parentExists 'No parent directories are created implicitly.'))
        $pathChecks = @(Get-WFPathSafetyChecks $Configuration)
        foreach ($pathCheck in $pathChecks) { $checks.Add($pathCheck) }
        $ancestorsSafe = @($pathChecks | Where-Object Status -ne 'PASS').Count -eq 0
        $checks.Add((New-WFCheck 'NoReparsePoints' $true $ancestorsSafe $ancestorsSafe))
    } catch { $checks.Add((New-WFCheck 'HostRead' 'Readable host' $null $false $_.Exception.Message)) }
    try {
        if (-not (Test-Path -LiteralPath $Configuration.IsoPath -PathType Leaf)) { throw 'ISO does not exist.' }
        $fileStream = [IO.File]::Open($Configuration.IsoPath, [IO.FileMode]::Open, [IO.FileAccess]::Read, [IO.FileShare]::Read)
        try {
            # Hash the already-open read-only stream. PS 5.1 Get-FileHash can
            # suppress ProviderPath resolution under inherited WhatIf in a fresh process.
            $hasher = [Security.Cryptography.SHA256]::Create()
            try { $state.IsoSha256 = [BitConverter]::ToString($hasher.ComputeHash($fileStream)).Replace('-', '') }
            finally { $hasher.Dispose() }
        } finally { $fileStream.Dispose() }
        $checks.Add((New-WFCheck 'IsoReadable' $true $true $true))
        if ($Configuration.IsoExpectedSha256) {
            $matches = $state.IsoSha256 -ieq $Configuration.IsoExpectedSha256
            $state.IsoProvenance = 'Compared to operator-supplied expected hash; trust of that source is external.'
            $checks.Add((New-WFCheck 'IsoExpectedSha256' $Configuration.IsoExpectedSha256 $state.IsoSha256 $matches))
        } else { $state.IsoProvenance = 'Local SHA256 only; authenticity and official checksum NOT verified.' }
    } catch { $checks.Add((New-WFCheck 'IsoReadable' $true $false $false $_.Exception.Message)) }
    try {
        Import-Module Hyper-V -ErrorAction Stop
        $requirements = Get-WFCommandRequirements
        foreach ($name in ($requirements.Keys | Sort-Object)) {
            $command = Get-Command $name -Module Hyper-V -ErrorAction Stop
            $requiredParameters = @($requirements[$name]) + @('ErrorAction')
            $compatibleSets = @($command.ParameterSets | Where-Object {
                $names = @($_.Parameters.Name)
                @($requiredParameters | Where-Object { $_ -notin $names }).Count -eq 0
            })
            $checks.Add((New-WFCheck ('Command.' + $name) ($requiredParameters -join ',') $command.Source ($compatibleSets.Count -gt 0) 'All used parameters must coexist in one parameter set.'))
        }
        $allVms = @(Get-VM -ErrorAction Stop)
        $switches = @(Get-VMSwitch -ErrorAction Stop | Where-Object { $_.Name -ceq $Configuration.SwitchName })
        $checks.Add((New-WFCheck 'Switch' 'Exactly one named switch' $switches.Count ($switches.Count -eq 1)))
        $matches = @($allVms | Where-Object { $_.Name -ieq $Configuration.Name })
        if ($matches.Count -gt 1) { throw 'Ambiguous VM name.' }
        $state.VmExists = $matches.Count -eq 1
        foreach ($otherVm in $allVms) {
            if ($otherVm.Name -ieq $Configuration.Name) { continue }
            $otherDisks = @(Get-VMHardDiskDrive -VM $otherVm -ErrorAction Stop)
            foreach ($otherPath in (@($otherVm.Path) + @($otherDisks | ForEach-Object { $_.Path }))) {
                if ($otherPath -and ($otherPath.Equals($target, [StringComparison]::OrdinalIgnoreCase) -or $otherPath.StartsWith($target + '\', [StringComparison]::OrdinalIgnoreCase) -or $target.StartsWith($otherPath.TrimEnd('\') + '\', [StringComparison]::OrdinalIgnoreCase))) { throw 'Target overlaps another VM resource.' }
            }
        }
        if ($state.VmExists) {
            $vm = $matches[0]
            $cpu = Get-VMProcessor -VM $vm -ErrorAction Stop
            $memory = Get-VMMemory -VM $vm -ErrorAction Stop
            $disks = @(Get-VMHardDiskDrive -VM $vm -ErrorAction Stop)
            $networks = @(Get-VMNetworkAdapter -VM $vm -ErrorAction Stop)
            $dvd = @(Get-VMDvdDrive -VM $vm -ErrorAction Stop)
            $firmware = Get-VMFirmware -VM $vm -ErrorAction Stop
            $disk = $null
            if ($disks.Count -eq 1 -and $disks[0].Path) { $disk = Get-VHD -Path $disks[0].Path -ErrorAction Stop }
            $bootOrder = @($firmware.BootOrder | ForEach-Object {
                if ($_.Device -and $_.Device.PSObject.Properties['Path']) { [string]$_.Device.Path } else { '<non-storage boot device>' }
            })
            $state.Observed = @{
                Name = $vm.Name; Generation = $vm.Generation; State = [string]$vm.State; VmPath = $vm.Path
                ProcessorCount = $cpu.Count; DynamicMemoryEnabled = $memory.DynamicMemoryEnabled
                MemoryStartupBytes = $memory.Startup; DiskCount = $disks.Count
                DiskPath = $(if ($disks.Count -eq 1) { $disks[0].Path } else { $null })
                DiskType = $(if ($disk) { [string]$disk.VhdType } else { $null })
                DiskFormat = $(if ($disk) { [string]$disk.VhdFormat } else { $null })
                DiskSizeBytes = $(if ($disk) { $disk.Size } else { $null })
                NetworkAdapterCount = $networks.Count
                SwitchName = $(if ($networks.Count -eq 1) { $networks[0].SwitchName } else { $null })
                SecureBootEnabled = ([string]$firmware.SecureBoot -eq 'On'); SecureBootTemplate = $firmware.SecureBootTemplate
                DvdCount = $dvd.Count; IsoPath = $(if ($dvd.Count -eq 1) { $dvd[0].Path } else { $null })
                BootOrder = $bootOrder; AutomaticCheckpointsEnabled = $vm.AutomaticCheckpointsEnabled
                AutomaticStartAction = [string]$vm.AutomaticStartAction
            }
        }
        $state.InventoryComplete = $true
    } catch { $checks.Add((New-WFCheck 'HyperVRead' 'Complete readable inventory' $null $false $_.Exception.Message)) }
    return $state
}

function Get-WFDesiredState {
    param([System.Collections.IDictionary]$Configuration)
    $target = Join-Path $Configuration.InfrastructureRoot $Configuration.Name
    $vmConfigPath = Join-Path $target $Configuration.Name
    $vhd = Join-Path $target ($Configuration.Name + '.vhdx')
    return [ordered]@{
        Name = $Configuration.Name; Generation = $Configuration.Generation; State = 'Off'; VmPath = $vmConfigPath
        ProcessorCount = $Configuration.ProcessorCount; DynamicMemoryEnabled = $false
        MemoryStartupBytes = $Configuration.MemoryStartupBytes; DiskCount = 1; DiskPath = $vhd
        DiskType = 'Dynamic'; DiskFormat = 'VHDX'; DiskSizeBytes = $Configuration.VhdSizeBytes
        NetworkAdapterCount = 1; SwitchName = $Configuration.SwitchName
        SecureBootEnabled = $Configuration.SecureBootEnabled; SecureBootTemplate = $Configuration.SecureBootTemplate
        DvdCount = 1; IsoPath = $Configuration.IsoPath; BootOrder = @($Configuration.IsoPath, $vhd)
        AutomaticCheckpointsEnabled = $false; AutomaticStartAction = 'Nothing'
    }
}

function Compare-WFState {
    param([System.Collections.IDictionary]$Configuration, [System.Collections.IDictionary]$Observed)
    $desired = Get-WFDesiredState $Configuration
    foreach ($property in $desired.Keys) {
        $actual = $null
        if ($Observed.Contains($property)) { $actual = $Observed[$property] }
        $expected = $desired[$property]
        $equal = $false
        if ($property -eq 'BootOrder') {
            $equal = @($actual).Count -eq 2 -and (@($actual) -join '|') -ieq (@($expected) -join '|')
        } elseif ($null -ne $actual) { $equal = $actual -eq $expected }
        New-WFCheck $property $expected $actual $equal $(if ($equal) { '' } else { 'Configuration drift; no automatic reconciliation.' })
    }
}

function Invoke-WFWriteOperation {
    param([string]$Operation, [System.Collections.IDictionary]$Configuration)
    $target = Join-Path $Configuration.InfrastructureRoot $Configuration.Name
    $vhd = Join-Path $target ($Configuration.Name + '.vhdx')
    switch ($Operation) {
        'CreateDirectory' {
            if (Test-Path -LiteralPath $target) { throw 'Target appeared after preflight.' }
            if (-not (Test-Path -LiteralPath $Configuration.InfrastructureRoot -PathType Container) -or -not (Test-WFAncestors $target)) { throw 'Unsafe or missing parent.' }
            New-Item -ItemType Directory -Path $target -ErrorAction Stop | Out-Null
        }
        'CreateVM' {
            if (@(Get-VM -ErrorAction Stop | Where-Object { $_.Name -ieq $Configuration.Name }).Count) { throw 'VM name appeared after preflight.' }
            New-VM -Name $Configuration.Name -Generation 2 -MemoryStartupBytes $Configuration.MemoryStartupBytes -Path $target -NoVHD -SwitchName $Configuration.SwitchName -ErrorAction Stop | Out-Null
        }
        'CreateVHD' { New-VHD -Path $vhd -SizeBytes $Configuration.VhdSizeBytes -Dynamic -ErrorAction Stop | Out-Null }
        'AttachVHD' { Add-VMHardDiskDrive -VMName $Configuration.Name -Path $vhd -ControllerType SCSI -ControllerNumber 0 -ControllerLocation 0 -ErrorAction Stop }
        'SetCPU' { Set-VMProcessor -VMName $Configuration.Name -Count $Configuration.ProcessorCount -ErrorAction Stop }
        'SetMemory' { Set-VMMemory -VMName $Configuration.Name -DynamicMemoryEnabled $false -StartupBytes $Configuration.MemoryStartupBytes -ErrorAction Stop }
        'SetSecureBoot' {
            $secureBoot = if ($Configuration.SecureBootEnabled) { 'On' } else { 'Off' }
            Set-VMFirmware -VMName $Configuration.Name -EnableSecureBoot $secureBoot -SecureBootTemplate $Configuration.SecureBootTemplate -ErrorAction Stop
        }
        'AddDVD' { Add-VMDvdDrive -VMName $Configuration.Name -Path $Configuration.IsoPath -ControllerNumber 0 -ControllerLocation 1 -ErrorAction Stop }
        'SetBootOrder' {
            $dvd = @(Get-VMDvdDrive -VMName $Configuration.Name -ErrorAction Stop)
            $disk = @(Get-VMHardDiskDrive -VMName $Configuration.Name -ErrorAction Stop)
            if ($dvd.Count -ne 1 -or $disk.Count -ne 1) { throw 'Unexpected devices before boot configuration.' }
            Set-VMFirmware -VMName $Configuration.Name -BootOrder @($dvd[0], $disk[0]) -ErrorAction Stop
        }
        'SetVMPolicy' { Set-VM -Name $Configuration.Name -AutomaticCheckpointsEnabled $false -AutomaticStartAction Nothing -ErrorAction Stop }
        default { throw "Unsupported operation: $Operation" }
    }
}

function Invoke-WFProvisioning {
    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'Medium')]
    param(
        [Parameter(Mandatory)][System.Collections.IDictionary]$Configuration,
        [ValidateSet('Plan', 'Apply', 'Verify')][string]$Mode = 'Plan',
        # Provider seams are for isolated tests of this module, never data-file configuration.
        [scriptblock]$ReadState = { param($c) Get-WFHostState $c },
        [scriptblock]$WriteOperation = { param($operation, $c) Invoke-WFWriteOperation $operation $c }
    )
    Test-WFConfiguration $Configuration
    $steps = @('CreateDirectory', 'CreateVM', 'CreateVHD', 'AttachVHD', 'SetCPU', 'SetMemory', 'SetSecureBoot', 'AddDVD', 'SetBootOrder', 'SetVMPolicy')
    $result = [pscustomobject]@{
        Mode = $Mode; Status = 'Blocked'; Configuration = $Configuration; Preflight = @(); Verification = @()
        PlannedOperations = @(); ExecutedOperations = @(); CreatedResources = @(); FailedOperation = $null; Error = $null
        Host = $null
    }
    try { $hostState = & $ReadState $Configuration } catch { $result.Error = $_.Exception.Message; return $result }
    $result.Host = $hostState
    # Pipeline enumeration avoids the PS 5.1 generic List[object] array-conversion bug.
    $checks = @($hostState.Checks | ForEach-Object { $_ })
    $checks += New-WFCheck 'InventoryComplete' $true $hostState.InventoryComplete ([bool]$hostState.InventoryComplete)
    if ($hostState.VmExists -and $null -ne $hostState.Observed) {
        $result.Verification = @(Compare-WFState $Configuration $hostState.Observed)
        if (@($result.Verification | Where-Object Status -ne 'PASS').Count) { $result.Status = 'Drift'; $result.Preflight = $checks; return $result }
        # Existing conformant VM: do not reserve a second allocation from host resources.
        $result.Preflight = $checks
        $result.Status = if (@($checks | Where-Object Status -ne 'PASS').Count) { 'Blocked' } else { 'Conformant' }
        return $result
    }
    if ($Mode -eq 'Verify') {
        $result.Preflight = $checks
        $result.Status = if (@($checks | Where-Object Status -ne 'PASS').Count) { 'Blocked' } else { 'Missing' }
        return $result
    }
    $checks += New-WFCheck 'TargetFree' $false $hostState.TargetExists (-not $hostState.TargetExists) 'Residual directories are not adopted or removed.'
    $checks += New-WFCheck 'VhdFree' $false $hostState.VhdExists (-not $hostState.VhdExists) 'Existing disks are never overwritten.'
    $checks += New-WFCheck 'CpuCapacity' $Configuration.ProcessorCount $hostState.CpuCount ($hostState.CpuCount -ge $Configuration.ProcessorCount)
    $checks += New-WFCheck 'PhysicalMemory' $Configuration.MemoryStartupBytes $hostState.TotalMemoryBytes ($hostState.TotalMemoryBytes -ge $Configuration.MemoryStartupBytes)
    $memoryAfter = [long]$hostState.FreeMemoryBytes - [long]$Configuration.MemoryStartupBytes
    $diskAfter = [long]$hostState.FreeDiskBytes - [long]$Configuration.VhdSizeBytes
    $checks += New-WFCheck 'HostMemoryReserve' '>=4 GiB after new allocation' $memoryAfter ($memoryAfter -ge 4GB)
    $checks += New-WFCheck 'HostStorageReserve' '>=40 GiB after maximum VHDX size' $diskAfter ($diskAfter -ge 40GB)
    $result.Preflight = $checks
    $result.PlannedOperations = $steps
    if (@($checks | Where-Object Status -ne 'PASS').Count) { return $result }
    if ($Mode -eq 'Plan') { $result.Status = 'Planned'; return $result }
    $target = Join-Path $Configuration.InfrastructureRoot $Configuration.Name
    # A single transaction-level ShouldProcess guards ALL writes, including the directory.
    # A declined confirmation or WhatIf cannot leave a partially approved sequence.
    if (-not $PSCmdlet.ShouldProcess($target, ('Create powered-off VM and resources: ' + ($steps -join ', ')))) {
        $result.Status = 'NotApplied'; return $result
    }
    # Recheck every precondition immediately before the first mutation (no recursive Apply).
    $recheck = Invoke-WFProvisioning -Configuration $Configuration -Mode Plan -ReadState $ReadState -WriteOperation $WriteOperation
    if ($recheck.Status -ne 'Planned') { $recheck.Status = 'Blocked'; return $recheck }
    foreach ($step in $steps) {
        try {
            & $WriteOperation $step $Configuration | Out-Null
            $result.ExecutedOperations += $step
            switch ($step) {
                'CreateDirectory' { $result.CreatedResources += $target }
                'CreateVM' { $result.CreatedResources += ('VM:' + $Configuration.Name) }
                'CreateVHD' { $result.CreatedResources += (Join-Path $target ($Configuration.Name + '.vhdx')) }
            }
        } catch {
            $result.Status = 'PartialFailure'; $result.FailedOperation = $step; $result.Error = $_.Exception.Message
            # A cmdlet can fail AFTER creating a resource; inventory must be checked manually.
            $result.CreatedResources += ('Possibly partial resource from: ' + $step)
            return $result
        }
    }
    $verified = Invoke-WFProvisioning -Configuration $Configuration -Mode Verify -ReadState $ReadState -WriteOperation $WriteOperation
    $result.Verification = $verified.Verification
    $result.Preflight = $verified.Preflight
    $result.Status = if ($verified.Status -eq 'Conformant') { 'AppliedAndVerified' } else { 'VerificationFailed' }
    return $result
}

Export-ModuleMember -Function Import-WFConfiguration, Invoke-WFProvisioning
