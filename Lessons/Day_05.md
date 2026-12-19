# Day 05 | Objects and the Pipeline

Pipelines move data as objects between PowerShell commands. Properties represent state; methods perform operations. A cmdlet can bind incoming objects by value or by compatible property name, depending on its parameter design. Formatting converts results into presentation instructions.

### Practical lab
1. Run Get-Service -Name EventLog on a lab machine that provides it.
2. Inspect properties with Get-Member and identify Name and Status.
3. Pass service objects to Select-Object and capture the output to a variable.
4. Compare the type of this output with output from Format-Table using Get-Member.

### Commands
```powershell
Get-Service -Name EventLog, Spooler |
    Select-Object Name, Status
```

### Verify and recover
Expect Name and Status rows for installed requested services; the poster values are illustrative. Substitute a known lab service if Spooler is absent. No service state changes occur in this lesson.
