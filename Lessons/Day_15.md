# Day 15 | Error Handling and Troubleshooting

Use try for fallible work and catch for terminating errors. Many cmdlets emit non-terminating errors unless you specify -ErrorAction Stop. Finally runs whether the try succeeds or its terminating error is handled. For a native executable, capture LASTEXITCODE immediately when the exit status matters.

### Practical lab
1. Use the missing-file example in the lab and confirm Missing.csv is absent.
2. Compare running with and without -ErrorAction Stop and explain whether catch executes.
3. Keep -Verbose on the teaching completion message and confirm it appears in both success and failure paths.
4. Capture timestamps and actionable error information in scripts without exposing sensitive values.

### Commands
```powershell
try {
    Get-Item C:\Lab\Missing.csv -ErrorAction Stop
} catch {
    Write-Warning $_.Exception.Message
} finally {
    Write-Verbose 'Read attempt finished' -Verbose
}
```

### Verify and recover
Expect a warning and a verbose completion message when the file is missing. If it exists, use another authorized non-existing path. These checks do not modify files. For scripts with logs or data writes, plan a cleanup path in finally and avoid treating a caught required error as success.
