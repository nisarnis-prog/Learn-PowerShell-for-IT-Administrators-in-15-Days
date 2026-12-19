# Interview questions and answers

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
