# Day 10 | Windows Services and Processes

A Windows service is managed by Service Control Manager; it can be configured to start automatically and can depend on other services. A process represents a running application instance with a PID. Some services share a host process. Do not use a service display name as if it were a process identifier.

### Practical lab
1. Inventory EventLog and inspect Status and Name.
2. Inventory explorer and compare Name and Id; use Get-Process -Id $PID if the lab lacks a desktop shell.
3. Find service dependencies with the Get-Service RequiredServices and DependentServices properties.
4. Review syntax for Start-Service, Stop-Service and Restart-Service without running them.

### Commands
```powershell
Get-Service -Name EventLog |
    Select-Object Name, Status
Get-Process -Name explorer |
    Select-Object Name, Id
```

### Verify and recover
Results are live local reads and vary by machine. Never restart EventLog or a production service for this exercise. For a separate approved service change, preserve baseline status, verify impact and restore the prior state with an authorized change record.
