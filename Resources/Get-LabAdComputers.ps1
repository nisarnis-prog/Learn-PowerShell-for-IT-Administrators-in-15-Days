[CmdletBinding()]
param(
    [ValidateNotNullOrEmpty()]
    [string]$SearchBase = 'OU=Pilot PCs,DC=ad,DC=example,DC=com'
)

Import-Module ActiveDirectory -ErrorAction Stop
Get-ADComputer -Filter * -SearchBase $SearchBase -Server 'dc01.ad.example.com' -ErrorAction Stop |
    Select-Object Name, DNSHostName, Enabled
