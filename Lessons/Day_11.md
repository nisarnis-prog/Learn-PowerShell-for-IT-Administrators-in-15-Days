# Day 11 | Active Directory Administration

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
