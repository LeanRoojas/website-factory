#requires -Version 5.1
[CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'Medium')]
param(
    [ValidateNotNullOrEmpty()]
    [string]$ConfigPath,
    [ValidateSet('Plan', 'Apply', 'Verify')]
    [string]$Mode = 'Plan'
)

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'
# In Windows PowerShell 5.1 -File, PSScriptRoot can be empty during default
# parameter evaluation. Resolve script-relative defaults only after binding.
if (-not $PSBoundParameters.ContainsKey('ConfigPath')) {
    $ConfigPath = Join-Path $PSScriptRoot '..\lab\wf-server-01.psd1'
}
Import-Module (Join-Path $PSScriptRoot 'WF.HyperV.psm1') -Force -ErrorAction Stop
$configuration = Import-WFConfiguration -Path $ConfigPath
$invokeArguments = @{ Configuration = $configuration; Mode = $Mode }
if ($PSBoundParameters.ContainsKey('WhatIf')) { $invokeArguments.WhatIf = [bool]$PSBoundParameters.WhatIf }
if ($PSBoundParameters.ContainsKey('Confirm')) { $invokeArguments.Confirm = [bool]$PSBoundParameters.Confirm }
$result = Invoke-WFProvisioning @invokeArguments
$result
if ($result.Status -in @('Blocked', 'Drift', 'Missing', 'PartialFailure', 'VerificationFailed')) {
    $record = New-Object System.Management.Automation.ErrorRecord (
        (New-Object System.InvalidOperationException ('Provisioning stopped: ' + $result.Status + '. Inspect the structured result.')),
        ('WF.' + $result.Status),
        [System.Management.Automation.ErrorCategory]::InvalidOperation,
        $result
    )
    $PSCmdlet.ThrowTerminatingError($record)
}
