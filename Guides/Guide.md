# Learn PowerShell for IT Administrators in 15 Days

Prepared by Nisar Muhammad · @nisarmohammed

## Lab setup and prerequisites

### Baseline and lab
Use Windows PowerShell 5.1 on a Windows 11 or Windows Server 2025 lab VM. Use PowerShell 7 separately if installed and check module support, endpoint identity and output differences. Open a standard user session for local exercises. Make an authorized C:\Lab with Archive and a non-sensitive Report.csv fixture before working with files. For remote and AD lessons use an isolated switch, CLIENT01 at 192.168.50.20/24, DC01 at 192.168.50.10/24 with AD DNS and the fictional ad.example.com domain. Optional FS01 uses 192.168.50.40/24. Keep production settings and identities out of the examples.

### Prerequisites by exercise
Use the Active Directory guide for forest and member setup. DNS Days 04 and 10 explain record diagnosis. Networking Days 06-07 and 09-11 introduce IP addressing, DHCP, DNS and ports. Follow the existing DHCP guide if you want a separate isolated DHCP exercise. Install RSAT on an authorized management station for Active Directory cmdlets only when needed; confirm module discovery first. Use a deliberately configured domain remoting endpoint with scoped network access for Day 12.

### Safeguards
The inventory scripts read system information. Export-Csv writes a file, scheduling creates a task, and service changes affect workloads. Use WhatIf only where implemented and validate all paths first. Protect reports and use a dedicated task account with the least required permission. Use documented trust/signing procedures for scripts.


## Day 01 | What Is PowerShell?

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


## Day 02 | PowerShell vs CMD

CMD communicates largely through strings rendered by console programs. PowerShell cmdlets produce .NET objects so later commands can query properties without parsing display text. Native commands can still produce text when invoked from PowerShell. Evaluate quoting and exit codes separately for legacy tools.

### Practical lab
1. Create a non-sensitive Report.csv in C:\Lab and note its size.
2. Compare cmd.exe's bare dir list with the numeric Length value from Get-Item.
3. Use Get-Item on the same path and pipe it into Get-Member to discover type and properties.
4. Compare the numeric length using a threshold you choose rather than comparing formatted display text.

### Commands
```powershell
cmd.exe /c 'dir /b C:\Lab'
(Get-Item C:\Lab\Report.csv).Length
```

### Verify and recover
Expect a bare file name from CMD and a number of bytes from the PowerShell expression. Other files in C:\Lab may also appear in the bare directory list. Delete only the training fixture when finished.


## Day 03 | Cmdlets, Help and Command Discovery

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


## Day 04 | Variables and Data Types

Variables store values, including strings, numbers, Booleans, arrays and hashtables. Arrays are zero-indexed. Hashtables map keys to values. Double quotes expand variables; single quotes are usually literal. Compare with operators such as -eq, -gt and -like; guard input before using it.

### Practical lab
1. Run the sample assignments in a fresh standard session.
2. Read the second array item and the Name key.
3. Test that the integer exceeds ten and inspect the returned Boolean.
4. Compare 'Host $name' with "Host $name" and explain why they print different text.

### Commands
```powershell
$name = 'CLIENT01'       # String
$count = 15              # Integer
$ready = $true           # Boolean
$pcs = @('DC01', $name)  # Array
$pc = @{ Name = $name }  # Hashtable
$pcs[1]
$pc['Name']
```

### Verify and recover
The array and hashtable examples both return CLIENT01. Assignments affect only the current session. Close the teaching session to clear scratch values.


## Day 05 | Objects and the Pipeline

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


## Day 06 | Filtering, Sorting and Selecting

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


## Day 07 | Conditions and Loops

Use if, elseif and else to choose actions. A foreach statement iterates an existing collection. A ForEach-Object pipeline can process objects as they arrive. Prefer explicit conditions and small fixtures before connecting a loop to any state-changing command.

### Practical lab
1. Run the loop for the two fictional hostnames.
2. Add an elseif branch for FS01 and put a generic message in else.
3. Add a comparison name and count outputs.
4. Exercise the empty input case and decide whether your script should stop or return an empty result.

### Commands
```powershell
foreach ($pc in 'DC01', 'CLIENT01') {
    if ($pc -eq 'DC01') {
        "Check DNS on $pc"
    } else {
        "Check client policy on $pc"
    }
}
```

