[CmdletBinding()]
param()

$folder = 'C:\Lab'
$report = Join-Path $folder ('Inventory-{0}.csv' -f (Get-Date -Format 'yyyyMMdd-HHmmss-fff'))
try {
    if (-not (Test-Path -LiteralPath $folder -PathType Container)) {
        throw "Report folder is missing: $folder"
    }
    Get-Service -Name EventLog -ErrorAction Stop |
        Select-Object @{Name='Computer';Expression={$env:COMPUTERNAME}},Name,Status |
        Export-Csv -LiteralPath $report -NoTypeInformation -Encoding UTF8 -NoClobber -ErrorAction Stop
    if (-not (Test-Path -LiteralPath $report -PathType Leaf)) {
        throw "Report was not created: $report"
    }
    Write-Output $report
    exit 0
} catch {
    Write-Error -Message $_.Exception.Message
    exit 1
}
