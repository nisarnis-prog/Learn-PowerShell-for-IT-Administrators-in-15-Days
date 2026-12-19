[CmdletBinding()]
param(
    [ValidateNotNullOrEmpty()]
    [string[]]$Name = @('EventLog')
)

foreach ($serviceName in $Name) {
    Get-Service -Name $serviceName -ErrorAction Stop |
        Select-Object Name, DisplayName, Status
}
