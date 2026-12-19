# Capstone project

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
