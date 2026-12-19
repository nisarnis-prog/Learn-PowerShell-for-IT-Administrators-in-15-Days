[CmdletBinding()]
param(
    [ValidateSet('CLIENT01', 'FS01')]
    [string]$ComputerName = 'CLIENT01'
)

Invoke-Command -ComputerName $ComputerName -Authentication Kerberos -ErrorAction Stop -ScriptBlock {
    $os = Get-CimInstance -ClassName Win32_OperatingSystem -ErrorAction Stop
    [pscustomobject]@{
        ComputerName = $env:COMPUTERNAME
        OS           = $os.Caption
        LastBoot     = $os.LastBootUpTime
    }
}
