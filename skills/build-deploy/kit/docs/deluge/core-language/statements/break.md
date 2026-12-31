# Break

The `break` statement immediately terminates the current loop and resumes execution at the first statement after the loop. Use it to exit a loop early when a condition is met.

**Note:** `break` exits the entire loop; [continue](continue.md) skips only the current iteration.

## Syntax

```
break;
```

Supported in all Zoho Creator workflow events.

## Examples

### Example 1: Exit loop on match

```
colors = List();
colors.add("Green");
colors.add("Red");
colors.add("Blue");

for each rec in colors
{
    if(rec == "Red")
    {
        break;
    }
    info rec;
}
```

**Returns:** Green

### Example 2: Exit nested loop on first match

```
for each dept in departments
{
    for each emp in dept.get("employees")
    {
        if(emp.get("status") == "active")
        {
            info emp.get("name") + " is active";
            break;
        }
    }
}
```

**Returns:** Name of the first active employee in each department.

## Related Links

- [for-each-element.md](../../../built-in-functions/lists/for-each-element.md)
- [condition.md](../general/condition.md)
- [continue.md](continue.md)
