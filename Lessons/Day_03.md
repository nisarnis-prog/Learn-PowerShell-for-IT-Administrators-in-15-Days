# Day 03 | Cmdlets, Help and Command Discovery

Cmdlets commonly use Verb-Noun names such as Get-Service. Get-Command locates available commands and can reveal the source when names collide. Get-Help explains usage and parameters. Get-Member inspects values after execution. Modules group related commands and may autoload when available.

### Practical lab
1. Discover Get-Service and confirm it is a Cmdlet.
2. Run Get-Command -Noun Service to inventory related commands.
3. Use Get-Help Get-Service -Parameter Name and inspect examples.
4. Compare Get-Service -Name EventLog | Get-Member with the discovery output; each answers a different question.

### Commands
```powershell
Get-Command -Name Get-Service
```

### Verify and recover
The discovery output should name Get-Service and identify its type. If offline help is sparse, open the corresponding Microsoft Learn PowerShell 5.1 page. Discovery and help reads make no changes.
