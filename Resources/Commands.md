# Command reference

### Day 01 | What Is PowerShell?
```powershell
$PSVersionTable
```

### Day 02 | PowerShell vs CMD
```powershell
cmd.exe /c 'dir /b C:\Lab'
(Get-Item C:\Lab\Report.csv).Length
```

### Day 03 | Cmdlets, Help and Command Discovery
```powershell
Get-Command -Name Get-Service
```

### Day 04 | Variables and Data Types
```powershell
$name = 'CLIENT01'       # String
$count = 15              # Integer
$ready = $true           # Boolean
$pcs = @('DC01', $name)  # Array
$pc = @{ Name = $name }  # Hashtable
$pcs[1]
$pc['Name']
```

### Day 05 | Objects and the Pipeline
```powershell
Get-Service -Name EventLog, Spooler |
    Select-Object Name, Status
```

### Day 06 | Filtering, Sorting and Selecting
```powershell
Get-Service -Name EventLog, Spooler |
    Where-Object { $_.Status -eq 'Running' } |
    Sort-Object Name |
    Select-Object Name, Status
```

### Day 07 | Conditions and Loops
```powershell
foreach ($pc in 'DC01', 'CLIENT01') {
    if ($pc -eq 'DC01') {
        "Check DNS on $pc"
    } else {
        "Check client policy on $pc"
    }
}
```

### Day 08 | Functions and Reusable Scripts
```powershell
function Get-LabStatus {
    param([string]$Name)
    Get-Service -Name $Name |
        Select-Object Name, Status
}
Get-LabStatus -Name EventLog
```

### Day 09 | File and Folder Management
```powershell
Test-Path C:\Lab\Archive
Get-ChildItem C:\Lab
Copy-Item C:\Lab\Report.csv `
    C:\Lab\Archive\Report.csv -WhatIf
```

### Day 10 | Windows Services and Processes
```powershell
Get-Service -Name EventLog |
    Select-Object Name, Status
Get-Process -Name explorer |
    Select-Object Name, Id
```

### Day 11 | Active Directory Administration
```powershell
Get-ADComputer -Identity CLIENT01 |
    Select-Object Name, DNSHostName
```

### Day 12 | Remote Computer Management
```powershell
Invoke-Command -ComputerName CLIENT01 `
    -Authentication Kerberos -ScriptBlock {
        Get-Service -Name EventLog |
            Select-Object Name, Status
    }
```

### Day 13 | CSV Reports and Bulk Administration
```powershell
$path = 'C:\Lab\Services.csv'
try {
    Get-Service -Name EventLog, Spooler -ErrorAction Stop |
        Select-Object Name, Status |
        Export-Csv -LiteralPath $path -NoTypeInformation -NoClobber -ErrorAction Stop
    foreach ($row in (Import-Csv -LiteralPath $path -ErrorAction Stop)) {
        "Review $($row.Name)"
    }
} catch {
    Write-Warning $_.Exception.Message
}
```

### Day 14 | Scheduled Tasks and Automation
```powershell
powershell.exe -NoProfile -File C:\Lab\Inventory.ps1
```

### Day 15 | Error Handling and Troubleshooting
```powershell
try {
    Get-Item C:\Lab\Missing.csv -ErrorAction Stop
} catch {
    Write-Warning $_.Exception.Message
} finally {
    Write-Verbose 'Read attempt finished' -Verbose
}
```

### Get-LocalInventory.ps1
Use locally with CIM access. Expect an object with OS caption, engine and last boot.
```powershell
[CmdletBinding()]
param()

$os = Get-CimInstance -ClassName Win32_OperatingSystem -ErrorAction Stop
[pscustomobject]@{
    ComputerName = $env:COMPUTERNAME
    Edition      = $PSVersionTable.PSEdition
    PSVersion    = $PSVersionTable.PSVersion.ToString()
    OS           = $os.Caption
    LastBoot     = $os.LastBootUpTime
}
```

### Get-LabServiceStatus.ps1
Use -Name EventLog or an authorized list. Expect one Name/DisplayName/Status object per service. Missing services stop the script.
```powershell
[CmdletBinding()]
param(
    [ValidateNotNullOrEmpty()]
    [string[]]$Name = @('EventLog')
)

foreach ($serviceName in $Name) {
    Get-Service -Name $serviceName -ErrorAction Stop |
        Select-Object Name, DisplayName, Status
}
```

### Get-LabDiskSpace.ps1
Use a threshold from 1 to 99. Expect a row per fixed logical disk. BelowLimit uses the unrounded percentage.
```powershell
[CmdletBinding()]
param(
    [ValidateRange(1, 99)]
    [int]$WarnBelowPercent = 15
)

Get-CimInstance -ClassName Win32_LogicalDisk -Filter 'DriveType = 3' -ErrorAction Stop |
    Where-Object { $_.Size -gt 0 } |
    ForEach-Object {
        $percent = 100 * $_.FreeSpace / $_.Size
        [pscustomobject]@{
            Drive       = $_.DeviceID
            FreeGiB     = [math]::Round($_.FreeSpace / 1GB, 2)
            FreePercent = [math]::Round($percent, 1)
            BelowLimit  = $percent -lt $WarnBelowPercent
        }
    }
```

### Get-LabAdComputers.ps1
Use an existing permitted OU and the ActiveDirectory module. Expect a name, DNS hostname and enabled indicator for each visible computer.
```powershell
[CmdletBinding()]
param(
    [ValidateNotNullOrEmpty()]
    [string]$SearchBase = 'OU=Pilot PCs,DC=ad,DC=example,DC=com'
)

Import-Module ActiveDirectory -ErrorAction Stop
Get-ADComputer -Filter * -SearchBase $SearchBase -Server 'dc01.ad.example.com' -ErrorAction Stop |
    Select-Object Name, DNSHostName, Enabled
```

### Get-LabRemoteInventory.ps1
Requires configured Kerberos remoting and authorization to a named lab host. Expected output is a remote object with OS and boot timestamp.
```powershell
[CmdletBinding()]
param(
    [ValidateSet('CLIENT01', 'FS01')]
    [string]$ComputerName = 'CLIENT01'
)

Invoke-Command -ComputerName $ComputerName -Authentication Kerberos -ErrorAction Stop -ScriptBlock {
    $os = Get-CimInstance -ClassName Win32_OperatingSystem -ErrorAction Stop
    [pscustomobject]@{
        ComputerName = $env:COMPUTERNAME
        OS           = $os.Caption
        LastBoot     = $os.LastBootUpTime
    }
}
```

### Inventory.ps1
Writes a new CSV under C:\Lab, emits the resulting path and exits 0. Failure emits an error and exits 1. This file-write example is intended for the approved lab task only.
```powershell
[CmdletBinding()]
param()

$folder = 'C:\Lab'
$report = Join-Path $folder ('Inventory-{0}.csv' -f (Get-Date -Format 'yyyyMMdd-HHmmss-fff'))
try {
    if (-not (Test-Path -LiteralPath $folder -PathType Container)) {
        throw "Report folder is missing: $folder"
    }
    Get-Service -Name EventLog -ErrorAction Stop |
        Select-Object @{Name='Computer';Expression={$env:COMPUTERNAME}},Name,Status |
        Export-Csv -LiteralPath $report -NoTypeInformation -Encoding UTF8 -NoClobber -ErrorAction Stop
    if (-not (Test-Path -LiteralPath $report -PathType Leaf)) {
        throw "Report was not created: $report"
    }
    Write-Output $report
    exit 0
} catch {
    Write-Error -Message $_.Exception.Message
    exit 1
}
```