### Verify and recover
The printed example returns two messages, with no system changes. Compare branch order and avoid adding any administration cmdlet until targeting and input are independently verified.


## Day 08 | Functions and Reusable Scripts

A function packages repeatable behavior and declares parameters. Small read-only functions should return useful objects so callers can filter and export. Use ValidateSet for a small allowed vocabulary or ValidateNotNullOrEmpty for required input. Execution policy helps prevent unintended script runs; it is not a security boundary.

### Practical lab
1. Run the local Get-LabStatus example in Windows PowerShell 5.1.
2. Save a copy to a .ps1 file in C:\Lab. Add validation around the Name parameter and test a valid installed service and an empty name.
3. Inspect Get-ExecutionPolicy -List before running stored scripts. Follow approved signing or trust procedures.
4. Retest with an unelevated account; surface explanatory errors rather than returning ambiguous results.

### Commands
```powershell
function Get-LabStatus {
    param([string]$Name)
    Get-Service -Name $Name |
        Select-Object Name, Status
}
Get-LabStatus -Name EventLog
```

### Verify and recover
Expect an object with Name and Status for the requested service. A missing service needs a clear error. A function definition changes only session state unless written to disk. Close the session or remove only the test script when finished.


## Day 09 | File and Folder Management

Work with explicit paths and use -LiteralPath when user-supplied names may contain wildcard characters. Test-Path validates existence; Get-ChildItem inventories content. Copy-Item and Move-Item write data. Preview supported changes with -WhatIf and use -Confirm when a command supports it.

### Practical lab
1. Create the authorized training folders C:\Lab and C:\Lab\Archive and a small non-sensitive Report.csv manually.
2. Verify both source and destination using Test-Path with -LiteralPath.
3. Run the copy preview. Compare the WhatIf message with both intended paths.
4. Inspect Get-Command Copy-Item -Syntax for options including WhatIf and Confirm. Only perform a real copy in the lab if desired and authorized.

### Commands
```powershell
Test-Path C:\Lab\Archive
Get-ChildItem C:\Lab
Copy-Item C:\Lab\Report.csv `
    C:\Lab\Archive\Report.csv -WhatIf
```

### Verify and recover
A preview describes the copy without performing it. If a real copy was made as a separate experiment, compare source and destination hashes; remove only the known lab copy after verification.


## Day 10 | Windows Services and Processes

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


## Day 11 | Active Directory Administration

The ActiveDirectory RSAT module queries directory data with Get-ADUser, Get-ADComputer and Get-ADGroupMember. Filters and SearchBase control results. Use the narrowest scope that answers the request and collect only permitted properties. Verify DNS and domain connectivity before treating empty results as absent data.

### Practical lab
1. Follow the Active Directory learning guide for the domain and CLIENT01.
2. Open 5.1 on an authorized station, confirm the ActiveDirectory module and ensure internal DNS resolves DC01.
3. Run the poster query for CLIENT01, then review a fictional pilot user's Name and Enabled with Get-ADUser.
4. Use Get-ADGroupMember on a known lab security group and document whether nested results are needed before requesting recursion.

### Commands
```powershell
Get-ADComputer -Identity CLIENT01 |
    Select-Object Name, DNSHostName
