# Info

The **info** Deluge task is a debugging statement that prints the value of an expression during script execution. Use it to inspect variables, verify logic, and trace execution flow while building and testing scripts.

## Syntax

```
info <expression>;
```

| Parameter | Data type | Description |
|-----------|-----------|-------------|
| `<expression>` | Any data type | Value or expression to display. Can be a literal, variable, constant, operator, or function call that evaluates to a value. |

## Examples

### Example 1: Print a literal value

```
info "Hello World"; // Returns Hello World
info 1;             // Returns 1
```

### Example 2: Print a field value (Zoho Creator)

Display the value of the file upload field `Employee_resume` for the employee named "John". Output format: `<file-id>_<file-name>.<file-type>`.

```
var = Fields[Employee_Name == "John"];
info var.Employee_resume;
```

### Example 3: Print an expression result

```
total = 250;
discount = 50;
info "Final price: " + (total - discount);
```

## Notes

- In **Zoho Creator**, info output is visible only to **Super Admins, Admins, and Developers**.
- Output location varies by event:
  - **Form workflows** — accessible via the **View Log Details** link at the bottom of the form.
  - **Record deletion** — displayed in a pop-up.
  - **Custom functions** — displayed in a pop-up on execution.
- Combined output of **info** and [alert](../../ui-functions/alert.md) statements in a function can be up to **500 KB**; output beyond this is truncated.
- The **info** task is listed under the **Debug** category, except in **Schedules** and **Approvals**, where it appears under **Miscellaneous**.
