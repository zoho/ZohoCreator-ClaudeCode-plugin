# Add records

This Deluge task inserts a new record into the specified Zoho Creator form and can assign values to supported field types during insertion. It is supported in all workflow events. Applicable only to Zoho Creator.

**Return type:** NUMBER (ID of the created record).

## Syntax

```deluge
<variable> = insert into <form_link_name>
[
    <field_link_name> = <expression>
    <field_link_name> = <expression>
    <field_link_name> = <expression>
];
```

| Parameter | Data type | Description |
|-----------|-----------|-------------|
| `<variable>` | NUMBER | Optional. Receives the ID of the inserted record. When omitted, the trailing semicolon is also optional. |
| `<form_link_name>` | STRING | Link name of the form where the record will be created. |
| `<field_link_name>` | FIELD | Link name of the field being assigned. Mandatory fields must be supplied; other supported fields are optional. |
| `<expression>` | Any data type | Value or expression assigned to the field. |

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
| Date | `DATE-TIME` | Allowed days restrictions do not block assignment; time portions are ignored. |
| Time | `TIME` | Accepts 24-hour or 12-hour values according to field format; date portions are ignored. |
| Drop Down / Radio | `TEXT` | New choices can be stored even if `Allow Other Choice` is disabled, but they are not added back to the form UI. |
| Multi Select / Checkbox | `LIST` | New choices can be stored, but they are not added back to the form UI. |
| Decision Box | `BOOLEAN` | Must be `true` or `false` with or without quotes. Any other value fails at runtime. |
| Rich Text | `TEXT` | Standard text handling. |
| URL | `TEXT` | Can be assigned as plain text or HTML-link format. Plain-text URL form is limited to supported workflow contexts. |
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

## Example 1: Various field types

```deluge
insert into Events
[
    Name.first_name = "Harry"
    Name.last_name = "John"
    Email = "harry.john@abc.com"
    Address.address_line_1 = "Zoho Corporation"
    Address.country = "USA"
    Phone = "+18778344428"
    Event_name = "Workshops"
    Number_of_attendees = 350
    Venue = {"USA", "Australia"}                              // multi-select
    Read_privacy_policy = true                                // decision box
    Event_start_date = '04-Jul-2018 08:00:00'                 // date-time
    Lookup_Dropdown = "1754388000001023025"                   // lookup (record ID)
    Zoho_CRM = "00190000010bRIMAA2"                           // integration field
];
```

## Example 2: Capture inserted record ID

```deluge
response = insert into Add_Product
[
    Product_Name = "Book"
    Selling_Price = 150
    Product_Code = 1120
    In_Stock = 20
];

info response;
```

## Note

- `On Validate` and `On Success` workflows of the target form are not executed by this task.
- Insert fails if a field configured with `No Duplicate Values` receives a duplicate.
- `Added User` is set automatically to the logged-in user.
- **Cannot be assigned:** Signature, Add Notes, Auto Number, Formula, and system-managed fields (`Added Time`, `Added Location`, `Added IP Address`, `Modified Time`, `Modified Location`, `Modified IP Address`).
- To populate a subform, use the **Insert Rows in Subform** task and assign the resulting collection variable to the subform field.
