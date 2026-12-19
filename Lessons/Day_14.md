# Day 14 | Scheduled Tasks and Automation

A scheduled task combines a trigger, a run identity, an action and operational settings. Use a dedicated least-privilege identity. Use explicit absolute paths and record logs, exit codes and expected report locations. Interactive environment assumptions often do not hold for the task user.

### Practical lab
1. Save and manually test the supplied Inventory.ps1 on the lab machine in C:\Lab.
2. In Task Scheduler create a lab task with a daily trigger, dedicated authorized account and Start a Program action.
3. Set Program to powershell.exe and Add arguments to -NoProfile -File C:\Lab\Inventory.ps1. Set Start in if the script deliberately depends on a working directory.
4. Inspect Last Run Result, task history and file timestamp after an approved manual lab run.

### Commands
```powershell
powershell.exe -NoProfile -File C:\Lab\Inventory.ps1
```

### Verify and recover
The poster shows an illustrative report path. The supplied script writes Inventory-<timestamp>.csv, prints the actual path and records task status via its exit code. Exit 0 is evidence of success only when the script validates its own work. Store no plaintext passwords. Remove or disable only this test task when finished and preserve evidence if required.
