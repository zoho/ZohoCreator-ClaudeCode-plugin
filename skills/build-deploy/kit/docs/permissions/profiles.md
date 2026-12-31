# Profiles -- Detail

> **Parent**: [index.md](index.md)

## Default Profiles

If NO custom profiles are defined, the system creates these 5 defaults automatically:
Read, Write, Developer, Administrator, Customer.

You do NOT need to write these. Only write custom profiles when the app needs specific access control beyond the defaults.

## Profile Structure
Permission profile files contain just the profile block: `"<profile_name>" { ... }`. Do NOT wrap in `share_settings { }`.

```
"<profile_name>"
{
    name        = "<profile_name>"
    type        = <profile_type>
    permissions = { Chat:<bool>, Predefined:<bool>, ApiAccess:<bool>,
                    PIIAccess:<bool>, ePHIAccess:<bool> }
    description = "<description>"

    ModulePermissions                          -- only for custom profiles (Predefined:false)
    {
        <form_link_name>
        {
            enabled          = <comma-separated permission types>
            allFieldsVisible = <bool>
            ReportPermissions { ... }
            FieldPermissions  { ... }
        }

        <page_link_name>
        {
            enabled = tab
        }
    }
}
```

## Profile Types

| Type | Scope |
|---|---|
| `Users_Permissions` | Internal app users |
| `Developer` | Developer access |
| `Customer_Portal` | Default portal profile |

## Permission Flags

| Flag | Description |
|---|---|
| `Chat` | In-app chat access |
| `Predefined` | `true` = system-managed (no ModulePermissions); `false` = custom |
| `ApiAccess` | API-level access |
| `PIIAccess` | View PII fields (`personal data = true`) |
| `ePHIAccess` | View ePHI fields (`isephi = true`) |

## Module Permissions

Only generated when `Predefined:false`. Each form the profile can access gets a block.

### enabled Values

Comma-separated list of granted permissions. Only include what is granted -- absent = denied.

| Value | Description |
|---|---|
| `Create` | Add new records |
| `Viewall` | View all records (not just own) |
| `Modifyall` | Modify all records (not just own) |
| `Import` | Import records |
| `Export` | Export records |
| `Tab` | Module visible in navigation |
| `View` | View individual records |
| `Edit` | Edit records |
| `Delete` | Delete records |
| `Search` | Search records |
| `read_comm` | Read comments (if comments enabled) |
| `write_comm` | Write comments (if comments enabled) |
| `create_new_report` | Create reports (if shared analytics enabled) |

### allFieldsVisible

- `true` -- all fields visible, no FieldPermissions needed
- `false` -- use FieldPermissions to control per-field access

## Report Permissions

```
ReportPermissions
{
    <report_link_name>={"View","Edit","Delete"}
}
```

Each report maps to a set of granted permissions. Values are quoted: `"View"`, `"Edit"`, `"Delete"`.

## Field Permissions

```
FieldPermissions
{
    <field_link_name>{visibility:<bool>,readonly:<bool>}
}
```

No separator between field name and `{`.

- `{visibility:false}` -- field hidden. `readonly` can be omitted.
- `{visibility:true,readonly:true}` -- visible but read-only.
- `{visibility:true,readonly:false}` -- visible and editable.

Use `allFieldsVisible = true` when all fields are accessible; use `FieldPermissions` only for fields that need restrictions.

## Page Permissions

Pages appear after form blocks in ModulePermissions:

```
<page_link_name>
{
    enabled = tab
}
```

## Portal Profiles

Structurally identical to user profiles but use `type = Customer_Portal`:

```
"Vendor_Portal"
{
    name        = "Vendor_Portal"
    type        = Customer_Portal
    permissions = { Chat:false, Predefined:false, ApiAccess:false, PIIAccess:false, ePHIAccess:false }
    description = "External vendor access"
    ModulePermissions
    {
        Purchase_Orders
        {
            enabled          = View,Search,Tab
            allFieldsVisible = false
            FieldPermissions
            {
                Internal_Margin{visibility:false}
                PO_Number{visibility:true,readonly:true}
            }
        }
    }
}
```
