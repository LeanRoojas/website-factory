#requires -Version 5.1
[CmdletBinding()]
param([string]$OutputPath)

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'
if (-not $PSBoundParameters.ContainsKey('OutputPath')) {
    $OutputPath = Join-Path $PSScriptRoot '..\..\audit-results\WF-INFRA-002.A\simulation-results.json'
}
$repo = [IO.Path]::GetFullPath((Join-Path $PSScriptRoot '..\..'))
$modulePath = Join-Path $repo 'infrastructure\provisioning\WF.HyperV.psm1'
$entryPath = Join-Path $repo 'infrastructure\provisioning\provision-hyperv-vm.ps1'
$configPath = Join-Path $repo 'infrastructure\lab\wf-server-01.psd1'
Import-Module $modulePath -Force -ErrorAction Stop
$baseConfiguration = Import-WFConfiguration $configPath
$results = New-Object System.Collections.Generic.List[object]

function Assert-WFCondition {
    param([bool]$Condition, [string]$Message)
    if (-not $Condition) { throw $Message }
}

function Invoke-WFTestCase {
    param([string]$Name, [scriptblock]$Body)
    try {
        & $Body
        $results.Add([pscustomobject]@{ Test = $Name; Kind = 'SIMULATED'; Status = 'PASS'; Error = $null })
    } catch {
        $results.Add([pscustomobject]@{ Test = $Name; Kind = 'SIMULATED'; Status = 'FAIL'; Error = $_.Exception.Message })
    }
}

function New-WFTestFixture {
    $c = $baseConfiguration.Clone()
    $target = Join-Path $c.InfrastructureRoot $c.Name
    $disk = Join-Path $target ($c.Name + '.vhdx')
    # Expected fixture is explicit, independent of the implementation's desired-state builder.
    $observed = @{
        Name = 'WF-SERVER-01'; Generation = 2; State = 'Off'; VmPath = $target
        ProcessorCount = 4; DynamicMemoryEnabled = $false; MemoryStartupBytes = 8589934592L
        DiskCount = 1; DiskPath = $disk; DiskType = 'Dynamic'; DiskFormat = 'VHDX'; DiskSizeBytes = 85899345920L
        NetworkAdapterCount = 1; SwitchName = 'Default Switch'; SecureBootEnabled = $true
        SecureBootTemplate = 'MicrosoftUEFICertificateAuthority'; DvdCount = 1
        IsoPath = $c.IsoPath; BootOrder = @($c.IsoPath, $disk)
        AutomaticCheckpointsEnabled = $false; AutomaticStartAction = 'Nothing'
    }
    $state = @{
        Checks = @([pscustomobject]@{ Property = 'SimulatedPrerequisites'; Status = 'PASS'; Expected = $true; Observed = $true; Description = '' })
        VmExists = $false; Observed = $null; InventoryComplete = $true
        TargetExists = $false; VhdExists = $false; FreeMemoryBytes = 20GB; FreeDiskBytes = 200GB
        CpuCount = 16; TotalMemoryBytes = 32GB; IsoSha256 = ('A' * 64); IsoProvenance = 'Simulated, not a real ISO hash.'
    }
    $context = @{ State = $state; Writes = (New-Object System.Collections.Generic.List[string]); Reads = 0; Fault = ''; Expected = $observed }
    $reader = { param($configuration) $context.Reads++; return $context.State }.GetNewClosure()
    $writer = {
        param($operation, $configuration)
        $context.Writes.Add($operation)
        if ($operation -eq $context.Fault) { throw ('Injected failure: ' + $operation) }
        if ($operation -eq 'CreateDirectory') { $context.State.TargetExists = $true }
        if ($operation -eq 'CreateVM') { $context.State.VmExists = $true }
        if ($operation -eq 'CreateVHD') { $context.State.VhdExists = $true }
        if ($operation -eq 'SetVMPolicy') { $context.State.Observed = $context.Expected.Clone() }
    }.GetNewClosure()
    return @{ Config = $c; Context = $context; Reader = $reader; Writer = $writer }
}

