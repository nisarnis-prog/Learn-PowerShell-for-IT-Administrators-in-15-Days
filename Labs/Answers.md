# Exercise answers

1. Capture PSVersion and PSEdition. Compare with a second installed engine only if available.

2. Read Get-Item.Length as bytes. Explain why formatted listings may round or render it differently.

3. Use Get-Command for the command type, Get-Help for parameters, and Get-Member on a known returned service.

4. Use $pcs[0] for DC01 and $pc['Name'] for CLIENT01.

5. Select Name and Status, then inspect the result type. Export or reuse that projected object rather than a formatted table.

6. Filter by Stopped, sort Name, then project Name and Status. A machine with no matching services prints no data.

7. Add elseif for FS01 before else, then test DC01, CLIENT01, FS01 and one unmatched name.

8. Declare a mandatory Name with ValidateNotNullOrEmpty and pass it to Get-Service -Name. Verify a valid name and rejected empty input.

9. Resolve both paths, ensure the destination is inside the lab, check for collisions and run -WhatIf before considering a real move.

10. Read service status for EventLog and the current process using $PID. Record differences in object types and fields.

11. Query only the lab OU and project Name and DNSHostName. Avoid exporting unnecessary directory attributes.

12. Resolve authorized CLIENT01, check WSMan with Kerberos, invoke a status read, and compare PSComputerName with the approved target.

13. Import it, compare headers against expected Name and Status, reject blank or duplicate Names, and emit review messages.

14. Program powershell.exe; arguments -NoProfile -File C:\Lab\Inventory.ps1; Start in C:\Lab only if the script uses relative paths.

15. Use one known existing and one absent lab path. Confirm catch only runs on the promoted missing-item error and finally runs in both paths.
