# Lab setup and prerequisites

### Baseline and lab
Use Windows PowerShell 5.1 on a Windows 11 or Windows Server 2025 lab VM. Use PowerShell 7 separately if installed and check module support, endpoint identity and output differences. Open a standard user session for local exercises. Make an authorized C:\Lab with Archive and a non-sensitive Report.csv fixture before working with files. For remote and AD lessons use an isolated switch, CLIENT01 at 192.168.50.20/24, DC01 at 192.168.50.10/24 with AD DNS and the fictional ad.example.com domain. Optional FS01 uses 192.168.50.40/24. Keep production settings and identities out of the examples.

### Prerequisites by exercise
Use the Active Directory guide for forest and member setup. DNS Days 04 and 10 explain record diagnosis. Networking Days 06-07 and 09-11 introduce IP addressing, DHCP, DNS and ports. Follow the existing DHCP guide if you want a separate isolated DHCP exercise. Install RSAT on an authorized management station for Active Directory cmdlets only when needed; confirm module discovery first. Use a deliberately configured domain remoting endpoint with scoped network access for Day 12.

### Safeguards
The inventory scripts read system information. Export-Csv writes a file, scheduling creates a task, and service changes affect workloads. Use WhatIf only where implemented and validate all paths first. Protect reports and use a dedicated task account with the least required permission. Use documented trust/signing procedures for scripts.
