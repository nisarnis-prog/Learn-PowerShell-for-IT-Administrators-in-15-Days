# Day 09 | File and Folder Management

Work with explicit paths and use -LiteralPath when user-supplied names may contain wildcard characters. Test-Path validates existence; Get-ChildItem inventories content. Copy-Item and Move-Item write data. Preview supported changes with -WhatIf and use -Confirm when a command supports it.

### Practical lab
1. Create the authorized training folders C:\Lab and C:\Lab\Archive and a small non-sensitive Report.csv manually.
2. Verify both source and destination using Test-Path with -LiteralPath.
3. Run the copy preview. Compare the WhatIf message with both intended paths.
4. Inspect Get-Command Copy-Item -Syntax for options including WhatIf and Confirm. Only perform a real copy in the lab if desired and authorized.

### Commands
```powershell
Test-Path C:\Lab\Archive
Get-ChildItem C:\Lab
Copy-Item C:\Lab\Report.csv `
    C:\Lab\Archive\Report.csv -WhatIf
```

### Verify and recover
A preview describes the copy without performing it. If a real copy was made as a separate experiment, compare source and destination hashes; remove only the known lab copy after verification.
