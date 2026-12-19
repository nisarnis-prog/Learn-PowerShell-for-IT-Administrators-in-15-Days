# Day 06 | Filtering, Sorting and Selecting

Where-Object keeps objects satisfying its predicate. Sort-Object orders remaining objects by a field. Select-Object projects properties or limits result counts. Filter at the source where a command offers a strong filter, especially across a network.

### Practical lab
1. Run the sample for the known local services.
2. First test only the Where-Object predicate.
3. Add Sort-Object Name and then Select-Object Name, Status.
4. Change the filter to Stopped and compare counts. Use @(...).Count to distinguish zero, one and many results consistently.

### Commands
```powershell
Get-Service -Name EventLog, Spooler |
    Where-Object { $_.Status -eq 'Running' } |
    Sort-Object Name |
    Select-Object Name, Status
```

### Verify and recover
Expect only Running services in the first view. With no match, empty output is valid. The code reads services and makes no changes.