function Invoke-WFSimulation {
    param($Fixture, [string]$Mode = 'Plan', [bool]$WhatIf = $false)
    Invoke-WFProvisioning -Configuration $Fixture.Config -Mode $Mode -ReadState $Fixture.Reader -WriteOperation $Fixture.Writer -WhatIf:$WhatIf -Confirm:$false
}

Invoke-WFTestCase 'PowerShell parser: entry, module, configuration and harness' {
    foreach ($path in @($entryPath, $modulePath, $configPath, $PSCommandPath)) {
        $tokens = $null; $errors = $null
        [Management.Automation.Language.Parser]::ParseFile($path, [ref]$tokens, [ref]$errors) | Out-Null
        Assert-WFCondition (@($errors).Count -eq 0) ('Parser errors in ' + $path)
    }
}
Invoke-WFTestCase 'Valid configuration imported with Import-PowerShellDataFile' {
    Assert-WFCondition ($baseConfiguration.ProcessorCount -eq 4 -and $baseConfiguration.MemoryStartupBytes -eq 8GB -and $baseConfiguration.VhdSizeBytes -eq 80GB) 'Target configuration mismatch'
}
Invoke-WFTestCase 'Script-relative defaults resolved after parameter binding for PS 5.1 -File' {
    foreach ($path in @($entryPath, $PSCommandPath)) {
        $tokens = $null; $errors = $null
        $ast = [Management.Automation.Language.Parser]::ParseFile($path, [ref]$tokens, [ref]$errors)
        foreach ($parameter in $ast.ParamBlock.Parameters) {
            Assert-WFCondition ($null -eq $parameter.DefaultValue -or $parameter.DefaultValue.Extent.Text -notmatch '\$PSScriptRoot') 'Script-relative path evaluated during parameter binding'
        }
    }
}
foreach ($variant in @('UnknownProperty', 'MissingName', 'StringCPU', 'BooleanString', 'Generation1', 'ZeroCPU', 'LargeCPU', 'LowMemory', 'SmallDisk', 'FixedDisk', 'DynamicMemory', 'AutoStart', 'AutoCheckpoints', 'BadHash', 'RelativeRoot', 'RootDrive', 'Traversal', 'UncPath', 'RepositoryPath', 'BadIsoExtension', 'NameTraversal', 'TrailingDot', 'ReservedDevice', 'InvalidPathCharacter')) {
    Invoke-WFTestCase ('Reject configuration: ' + $variant) {
        $f = New-WFTestFixture
        switch ($variant) {
            'UnknownProperty' { $f.Config.Extra = 1 }
            'MissingName' { $f.Config.Remove('Name') }
            'StringCPU' { $f.Config.ProcessorCount = '4' }
            'BooleanString' { $f.Config.SecureBootEnabled = 'false' }
            'Generation1' { $f.Config.Generation = 1 }
            'ZeroCPU' { $f.Config.ProcessorCount = 0 }
            'LargeCPU' { $f.Config.ProcessorCount = 65 }
            'LowMemory' { $f.Config.MemoryStartupBytes = 1MB }
            'SmallDisk' { $f.Config.VhdSizeBytes = 1MB }
            'FixedDisk' { $f.Config.VhdType = 'Fixed' }
            'DynamicMemory' { $f.Config.DynamicMemoryEnabled = $true }
            'AutoStart' { $f.Config.AutomaticStartAction = 'Start' }
            'AutoCheckpoints' { $f.Config.AutomaticCheckpointsEnabled = $true }
            'BadHash' { $f.Config.IsoExpectedSha256 = 'not-a-hash' }
            'RelativeRoot' { $f.Config.InfrastructureRoot = '.\lab' }
            'RootDrive' { $f.Config.InfrastructureRoot = 'C:\' }
            'Traversal' { $f.Config.InfrastructureRoot = 'C:\lab\..\elsewhere' }
            'UncPath' { $f.Config.InfrastructureRoot = '\\server\share' }
            'RepositoryPath' { $f.Config.InfrastructureRoot = (Join-Path $repo 'lab') }
            'BadIsoExtension' { $f.Config.IsoPath = 'C:\media\file.txt' }
            'NameTraversal' { $f.Config.Name = '..\bad' }
            'TrailingDot' { $f.Config.InfrastructureRoot = 'C:\lab.' }
            'ReservedDevice' { $f.Config.InfrastructureRoot = 'C:\NUL' }
            'InvalidPathCharacter' { $f.Config.InfrastructureRoot = 'C:\lab|unsafe' }
        }
        $rejected = $false
        try { Invoke-WFSimulation $f Apply | Out-Null } catch { $rejected = $true }
        Assert-WFCondition $rejected ('Invalid configuration accepted: ' + $variant)
        Assert-WFCondition ($f.Context.Writes.Count -eq 0) 'Invalid config invoked writer'
    }
}
Invoke-WFTestCase 'Default Plan, VM missing, free target: no mutations' {
    $f = New-WFTestFixture
    $r = Invoke-WFProvisioning -Configuration $f.Config -ReadState $f.Reader -WriteOperation $f.Writer
    Assert-WFCondition ($r.Mode -eq 'Plan' -and $r.Status -eq 'Planned' -and $r.PlannedOperations.Count -eq 10) 'Invalid default plan'
    Assert-WFCondition ($f.Context.Writes.Count -eq 0) 'Plan mutated'
}
Invoke-WFTestCase 'Windows PowerShell 5.1 generic preflight collection is safely enumerated' {
    $f = New-WFTestFixture
    $genericChecks = New-Object System.Collections.Generic.List[object]
    $genericChecks.Add($f.Context.State.Checks[0])
    $f.Context.State.Checks = $genericChecks
    $r = Invoke-WFSimulation $f
    Assert-WFCondition ($r.Status -eq 'Planned' -and $f.Context.Writes.Count -eq 0) 'Generic preflight collection failed'
}
Invoke-WFTestCase 'Apply WhatIf intercepts every write including directory' {
    $f = New-WFTestFixture; $r = Invoke-WFSimulation $f Apply $true
    Assert-WFCondition ($r.Status -eq 'NotApplied' -and $r.ExecutedOperations.Count -eq 0 -and $f.Context.Writes.Count -eq 0) 'WhatIf invoked writer'
    Assert-WFCondition (-not $f.Context.State.TargetExists -and -not $f.Context.State.VmExists -and -not $f.Context.State.VhdExists) 'WhatIf changed simulated resources'
}
Invoke-WFTestCase 'Verify missing VM is read-only' {
    $f = New-WFTestFixture; $r = Invoke-WFSimulation $f Verify
    Assert-WFCondition ($r.Status -eq 'Missing' -and $f.Context.Writes.Count -eq 0) 'Invalid Verify result'
}
foreach ($resource in @('CpuCount', 'TotalMemoryBytes', 'FreeMemoryBytes', 'FreeDiskBytes')) {
    Invoke-WFTestCase ('Insufficient resource blocks Apply: ' + $resource) {
        $f = New-WFTestFixture; $f.Context.State[$resource] = 0
        $r = Invoke-WFSimulation $f Apply
        Assert-WFCondition ($r.Status -eq 'Blocked' -and $f.Context.Writes.Count -eq 0) 'Resource policy bypassed'
    }
}
Invoke-WFTestCase 'Resource reserves accept exact 4 GiB / 40 GiB boundary' {
    $f = New-WFTestFixture
    $f.Context.State.FreeMemoryBytes = 12GB; $f.Context.State.FreeDiskBytes = 120GB
    $r = Invoke-WFSimulation $f
    Assert-WFCondition ($r.Status -eq 'Planned') 'Exact resource boundary incorrectly blocked'
}
foreach ($boundary in @('FreeMemoryBytes', 'FreeDiskBytes')) {
    Invoke-WFTestCase ('Reserve rejects one byte below boundary: ' + $boundary) {
        $f = New-WFTestFixture
        $f.Context.State[$boundary] = if ($boundary -eq 'FreeMemoryBytes') { 12GB - 1 } else { 120GB - 1 }
        $r = Invoke-WFSimulation $f Apply
        Assert-WFCondition ($r.Status -eq 'Blocked' -and $f.Context.Writes.Count -eq 0) 'Reserve boundary bypassed'
    }
}
foreach ($missing in @('Switch', 'IsoReadable', 'Administrator', 'Command.Set-VMFirmware', 'NoReparsePoints', 'InfrastructureRootExists', 'IsoExpectedSha256')) {
    Invoke-WFTestCase ('Failed precondition blocks Apply: ' + $missing) {
        $f = New-WFTestFixture
        $f.Context.State.Checks += [pscustomobject]@{ Property = $missing; Status = 'BLOCKED'; Expected = $true; Observed = $false; Description = 'Injected missing precondition' }
        $r = Invoke-WFSimulation $f Apply
        Assert-WFCondition ($r.Status -eq 'Blocked' -and $f.Context.Writes.Count -eq 0) 'Preflight failed open'
    }
}
Invoke-WFTestCase 'Unreadable inventory blocks creation instead of treating VM as absent' {
    $f = New-WFTestFixture; $f.Context.State.InventoryComplete = $false
    $r = Invoke-WFSimulation $f Apply
    Assert-WFCondition ($r.Status -eq 'Blocked' -and $f.Context.Writes.Count -eq 0) 'Unknown inventory accepted'
}
foreach ($residual in @('TargetExists', 'VhdExists')) {
    Invoke-WFTestCase ('Residual resource is neither overwritten nor adopted: ' + $residual) {
        $f = New-WFTestFixture; $f.Context.State[$residual] = $true
        $r = Invoke-WFSimulation $f Apply
        Assert-WFCondition ($r.Status -eq 'Blocked' -and $f.Context.Writes.Count -eq 0) 'Residual adopted'
    }
}
foreach ($mode in @('Plan', 'Verify', 'Apply')) {
    Invoke-WFTestCase ('Existing conformant VM idempotent with low free resources: ' + $mode) {
        $f = New-WFTestFixture; $f.Context.State.VmExists = $true
        $f.Context.State.Observed = $f.Context.Expected.Clone()
        $f.Context.State.TargetExists = $true; $f.Context.State.VhdExists = $true
        $f.Context.State.FreeMemoryBytes = 1GB; $f.Context.State.FreeDiskBytes = 1GB
        $r = Invoke-WFSimulation $f $mode
        Assert-WFCondition ($r.Status -eq 'Conformant' -and $f.Context.Writes.Count -eq 0 -and $r.Verification.Count -eq 21) 'Existing VM reallocated or modified'
    }
}
foreach ($property in @('Name', 'Generation', 'State', 'VmPath', 'ProcessorCount', 'DynamicMemoryEnabled', 'MemoryStartupBytes', 'DiskCount', 'DiskPath', 'DiskType', 'DiskFormat', 'DiskSizeBytes', 'NetworkAdapterCount', 'SwitchName', 'SecureBootEnabled', 'SecureBootTemplate', 'DvdCount', 'IsoPath', 'BootOrder', 'AutomaticCheckpointsEnabled', 'AutomaticStartAction')) {
    Invoke-WFTestCase ('Drift blocks Apply without reconciliation: ' + $property) {
        $f = New-WFTestFixture; $f.Context.State.VmExists = $true
        $f.Context.State.Observed = $f.Context.Expected.Clone()
        $f.Context.State.Observed[$property] = $null
        $r = Invoke-WFSimulation $f Apply
        Assert-WFCondition ($r.Status -eq 'Drift' -and $f.Context.Writes.Count -eq 0) ('Drift ignored: ' + $property)
        Assert-WFCondition (@($r.Verification | Where-Object { $_.Property -eq $property -and $_.Status -eq 'BLOCKED' }).Count -eq 1) 'Drift not structured by property'
    }
}
Invoke-WFTestCase 'Simulated successful Apply orders operations and verifies effective state' {
    $f = New-WFTestFixture; $r = Invoke-WFSimulation $f Apply
    $expectedOrder = 'CreateDirectory,CreateVM,CreateVHD,AttachVHD,SetCPU,SetMemory,SetSecureBoot,AddDVD,SetBootOrder,SetVMPolicy'
    Assert-WFCondition ($r.Status -eq 'AppliedAndVerified' -and ($f.Context.Writes -join ',') -ceq $expectedOrder -and $f.Context.Reads -eq 3) 'Sequence or verification mismatch'
    Assert-WFCondition ($r.CreatedResources.Count -eq 3) 'Missing created-resource record'
    $repeated = Invoke-WFSimulation $f Apply
    Assert-WFCondition ($repeated.Status -eq 'Conformant' -and $f.Context.Writes.Count -eq 10) 'Repeated Apply mutated a conformant VM'
}
Invoke-WFTestCase 'All production infrastructure writes belong to the guarded write provider' {
    $tokens = $null; $parseErrors = $null
    $ast = [Management.Automation.Language.Parser]::ParseFile($modulePath, [ref]$tokens, [ref]$parseErrors)
    $writes = @('New-Item', 'New-VM', 'New-VHD', 'Add-VMHardDiskDrive', 'Set-VMProcessor', 'Set-VMMemory', 'Set-VMFirmware', 'Add-VMDvdDrive', 'Set-VM')
    $commandAsts = @($ast.FindAll({ param($node) $node -is [Management.Automation.Language.CommandAst] }, $true))
    foreach ($commandAst in $commandAsts) {
        $name = $commandAst.GetCommandName()
        Assert-WFCondition ($name -notmatch '^(Start-VM|Stop-VM|Remove-|Invoke-Expression|Set-ExecutionPolicy)') ('Forbidden production command: ' + $name)
        if ($name -in $writes) {
            $owner = $commandAst.Parent
            while ($owner -and $owner -isnot [Management.Automation.Language.FunctionDefinitionAst]) { $owner = $owner.Parent }
            Assert-WFCondition ($null -ne $owner -and $owner.Name -ceq 'Invoke-WFWriteOperation') 'Write outside guarded provider'
        }
    }
}
foreach ($failure in @('CreateDirectory', 'CreateVM', 'CreateVHD', 'AttachVHD', 'SetCPU', 'SetMemory', 'SetSecureBoot', 'AddDVD', 'SetBootOrder', 'SetVMPolicy')) {
    Invoke-WFTestCase ('Partial error stops without destructive rollback: ' + $failure) {
        $f = New-WFTestFixture; $f.Context.Fault = $failure
        $r = Invoke-WFSimulation $f Apply
        Assert-WFCondition ($r.Status -eq 'PartialFailure' -and $r.FailedOperation -eq $failure -and $f.Context.Writes[-1] -eq $failure) 'Failure did not stop sequence'
        Assert-WFCondition ($r.ExecutedOperations.Count -eq ($f.Context.Writes.Count - 1)) 'Partial execution record incorrect'
        Assert-WFCondition (($r.CreatedResources[-1]) -like 'Possibly partial*') 'Possible post-creation failure not reported'
    }
}
Invoke-WFTestCase 'TOCTOU recheck blocks if destination appears before first write' {
    $f = New-WFTestFixture; $context = $f.Context
    $racingReader = { param($c) $context.Reads++; if ($context.Reads -gt 1) { $context.State.TargetExists = $true }; return $context.State }.GetNewClosure()
    $r = Invoke-WFProvisioning -Configuration $f.Config -Mode Apply -ReadState $racingReader -WriteOperation $f.Writer -Confirm:$false
    Assert-WFCondition ($r.Status -eq 'Blocked' -and $f.Context.Writes.Count -eq 0) 'Race not blocked'
}
Invoke-WFTestCase 'Post-Apply verification uses observations rather than requested values' {
    $f = New-WFTestFixture
    $f.Context.Expected.ProcessorCount = 1
    $r = Invoke-WFSimulation $f Apply
    Assert-WFCondition ($r.Status -eq 'VerificationFailed') 'False success from requested values'
}

$results | ConvertTo-Json -Depth 6 | Set-Content -LiteralPath $OutputPath -Encoding UTF8
$failures = @($results | Where-Object Status -eq 'FAIL')
$results | Format-Table Test,Status -AutoSize | Out-String -Width 200 | Write-Output
Write-Output ('SIMULATION TOTAL=' + $results.Count + '; PASS=' + ($results.Count - $failures.Count) + '; FAIL=' + $failures.Count)
if ($failures.Count) { throw ('Simulation failures: ' + (($failures.Test) -join '; ')) }
