# Day 12 | Remote Computer Management

PowerShell Remoting uses a session endpoint. Windows WinRM in a domain can use Kerberos with a hostname and correctly configured domain infrastructure. The remote endpoint controls the engine and visible privileges. Restrict management access and keep authorization explicit.

### Practical lab
1. Use Lab CLIENT01 and an approved admin station on the isolated management network.
2. Confirm AD DNS, time and the intentional WinRM listener and approved firewall scope from the lab baseline.
3. Run Test-WSMan -ComputerName CLIENT01 -Authentication Kerberos, then the read-only status query.
4. Compare results with a local service read on CLIENT01. For interactive practice, open and exit an authorized Enter-PSSession using Kerberos.

### Commands
```powershell
Invoke-Command -ComputerName CLIENT01 `
    -Authentication Kerberos -ScriptBlock {
        Get-Service -Name EventLog |
            Select-Object Name, Status
    }
```

### Verify and recover
Expect the sample service object to include remote attribution such as PSComputerName. Verify which endpoint and engine were used. Never expose WinRM publicly or broaden TrustedHosts to bypass diagnosis. Remove temporary lab grants when finished.