```

### Verify and recover
Expect CLIENT01 and its fictional DNSHostName when registered. Specify an existing allowed OU with -SearchBase when running the reusable report. The examples are directory reads, but reports can be sensitive. Use a read-authorized account and limit exported attributes to the purpose. No changes to user, computer or group objects are part of this lesson.


## Day 12 | Remote Computer Management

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


## Day 13 | CSV Reports and Bulk Administration

Export-Csv serializes selected object properties into a CSV file. Import-Csv reconstructs rows as objects with string properties. Choose stable column names, use the proper encoding and validate rows before any bulk action. The lab example writes a report file and prints messages without changing system configuration.

### Practical lab
1. Review the service inventory output before writing.
2. On the lab station run the sample with the reserved C:\Lab\Services.csv filename. Inspect the CSV header and choose -Encoding UTF8 if exchanging non-ASCII values.
3. Import the rows and verify Name and Status properties.
4. Use a review-only loop. For any future mutating workflow, validate input, reject duplicate targets and preview supported operations before approval.

### Commands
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

### Verify and recover
The export stops on failure, so the guarded import never reads a stale report. -NoClobber rejects an existing file. After inspecting the prior report, archive it or change the path variable for a fresh rerun. Example CSV and printed Review lines are separate outputs. Confirm two expected rows only if both services exist. Keep object data intact until export. Remove only the created test report, or keep it as non-sensitive lab evidence.


## Day 14 | Scheduled Tasks and Automation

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


## Day 15 | Error Handling and Troubleshooting

Use try for fallible work and catch for terminating errors. Many cmdlets emit non-terminating errors unless you specify -ErrorAction Stop. Finally runs whether the try succeeds or its terminating error is handled. For a native executable, capture LASTEXITCODE immediately when the exit status matters.

### Practical lab
1. Use the missing-file example in the lab and confirm Missing.csv is absent.
2. Compare running with and without -ErrorAction Stop and explain whether catch executes.
3. Keep -Verbose on the teaching completion message and confirm it appears in both success and failure paths.
4. Capture timestamps and actionable error information in scripts without exposing sensitive values.

### Commands
```powershell
try {
    Get-Item C:\Lab\Missing.csv -ErrorAction Stop
} catch {
    Write-Warning $_.Exception.Message
} finally {
    Write-Verbose 'Read attempt finished' -Verbose
}
```

### Verify and recover
Expect a warning and a verbose completion message when the file is missing. If it exists, use another authorized non-existing path. These checks do not modify files. For scripts with logs or data writes, plan a cleanup path in finally and avoid treating a caught required error as success.


## Troubleshooting scenarios

### 01 | Wrong shortcut opens PowerShell 7
Read PSVersionTable, then explicitly open Windows PowerShell 5.1 with powershell.exe.

### 02 | A module loads in one shell only
Check module requirements, engine and module paths. Use the documented compatible shell for that command.

### 03 | Get-Item length is blank
Check whether the path points to a directory rather than a file. Verify type and path separately.

### 04 | A CMD command behaves differently in PowerShell
Check aliases, quoting and executable selection. Invoke cmd.exe only for the legacy CMD-specific syntax you actually need.

### 05 | Help has only autogenerated syntax
Use Microsoft Learn or approve an appropriate Update-Help run when the environment permits it.

### 06 | Get-Command cannot locate an AD cmdlet
Check whether RSAT and the ActiveDirectory module are available in the current engine and on the selected host.

### 07 | Array index selects the wrong host
Print each element with its index and verify the ordering. Prefer an explicit key if there is no stable order.

### 08 | Variable name appears literally in the output
Check single versus double quoting and use a subexpression for property expansions where needed.

### 09 | Select-Object reports an empty field
Use Get-Member to confirm the property exists and inspect the object before projection.

### 10 | CSV contains formatting metadata
Remove Format-Table before Export-Csv. Project the desired properties with Select-Object.

### 11 | Sort puts text value 100 before 20
Check if the property came from CSV as text. Validate and convert to a numeric type before sorting.

### 12 | Empty result is interpreted as script failure
Inspect the predicate and input independently. Treat zero matches as a documented possible result.

### 13 | All hosts get the same branch
Check comparison operator, exact variable and condition order. Print the input and predicate separately.

### 14 | A loop performs duplicate work
Check duplicate input values and define idempotent behavior before connecting a mutating operation.

### 15 | The .ps1 is blocked despite being readable
Inspect effective execution policy and file provenance, then use the approved trust or signing workflow. Do not permanently disable protections.

### 16 | A simple function gives an unclear missing-service error
Use a named parameter and explicit -ErrorAction Stop at the lookup, then handle the exception usefully in the caller.

### 17 | Preview uses an unintended destination
Print resolved source and destination and verify Archive exists before any real copy. Stop if the resolved path falls outside the lab.

### 18 | File already exists at the target
Decide whether overwrite is allowed and compare hashes. Preserve the existing file unless the test explicitly authorizes replacement.

### 19 | Get-Process explorer returns no matches
The lab may lack Desktop Experience or an interactive shell. Use Get-Process -Id $PID as a read-only alternative.

### 20 | A service display name does not match -Name
List Name and DisplayName, and use the stable service Name or the appropriate DisplayName parameter.

### 21 | AD cmdlet is not installed
Check RSAT availability and planned installation. Use the supported administration station rather than changing an unrelated host.

### 22 | Query locates no matching computer
Verify the computer name and domain, then check connectivity and read access. Confirm that the account object exists in the intended scope.

### 23 | WinRM replies, but remote session is denied
Check endpoint configuration and the user's permitted group and rights. Do not substitute broad administrator privileges.

### 24 | A remote property loses its methods
Remote results commonly arrive deserialized. Perform method-dependent analysis on the remote endpoint where appropriate.

### 25 | CSV header is unexpected
Inspect the raw header and delimiter, then import using the correct schema and verify property names before any loop.

### 26 | A rerun overwrites an earlier report
Use a new run-specific path or explicitly manage overwrite behavior with a documented retention policy.

### 27 | Task reports success but report is missing
Verify the expected output path and working directory. Make the script assert successful file creation before exiting.

### 28 | Task starts but cannot write reports
Review the run identity and both filesystem and share ACLs if applicable. Grant only required access to the intended report folder.

### 29 | Catch never runs for a missing item
Check if the cmdlet emitted a non-terminating error. Add -ErrorAction Stop for the tested call and compare behavior.

### 30 | Verbose completion line is hidden
Enable verbose output through -Verbose or the intended preference for that session. Do not infer that finally did not run from a hidden stream alone.


## Interview questions and answers

### 01 | Can PowerShell 7 replace 5.1 everywhere?
They can coexist. Check requirements for each module or script and verify behavior in the intended engine before standardizing.

### 02 | Why start as a standard user?
It minimizes impact and exposes permission requirements while learning. Elevate only the specific authorized operation that needs it.

### 03 | What does PSEdition tell you?
It distinguishes Desktop from Core and helps identify compatibility. The exact PSVersion is a separate value.

### 04 | Why avoid parsing formatted directory output?
Column widths, locale and display changes can break parsing. A typed Length property works as numeric data.

### 05 | Does a native program gain object output in PowerShell?
Not automatically. Most native output enters PowerShell as text unless you parse or convert its format.

### 06 | What does Get-Member reveal?
Type, properties and methods of the objects passed to it. It helps identify stable fields for scripts.

### 07 | Why use Get-Command -All for a name collision?
It lists alternative candidates, including aliases/functions and executables. Source and type help you choose the intended command explicitly.

### 08 | Does Get-Help show actual output types reliably for every command?
It documents expected behavior, but real objects may differ by parameters and version. Inspect the actual result with Get-Member.

### 09 | What is module qualification?
ModuleName\\CommandName selects a command from the named module and helps avoid collisions.

### 10 | Which index is the first array element?
Index zero. Index one is the second element.

### 11 | When use a hashtable instead of an array?
Use it when values should be looked up by meaningful keys or when passing named parameters via splatting.

### 12 | What is the danger of treating a nonempty string as a Boolean?
A string such as 'False' is nonempty and can convert to true. Compare or validate explicit values.

### 13 | What is the difference between a property and a method?
A property describes data such as Status. A method performs behavior and may change state; verify it before invocation.

### 14 | Why should Format-Table normally terminate the data pipeline?
It produces formatting objects for display rather than the original data values your next command may expect.

### 15 | How can you check if a command accepts pipeline input?
Inspect the parameter help for Accept pipeline input and test binding with a small known object.

### 16 | What does $_ represent in Where-Object?
It is the current pipeline object. Property access such as $_.Status evaluates that item.

### 17 | What is the difference between filtering and selecting?
Filtering removes whole objects; selecting properties preserves each included object but narrows its fields.

### 18 | Why filter at the source when available?
It can reduce processing and data transfer, especially for directory or event queries.

### 19 | When does elseif run?
It evaluates when preceding conditions did not match. The first matching branch runs.

### 20 | Why test the empty collection?
It reveals whether the script silently does nothing or needs to surface a missing-input condition.

### 21 | When use foreach versus ForEach-Object?
Use foreach for a collection you already have. Pipeline processing is useful when objects arrive incrementally.

### 22 | Why return objects rather than Write-Host messages?
A caller can sort, filter, test and export objects. A host message mainly serves an interactive reader.

### 23 | What does ValidateSet do?
It rejects argument values outside a defined list before the function body runs.

### 24 | Is execution policy an authorization boundary?
No. Use trusted sources, code signing where required, application controls and least privilege for defense.

### 25 | Does -WhatIf prove all permissions and outcomes?
No. It previews actions where implemented. It cannot guarantee the real action will succeed or that no prerequisite will fail.

### 26 | What is the difference between Copy-Item and Move-Item?
Copy leaves the source in place. Move relocates it. Verify the destination and conflicts before any operation.

### 27 | Why use -LiteralPath for file input?
It prevents wildcard interpretation of characters such as brackets, so the specified path is treated literally.

### 28 | Why can a process appear twice under one name?
Multiple instances can share a process name. A PID identifies an instance at the time of observation.

### 29 | Can one service map to a shared process?
Yes. Multiple Windows services can run in a shared host, so terminating that process can affect other services.

### 30 | What must you check before restarting a service?
Authorization, dependencies, recovery behavior, workload impact and planned verification. Avoid changes in this read-only drill.

### 31 | Why prefer a narrow AD filter and SearchBase?
They reduce data volume and limit reporting to the intended branch. That lowers troubleshooting noise and unnecessary directory load.

### 32 | Does recursive group membership preserve nested group structure?
Recursive expansion can return leaf members but does not itself preserve the original nesting relationships. Query nonrecursively when documenting direct structure.

### 33 | Why use the module in 5.1 for the course?
It is the established lab baseline. Test the module and environment before assuming equivalent behavior in a different engine or compatibility session.

### 34 | Why use a domain hostname with Kerberos?
The normal Kerberos path uses service identities tied to names. Use the documented target name and check name resolution.

### 35 | How does Invoke-Command differ from Enter-PSSession?
Invoke-Command executes a script block for repeatable work; Enter-PSSession opens an interactive session on one endpoint.

### 36 | Can a successful Test-WSMan prove command authorization?
No. Transport and authentication can work while the endpoint denies a session. Verify authorization with an approved harmless command.

### 37 | Why do imported numeric values sort unexpectedly?
CSV properties come back as strings. Validate and cast the appropriate fields before numeric operations.

### 38 | Why should the export and import use the same path variable?
It keeps the review tied to the intended output. Guard import behind successful export so an old file is never mistaken for the current result.

### 39 | How can a bulk admin workflow stay safe?
Split planning from application, validate rows and intended targets, use least privilege and WhatIf where supported, and capture clear before/after results.

### 40 | Why use -NoProfile?
It limits dependency on interactive profile settings. Explicitly load the modules and configuration the task needs.

### 41 | Why can a script work interactively and fail in Task Scheduler?
The run account, working directory, elevation, environment, mapped drives and permissions may differ.

### 42 | Why log a meaningful exit code?
Task Scheduler can report failure even without an interactive console. The code should return nonzero when required output fails.

### 43 | What makes an error enter catch?
It must be terminating in the try block. For many commands -ErrorAction Stop promotes an otherwise non-terminating error.

### 44 | What belongs in finally?
Cleanup that must run either way, such as closing an open resource. Keep irreversible actions outside a generic cleanup block.

### 45 | How do you check native failures in Windows PowerShell?
Check $LASTEXITCODE immediately after the executable and decide how to surface failure. A native nonzero result does not always behave like a catchable cmdlet error.

### 46 | When does a function need SupportsShouldProcess?
Use it for appropriate operations that modify state, and guard the actual modification with ShouldProcess. Give accurate action and target descriptions so WhatIf and Confirm are meaningful.

### 47 | What should a scheduled inventory log record for each run?
Record a run identifier, timestamps, approved target, report path, and success or failure status. Include an actionable error summary when needed and omit credentials or sensitive payloads.

### 48 | What can a ValidatePattern check guarantee?
It can check the shape of a value. It does not establish identity, authorization or membership in an approved target list.

### 49 | Why set NoTypeInformation on CSV export in 5.1?
It omits the type metadata line that otherwise precedes the header. That makes the file easier for other CSV readers to consume.

### 50 | Why separate data collection from scheduling?
You can test the script interactively before adding task-specific identities, permissions and timing. Then task troubleshooting has fewer unknowns.


## Practical exercises

1. Record your engine baseline.

2. Compare a file's byte count and displayed size.

3. Find the type and the parameters of Get-Service.

4. Return the first computer and the keyed Name.

5. Demonstrate projection without losing objects.

6. Return Name and Status for stopped services.

7. Add a specific branch for FS01.

8. Add empty-input validation to Get-LabStatus.

9. Plan a safe migration preview.

10. Inventory without changing state.

11. Design a minimal computer report.

12. Design a read-only remote test.

13. Validate a CSV without acting on its rows.

14. Specify all three action fields.

15. Demonstrate both branches safely.


## Exercise answers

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


## Capstone project

### Objective
Build a repeatable fictional help-desk inventory workflow that collects local information, reports service and disk status, and validates CSV output without changing production systems.

### Implementation
1. Record the engine, management source and explicit lab target list. Start with the read-only local inventory and service checks. Document installed module versions and any permissions required.
2. Run the disk report and review objects before formatting. Choose a warning threshold and verify its calculation against the returned free and total bytes.
3. Optional domain extension: query CLIENT01 within the approved lab scope and run the read-only Kerberos inventory on that host only. Record which systems were contacted and distinguish transport failure from authorization failure.
4. Save the scheduled Inventory.ps1 in C:\Lab. Run it manually with the intended user. Check output columns and ensure a second run uses a new filename. Confirm it returns a nonzero code if the output folder is unavailable.
5. Set up one lab scheduled task using the action from Day 14. Validate report timestamp and task status, then disable the task and confirm it will not run again.

### Acceptance
Collect one typed inventory result, one service result, one disk report, sample CSV columns and a failure log or error message. Compare output objects before export. For domain work preserve only fictional identifiers in notes. No AD memberships or services should be changed.

### Rollback
Disable and remove only the test task. Archive or remove the consented lab CSV files, leave original fixtures intact, and remove temporary permissions only if the exercise added them.


## Command reference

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


## Glossary

AST | Abstract syntax tree produced by a PowerShell parser.

Cmdlet | A PowerShell command conforming to its command model.

Desktop / Core | PSEdition values typically associated with Windows PowerShell 5.1 and modern PowerShell respectively.

Idempotence | Repeat execution leaves the intended state unchanged after the first successful application.

Kerberos | Domain authentication mechanism used by the authorized remoting lab.

Module | Package of commands and associated resources.

Pipeline | Connects command output to the next command's supported input.

Projection | Selecting the properties needed for a report.

PSObject | PowerShell object wrapper exposing members and type information.

RSAT | Remote Server Administration Tools.

Terminating error | Error that stops execution in the relevant scope and can be handled by catch.

WhatIf | Common parameter for supported actions that previews intended changes.

WinRM | Windows Remote Management service that supports the lab's WSMan connection.


## Official references and related courses

- [Differences between Windows PowerShell 5.1 and PowerShell 7](https://learn.microsoft.com/en-us/powershell/scripting/whats-new/differences-from-windows-powershell)
- [Execution policies](https://learn.microsoft.com/en-us/powershell/module/microsoft.powershell.core/about/about_execution_policies?view=powershell-5.1)
- [Invoke-Command](https://learn.microsoft.com/en-us/powershell/module/microsoft.powershell.core/invoke-command?view=powershell-5.1)
- [Try, Catch and Finally](https://learn.microsoft.com/en-us/powershell/module/microsoft.powershell.core/about/about_try_catch_finally?view=powershell-5.1)
- [Advanced function parameters](https://learn.microsoft.com/en-us/powershell/module/microsoft.powershell.core/about/about_functions_advanced_parameters?view=powershell-5.1)
- [ActiveDirectory module](https://learn.microsoft.com/en-us/powershell/module/activedirectory/?view=windowsserver2025-ps)
- [Export-Csv](https://learn.microsoft.com/en-us/powershell/module/microsoft.powershell.utility/export-csv?view=powershell-5.1)
- [Active Directory in 15 Days](https://github.com/nisarnis-prog/Learn-Active-Directory-in-15-Days)
- [DHCP Server course](https://github.com/nisarnis-prog/Learn-Active-Directory-in-15-Days/tree/main/Bonus-01-DHCP-Server)
- [DNS Server course](https://github.com/nisarnis-prog/Learn-Active-Directory-in-15-Days/tree/main/Bonus-02-DNS-Server)
- [Networking in 15 Days](https://github.com/nisarnis-prog/Learn-Networking-from-Scratch-in-15-Days)
