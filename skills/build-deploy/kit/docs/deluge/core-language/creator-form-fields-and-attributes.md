# Creator form fields and attributes
## Field data types

Each Creator field type is backed by a Deluge data type.

| Creator field type | Deluge data type |
|--------------------|------------------|
| `text`, `email`, `textarea`, `phonenumber`, `url`, `plaintext`, `richtext` | TEXT |
| `number`, `autonumber` | NUMBER |
| `decimal`, `percentage`, currency (`USD`, `INR`, `EUR`, …) | DECIMAL |
| `date`, `datetime` | DATE-TIME |
| `time` | TIME |
| `checkbox` | BOOLEAN |
| `list`, `checkboxes` | LIST |
| `picklist`, `radiobuttons` | TEXT (selected value) or record ID (when the picklist sources from a lookup) |
| `image`, `signature`, `audio`, `video`, `upload file` | FILE |
| `formula` | Depends on the formula expression |
| `qrcode`, `barcode` | TEXT (encoded data) — image accessed via the `.file` attribute (see below) |
| `name`, `address` | Composite — no single type; sub-fields return TEXT (see Composite field attributes) |
| `subform` | LIST of record IDs when used without a sub-field |
| `zohocrm`, `sdpod` (integration fields) | Record reference; sub-fields return their underlying CRM/SDP types |

## Composite field attributes

Composite fields wrap multiple sub-fields. Use dot notation on `input`, `old`, or `row` to read or write a specific sub-field; using the parent field without a sub-field returns a default representation.

| Field | Sub-field syntax and notes |
|-------|-----------------------------|
| **Name** | Sub-fields: `prefix`, `first_name`, `last_name`, `suffix`. Example: `input.Employee_Name.first_name`. Sub-field link names are lowercase / snake_case. |
| **Address** | Sub-fields: `address_line_1`, `address_line_2`, `district_city`, `state_province`, `postal_Code`, `country`, `latitude`, `longitude`. The `country` value must match one of the countries defined in the field's properties; otherwise it is set to null. Note `postal_Code` is case-sensitive (uppercase `C`). |
| **Users** | Sub-fields: `User_name`, `email`. If used without a sub-field, `User_name` applies by default. The value must correspond to an actual user. |
| **Added User**, **Modified User** | Sub-fields: `display_name`, `user_name`, `first_name`, `last_name`, `email`. Applies to `input` and `old` only — these system fields do not exist in sub-forms, so `row` is not supported. |
| **URL** | Accepts HTML anchor tag format. `title`, `linkname`, and `target` are optional. Example: `input.URL = <a href="https://www.zoho.com" title="Zoho webpage" target="_blank">zoho</a>` |
| **Image** | Use the `title` sub-field (case-sensitive) to access the title. Without a sub-field, the Image field returns its value in HTML format. |
| **Sub-form** | Used without a sub-field, returns IDs of sub-form records. Access individual row fields with `row.<sub-form_field_link_name>` inside client actions on that row. |
| **Lookup** | Used without a sub-field, returns the linked record ID. |

## QR and Barcode attributes

Fields of type `qrcode` or `barcode` expose two attributes — one for the encoded data and one for the rendered image — usable through `input.<field>` on workflow events.

| Attribute | Return type | Description |
|-----------|-------------|-------------|
| `input.barcode` or `input.QR_code` | TEXT | The data encoded in the barcode or QR code. |
| `input.barcode.file` or `input.QR_code.file` | FILE | The barcode or QR code image associated with the record. Returns null if no image is available. |

The `.file` attribute is available in the following events:

- **On Success** when a record is created, edited, created or edited, or deleted.
- **On a scheduled date**, during the **approval process**, during the **payment process**, **blueprint workflows**, and **report workflows**.

## Examples

### Reading and writing values by data type

