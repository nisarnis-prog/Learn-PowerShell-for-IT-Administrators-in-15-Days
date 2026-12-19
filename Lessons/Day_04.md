# Day 04 | Variables and Data Types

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
