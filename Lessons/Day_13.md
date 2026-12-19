# Day 13 | CSV Reports and Bulk Administration

Export-Csv serializes selected object properties into a CSV file. Import-Csv reconstructs rows as objects with string properties. Choose stable column names, use the proper encoding and validate rows before any bulk action. The lab example writes a report file and prints messages without changing system configuration.

### Practical lab
1. Review the service inventory output before writing.
2. On the lab station run the sample with the reserved C:\Lab\Services.csv filename. Inspect the CSV header and choose -Encoding UTF8 if exchanging non-ASCII values.
3. Import the rows and verify Name and Status properties.
4. Use a review-only loop. For any future mutating workflow, validate input, reject duplicate targets and preview supported operations before approval.

### Commands
```powershell
$path = 'C:\Lab\Services.csv'
try {
    Get-Service -Name EventLog, Spooler -ErrorAction Stop |
        Select-Object Name, Status |
        Export-Csv -LiteralPath $path -NoTypeInformation -NoClobber -ErrorAction Stop
    foreach ($row in (Import-Csv -LiteralPath $path -ErrorAction Stop)) {
        "Review $($row.Name)"
    }
} catch {
    Write-Warning $_.Exception.Message
}
```

### Verify and recover
The export stops on failure, so the guarded import never reads a stale report. -NoClobber rejects an existing file. After inspecting the prior report, archive it or change the path variable for a fresh rerun. Example CSV and printed Review lines are separate outputs. Confirm two expected rows only if both services exist. Keep object data intact until export. Remove only the created test report, or keep it as non-sensitive lab evidence.
