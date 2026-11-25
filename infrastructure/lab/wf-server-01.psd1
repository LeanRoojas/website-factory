@{
    SchemaVersion = 1
    Name = 'WF-SERVER-01'
    Generation = 2
    ProcessorCount = 4
    MemoryStartupBytes = 8589934592
    DynamicMemoryEnabled = $false
    VhdSizeBytes = 85899345920
    VhdType = 'Dynamic'
    InfrastructureRoot = 'C:\Dev\WebsiteFactory\lab\virtual-machines'
    IsoPath = 'C:\Dev\ISO\ubuntu-24.04.5-live-server-amd64.iso'
    # Empty: compute a local hash only, without claiming trusted provenance.
    IsoExpectedSha256 = ''
    SwitchName = 'Default Switch'
    SecureBootEnabled = $true
    SecureBootTemplate = 'MicrosoftUEFICertificateAuthority'
    AutomaticCheckpointsEnabled = $false
    AutomaticStartAction = 'Nothing'
}
