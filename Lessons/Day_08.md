# Day 08 | Functions and Reusable Scripts

A function packages repeatable behavior and declares parameters. Small read-only functions should return useful objects so callers can filter and export. Use ValidateSet for a small allowed vocabulary or ValidateNotNullOrEmpty for required input. Execution policy helps prevent unintended script runs; it is not a security boundary.

### Practical lab
1. Run the local Get-LabStatus example in Windows PowerShell 5.1.
2. Save a copy to a .ps1 file in C:\Lab. Add validation around the Name parameter and test a valid installed service and an empty name.
3. Inspect Get-ExecutionPolicy -List before running stored scripts. Follow approved signing or trust procedures.
4. Retest with an unelevated account; surface explanatory errors rather than returning ambiguous results.

### Commands
```powershell
function Get-LabStatus {
    param([string]$Name)
    Get-Service -Name $Name |
        Select-Object Name, Status
}
Get-LabStatus -Name EventLog
```

### Verify and recover
Expect an object with Name and Status for the requested service. A missing service needs a clear error. A function definition changes only session state unless written to disk. Close the session or remove only the test script when finished.
