# Day 02 | PowerShell vs CMD

CMD communicates largely through strings rendered by console programs. PowerShell cmdlets produce .NET objects so later commands can query properties without parsing display text. Native commands can still produce text when invoked from PowerShell. Evaluate quoting and exit codes separately for legacy tools.

### Practical lab
1. Create a non-sensitive Report.csv in C:\Lab and note its size.
2. Compare cmd.exe's bare dir list with the numeric Length value from Get-Item.
3. Use Get-Item on the same path and pipe it into Get-Member to discover type and properties.
4. Compare the numeric length using a threshold you choose rather than comparing formatted display text.

### Commands
```powershell
cmd.exe /c 'dir /b C:\Lab'
(Get-Item C:\Lab\Report.csv).Length
```

### Verify and recover
Expect a bare file name from CMD and a number of bytes from the PowerShell expression. Other files in C:\Lab may also appear in the bare directory list. Delete only the training fixture when finished.
