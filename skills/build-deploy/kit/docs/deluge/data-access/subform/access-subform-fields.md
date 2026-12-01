# Accessing subform fields in client actions using "row"

This task allows you to access and manipulate fields within subform rows in Zoho Creator using the **row** keyword during client actions. The **row** keyword acts as a handle to the fields in the current subform row on which the client action is being performed. At any given time, **row** points to only one subform row. It is similar to input, but its scope is limited to client actions on a subform row. Composite fields in a subform row are also accessed using **row**.

## Syntax

To fetch the value of a subform row's field:

```
<variable> = row.<subForm_field_link_name>;
```

To set the value of a subform row's field:

```
row.<subForm_field_link_name> = <value>;
```

| Parameter | Data type | Description |
|-----------|-----------|-------------|
| `<subForm_field_link_name>` | FIELD | Link name of the subform field to retrieve or set the value for. |
| `<variable>` | Form collection | Variable to hold the value retrieved from the subform field. |
| `<value>` | Any data type | Value to assign to the subform field. |

## Supported Events

| Event | Supported Triggers |
|-------|--------------------|
| Created | On Load, On User Input, Subform on Add Row, Subform on Delete Row |
| Created or Edited | On Load, On User Input, Subform on Add Row, Subform on Delete Row |
| Edited | On Load, On User Input, On Update, Subform on Add Row, Subform on Delete Row |

## Example

### Retrieving a field value from a subform row (fetch syntax)
```
if(row.mail != null)
{
    emailId = row.mail; // Retrieves the email from the subform row
}
```

### Setting a field value based on a condition (set syntax)
```
if(row.Age != null && row.Age > 60)
{
    row.concession = "yes"; // Marks the passenger eligible for concession
}
```

## Accessing composite fields in a subform using "row"

| Composite Field | Notes |
|-----------------|-------|
| **Name**, **Address** | Specify subfields explicitly. For the country subfield, the value must match one of the allowed countries defined in the field's properties; otherwise, it is ignored. |
| **Users** | Specify the **User_name** or **email** subfield. If used directly without a subfield, **User_name** applies by default. The value must correspond to an actual user. |
| **URL** | Accepts HTML anchor tag format. `title`, `link name`, and `target` are optional.<br>Example: `row.URL = <a href="https://www.zoho.com" title="Zoho webpage" target="_blank">zoho</a>` |
