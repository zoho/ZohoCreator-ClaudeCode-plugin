# Accessing form fields

Zoho Creator uses three keywords to access form fields during workflow actions:

- **input** — handle to the fields of the form on which the workflow action is performed.
- **old** — handle to the previous value of a field before an edit.
- **row** — handle to fields inside a single subform row.

## input

Use **input** to get or set the value of a form field in the current workflow action.

### Syntax

```
<variable> = input.<field_link_name>;
input.<field_link_name> = <value>;
```

| Parameter | Data type | Description |
|-----------|-----------|-------------|
| `<field_link_name>` | FIELD | Link name of the form field. |
| `<variable>` | Any data type | Variable to hold the field value. |
| `<value>` | Any data type | Value to assign to the field. |

### Supported events

| Event | Triggers |
|-------|----------|
| Created | On Load, On Validate, On Success, On User Input, Subform on Add Row, Subform on Delete Row |
| Created or Edited | On Load, On Validate, On Success, On User Input, Subform on Add Row, Subform on Delete Row |
| Edited | On Load, On Validate, On Success, On User Input, On Update, Subform on Add Row, Subform on Delete Row |
| Deleted | On Validate, On Success |

Also available in: **On a Scheduled Date**, **During Approval Process**, **During Payment Process**, and **Action item in report**.

### Example

```
if(input.Age != null && input.Age > 60)
{
   input.Concession = "yes";
}
```

## old

Use **old** to fetch the previous value of a field before the record was edited. Available only in the **On Validate** block when a record is being edited.

### Syntax

```
<variable> = old.<field_link_name>;
```

| Parameter | Data type | Description |
|-----------|-----------|-------------|
| `<field_link_name>` | FIELD | Link name of the form field. |
| `<variable>` | Any data type | Variable to hold the previous field value. |

### Supported events

| Event | Triggers |
|-------|----------|
| Edited | On Validate |

### Example

```
if(old.plan != input.plan)
{
    info "Plan has been changed";
}
```

## row

Use **row** to access fields in the current subform row during client actions on that row. At any time, **row** points to only one subform row.

### Syntax

```
<variable> = row.<subform_field_link_name>;
row.<subform_field_link_name> = <value>;
```

| Parameter | Data type | Description |
|-----------|-----------|-------------|
| `<subform_field_link_name>` | FIELD | Link name of the subform field. |
| `<variable>` | Any data type | Variable to hold the value. |
| `<value>` | Any data type | Value to assign to the subform field. |

### Supported events

| Event | Triggers |
|-------|----------|
| Created | On Load, On User Input, Subform on Add Row, Subform on Delete Row |
| Created or Edited | On Load, On User Input, Subform on Add Row, Subform on Delete Row |
| Edited | On Load, On User Input, On Update, Subform on Add Row, Subform on Delete Row |

### Example

```
if(row.Age != null && row.Age > 60)
{
    row.concession = "yes";
}
```

## Composite fields

The notes below apply when using **input**, **old**, or **row** with composite fields. Replace the keyword in the syntax (`input.<field>`, `old.<field>`, or `row.<field>`) as needed.

| Field | Notes |
|-------|-------|
| **Name**, **Address** | Specify subfields explicitly. For the country subfield, the value must match one of the countries defined in the field's properties; otherwise it is set to null. |
| **Users** | Specify **User_name** or **email**. If used without a subfield, **User_name** applies by default. The value must correspond to an actual user. |
| **Added User**, **Modified User** | Subfields: **display_name**, **user_name**, **first_name**, **last_name**, **email**. Applies to **input** and **old** only — these system fields don't exist in subforms. |
| **URL** | Accepts HTML anchor tag format. `title`, `linkname`, and `target` are optional.<br>Example: `input.URL = <a href="https://www.zoho.com" title="Zoho webpage" target="_blank">zoho</a>` |
| **Image** | Use the `title` subfield (case-sensitive) to access the title; without a subfield, the Image field returns the value in HTML format. |
| **Subform** | Used without a subfield, returns IDs of subform records. |
| **Lookup** | Used without a subfield, returns the linked record ID. |
