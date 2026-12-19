# Day 07 | Conditions and Loops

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
