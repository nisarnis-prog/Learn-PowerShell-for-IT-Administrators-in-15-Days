# Day 01 | What Is PowerShell?

PowerShell combines an interactive shell, a scripting language, a command discovery system and structured pipelines. Windows PowerShell 5.1 uses the Desktop edition and powershell.exe; PowerShell 7 usually reports Core and starts from pwsh.exe. Both can coexist, and each process loads its own modules and configuration. This course uses 5.1 as the Windows infrastructure baseline.

### Practical lab
1. Open Windows PowerShell with a standard lab account.
2. Read PSVersion and PSEdition from the displayed PSVersionTable.
3. If PowerShell 7 is already installed, open it separately and compare its version and module list.
4. Record the engine in which you verified any example. Avoid launching as admin for everyday exploration.

### Commands
```powershell
$PSVersionTable
```

### Verify and recover
Expect a 5.1 version and Desktop in the stated baseline. Exact build values differ. Check module and remoting endpoint compatibility before switching versions. These checks read session information and need no rollback.
