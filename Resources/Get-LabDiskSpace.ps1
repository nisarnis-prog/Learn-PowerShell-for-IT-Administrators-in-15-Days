[CmdletBinding()]
param(
    [ValidateRange(1, 99)]
    [int]$WarnBelowPercent = 15
)

Get-CimInstance -ClassName Win32_LogicalDisk -Filter 'DriveType = 3' -ErrorAction Stop |
    Where-Object { $_.Size -gt 0 } |
    ForEach-Object {
        $percent = 100 * $_.FreeSpace / $_.Size
        [pscustomobject]@{
            Drive       = $_.DeviceID
            FreeGiB     = [math]::Round($_.FreeSpace / 1GB, 2)
            FreePercent = [math]::Round($percent, 1)
            BelowLimit  = $percent -lt $WarnBelowPercent
        }
    }
