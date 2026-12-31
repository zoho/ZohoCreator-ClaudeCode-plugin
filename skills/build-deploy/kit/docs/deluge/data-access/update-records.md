# Update record

The **Update record** Deluge task updates (replaces) the value of a specified field with the given value. Records must be fetched before they can be updated. Applicable only to Zoho Creator.

**Unsupported fields:** Signature, Subform, and Add Notes. Auto Number, Formula, and system fields (`Added Time`, `Added Location`, `Added IP Address`, `Modified Time`, `Modified Location`, `Modified IP Address`, `ID`) should not be specified — Zoho Creator sets them automatically. Mandatory fields cannot be updated with null values.

## Syntax

Update a field value in the first record of a collection variable:

```deluge
<collection_variable>.<field_link_name> = <expression>;
```

Update a field value in every record of a collection:

```deluge
for each <loop_variable> in <collection_variable>
{
    <loop_variable>.<field_link_name> = <expression>;
}
```

| Parameter | Data type | Description |
|-----------|-----------|-------------|
| `<collection_variable>` | STRING | Collection variable holding the fetched records. |
| `<field_link_name>` | FIELD | Link name of the field to update. Unsupported fields: Signature, Subform, and Add Notes. Auto Number, Formula, and system fields (`Added Time`, `Added Location`, `Added IP Address`, `Modified Time`, `Modified Location`, `Modified IP Address`, `ID`) should not be specified — Zoho Creator sets them automatically. Mandatory fields cannot be updated with null values. |
| `<expression>` | Varies | Value or expression to assign to the field. Must conform to the field's data type and properties. |
| `<loop_variable>` | STRING | Variable that holds an individual record during iteration. Unique loop variables are advised and need not be declared initially. |

## Applicable field values

| Field type | Value type | Notes |
| --- | --- | --- |
| Name | `TEXT` | Copy another Name field directly, or assign subfields such as `<field>.prefix`, `<field>.first_name`, `<field>.last_name`, and `<field>.suffix`. Subsequent Name fields append numeric suffixes to subfield link names. |
| Email | `TEXT` | Must be a valid email address and must respect the field's max character length. |
| Address | `TEXT` | Copy another Address field directly, or assign subfields such as `<field>.address_line_1`, `.address_line_2`, `.district_city`, `.state_province`, `.postal_code`, `.country`, `.longitude`, and `.latitude`. Subsequent Address fields append numeric suffixes to subfield link names. |
| Phone | `TEXT` | Can include or omit country code. Characters such as `(`, `)`, and `-` are supported. |
| Single Line | `TEXT` | Must not exceed the field's maximum character count. |
| Multi Line | `TEXT` | Plain text up to 64 KB. |
| Number | `NUMBER` | Extra digits beyond the field's max length are trimmed from the right. |
| Date | `DATE-TIME` | Allowed-day restrictions do not block assignment; time portions are ignored. |
| Drop Down / Radio | `TEXT` | New choices can be stored even if `Allow Other Choice` is disabled, but they are not added back to the form UI and cannot be retrieved if modified. |
| Multi Select / Checkbox | `LIST` | New choices can be stored, but they are not added back to the form UI and cannot be retrieved if modified. |
| Decision Box | `BOOLEAN` | Must be `true` or `false` with or without quotes. Any other value fails at runtime. |
| Rich Text | `TEXT` | No limit on the number or type of characters. |
| URL | `TEXT` | Can be assigned as plain text or HTML-link format. Plain-text URL form is limited to `On success`, `On create`, `On edit`, and `On create or edit` workflow events. |
| Image | `TEXT` | Must use the HTML image-link format; image URL must be public. |
| Percent / Currency / Decimal | `DECIMAL` | Extra digits or decimal places beyond field settings are trimmed from the right. |
| Date-Time | `DATE-TIME` | Allowed-day and allowed-hour restrictions do not block assignment; missing time defaults to `00:00:00`. |
| Lookup (Dropdown / Radio) | `NUMBER` | Supply the record ID from the lookup form. |
| Lookup (Multi Select / Checkbox) | `LIST` | Supply record IDs from the lookup form. |
| File Upload | `FILE UPLOAD` | Can use a file fetched from another File Upload field or valid files downloaded via `invokeurl`, `invokeapi`, FTP/SFTP, or integration tasks. |
| Audio | `AUDIO` | Can use a value fetched from another Audio field or valid audio files downloaded via supported tasks. |
| Video | `VIDEO` | Can use a value fetched from another Video field or valid video files downloaded via supported tasks. |
| Users | `TEXT` | Supply the username of a user or developer in the app. Invalid usernames fail at runtime. |
| Integration fields | `TEXT` | Supply the record ID from the connected service module, such as Zoho CRM, Zoho Recruit, Salesforce, Zoho Books, or QuickBooks. Invalid IDs fail at runtime. |

## Supported events

| Event | Triggers |
|-------|----------|
| Created | On Load, On Validate, On Success, On User Input, Subform on add row, Subform on delete row |
| Created or Edited | On Load, On Validate, On Success, On User Input, Subform on add row, Subform on delete row |
| Edited | On Load, On Validate, On Success, On User Input, Subform on add row, Subform on delete row |
| Deleted | On Validate, On Success |

Also available in: **On a Scheduled Date**, **During Approval Process**, **During Payment Process**, **Custom Function**, and **Action item in report**.

## Example
```deluge
EmployeeDetails = Employees[Employee_ID == 9021];
EmployeeDetails.Name.first_name = "Harry";
```

## Note

- When using the single-record syntax, if the collection variable holds multiple records, only the first record's field value is updated.
- To update multiple fields in a single statement, use the [Update multiple fields](update-multiple-fields.md) task instead.
