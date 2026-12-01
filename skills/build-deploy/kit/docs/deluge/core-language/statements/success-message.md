# Success message

The `success message` task displays a custom message after a form submission or report action item executes successfully. It overrides any default success message set in the form properties UI.

## Syntax

```
success message <expression>;
```

| Parameter | Description |
|-----------|-------------|
| `<expression>` | The message to display. Accepts all data types. Use `input.<field_link_name>` to reference field values. |


**Note:** 
- Supported only in the **On Success** event in Zoho Creator.
- For static messages, use the product's built-in success message feature in the form properties UI. Use this Deluge syntax only when the message needs to be dynamic — i.e., when it must evaluate an expression or include field values at runtime.

## Examples

### Example 1: Static message

```
success message "Thanks for your feedback";
```

### Example 2: Message with field input

```
success message "Hi " + input.Name + ", your response has been recorded.";
```
