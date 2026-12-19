[CmdletBinding()]
param()

$os = Get-CimInstance -ClassName Win32_OperatingSystem -ErrorAction Stop
[pscustomobject]@{
    ComputerName = $env:COMPUTERNAME
    Edition      = $PSVersionTable.PSEdition
    PSVersion    = $PSVersionTable.PSVersion.ToString()
    OS           = $os.Caption
    LastBoot     = $os.LastBootUpTime
}
