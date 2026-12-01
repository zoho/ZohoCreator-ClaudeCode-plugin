# Alert

The **Alert** Deluge task displays a specified message either in a pop-up window or inline below a specified field.

## Syntax

```
alert <expression>;
```

or

```
alert(<field_link_name>, <message>);
```

| Parameter | Data type | Description |
|-----------|-----------|-------------|
| `<field_link_name>` (optional) | FIELD | Link name of the field below which the error message should be displayed. |
| `<message>` | Any data type | Message to display. Can be a direct value or an expression. |

## Examples

### Example 1: Pop-up alert

```
if(Age < 18)
{
    alert "You are not authorized to make this transaction";
    cancel submit;
}
```

### Example 2: Inline alert (On Validate only)

```
if(due_date < zoho.currentdate)
{
    alert(due_date, "Enter a future date");
    cancel submit;
}
```

### Example 3: Alert on user input

```
if(Discount > 50)
{
    alert "Discount cannot exceed 50%";
}
```

## Notes

- **Inline alert** (alert with `<field_link_name>`) is supported only in the **On Validate** event.
- The **alert** task in the **On Validate** event for **Created**, **Edited**, or **Created or Edited** record events executes only if followed by [cancel submit](../user-permissions/cancel-submit.md).
- Combined output of [info](../core-language/statements/info.md) and **alert** statements in a function can be up to **500 KB**; output beyond this is truncated.
- When `<field_link_name>` is provided, the message appears below the field on form submission, clears when the field value changes (re-evaluated only on resubmission), is limited to 10 per On Validate action, and runs top-to-bottom.
- When `<field_link_name>` is omitted, the message appears as a pop-up and multiple alerts run bottom-to-top.
- If `<field_link_name>` is provided, `<message>` must be TEXT and limited to 256 characters.
