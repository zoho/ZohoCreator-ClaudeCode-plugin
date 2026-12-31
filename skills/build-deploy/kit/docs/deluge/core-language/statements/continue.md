# Continue

The `continue` statement skips the current iteration of a loop when a condition is met and proceeds with the next iteration, without terminating the loop.

**Note:** `continue` skips only the current iteration; [break](break.md) exits the entire loop.

## Syntax

```
continue;
```

Supported in all Zoho Creator workflow events.

## Examples

### Example 1: Skip a specific value

```
colors = List();
colors.add("Green");
colors.add("Red");
colors.add("Blue");
colors.add("Teal");

for each rec in colors
{
    if(rec == "Red")
    {
        continue;
    }
    info rec;
}
```

**Returns:** Green, Blue, Teal

### Example 2: Skip inactive records in nested loop

```
for each dept in departments
{
    for each emp in dept.get("employees")
    {
        if(emp.get("status") == "inactive")
        {
            continue;
        }
        info emp.get("name") + " is active";
    }
}
```

**Returns:** Names of all active employees across all departments.

## Related Links

- [for-each-element.md](../../../built-in-functions/lists/for-each-element.md)
- [condition.md](../general/condition.md)
- [break.md](break.md)
