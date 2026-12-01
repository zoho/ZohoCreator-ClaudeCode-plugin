# Set Variable

The `set variable` task assigns a value to a local variable or a form field in Zoho Creator. It returns the stored value.

Supported in all Zoho Creator workflow events.

## Syntax

### Declare a variable

```
<variable> = <expression>;
```

| Parameter | Description |
|-----------|-------------|
| `<variable>` | Variable to hold the value. |
| `<expression>` | Value to assign. |

- Variables don't need to be declared before use.
- Reassigning a variable overwrites its existing value.

### Set a field value

```
input.<field_link_name> = <expression>;
```

| Parameter | Description |
|-----------|-------------|
| `<field_link_name>` | Link name of the form field. |
| `<expression>` | Value to assign to the field. |

- Mandatory fields must not be assigned a null value — this will stop execution at runtime.
- Signature and Formula fields cannot be set using this task.
- Auto Number, Formula, and system fields should not be set — Zoho Creator assigns them automatically.
- If a value is set in On Validate or On Success, it overwrites any value entered in the UI on form submission.
- When used in On Load, the field's maximum characters limit is ignored; it applies again if the field is edited.

## Examples

### Example 1: Assign a variable

```
temp = 0;
```

### Example 2: Set field values based on conditions

```
for each rec in Employee[Department == "Sales"]
{
    if(rec.Salary < 50000)
    {
        input.Eligible = true;
        input.ReviewDate = zoho.currentdate;
    }
}
```

## Related Links

- [fields.md](../../../../forms/fields.md)
- [condition.md](../general/condition.md)