```deluge
// TEXT — text, email, textarea, phonenumber, url, plaintext, richtext
input.Name = "Amy Walker";
empName    = input.Name;

// NUMBER — number, autonumber
input.Age = 30;

// DECIMAL — decimal, percentage, currency (USD, INR, …)
input.Salary = 45000.50;

// DATE-TIME — date literal in double quotes
input.Joining_Date = "01-Jan-2025";

// TIME — time literal in single quotes
input.Shift_Start = '08:30:00';

// BOOLEAN — checkbox
input.Active = true;

// LIST — checkboxes, list
input.Hobbies = {"Reading", "Music"};

// TEXT (or record ID for lookup-sourced picklists) — picklist, radiobuttons
input.Country = "India";

// FILE — image, signature, audio, video, upload file
profilePic = input.Photo;
```

### Composite field — Name

```deluge
// Read sub-fields
firstName = input.Employee_Name.first_name;
lastName  = input.Employee_Name.last_name;

// Write sub-fields
input.Employee_Name.prefix     = "Mr.";
input.Employee_Name.first_name = "Amy";
input.Employee_Name.last_name  = "Walker";
input.Employee_Name.suffix     = "Jr.";
```

### Composite field — Address

```deluge
// Read sub-fields
city    = input.Home_Address.district_city;
country = input.Home_Address.country;

// Write sub-fields (postal_Code is case-sensitive — uppercase C)
input.Home_Address.address_line_1 = "4141 Hacienda Drive";
input.Home_Address.district_city  = "Pleasanton";
input.Home_Address.state_province = "California";
input.Home_Address.postal_Code    = "94588";
input.Home_Address.country        = "United States";   // must match an allowed country
```

### Composite field — Users

```deluge
// Without a sub-field — defaults to User_name
userName = input.Assigned_To;

// Explicit sub-field
emailId = input.Assigned_To.email;

// Write — value must match an actual user
input.Assigned_To.User_name = "amy.walker";
```

### Composite field — Added User / Modified User (read-only, no row support)

```deluge
addedByName  = input.Added_User.display_name;
modifiedMail = input.Modified_User.email;

// Compare previous editor with current editor during On Validate (Edited)
if (old.Modified_User.email != input.Modified_User.email)
{
    info "Record reassigned.";
}
```

### Composite field — URL (HTML anchor format)

```deluge
input.Website = "<a href=\"https://www.zoho.com\" title=\"Zoho webpage\" target=\"_blank\">Zoho</a>";
```

### Composite field — Image (default vs `title` sub-field)

```deluge
imageHtml  = input.Photo;          // default — HTML <img …>
imageTitle = input.Photo.title;    // case-sensitive sub-field — alt/title text
```

### Composite field — Sub-form (default vs row access)

```deluge
// Without a sub-field — returns the LIST of sub-form record IDs
rowIds = input.Order_Items;

// Inside a Subform on Add Row action — use row for the current row
row.Quantity = 1;
row.Price    = row.Unit_Price * row.Quantity;
```

### Composite field — Lookup (default vs sub-field)

```deluge
deptId   = input.Department;                 // record ID of the linked record
deptName = input.Department.Department_Name; // a field on the linked record
```

### QR and Barcode — encoded data

```deluge
ticketId = input.QR_Code;     // TEXT
sku      = input.Barcode;     // TEXT
```

### QR and Barcode — image file

```deluge
qrImage = input.QR_Code.file;     // FILE — null if no image is available

sendmail
[
    from : zoho.adminuserid
    to : input.Attendee_Email
    subject : "Your ticket"
    message : "Scan the attached QR code at entry."
    attachments : file : qrImage
];
```

### `old` — previous value during On Validate (Edited)

```deluge
if (old.Status != input.Status)
{
    info "Status changed from " + old.Status + " to " + input.Status;
}
```

### `row` — set a sub-form field based on another field in the same row

```deluge
if (row.Age != null && row.Age > 60)
{
    row.Concession = "yes";
}
```
