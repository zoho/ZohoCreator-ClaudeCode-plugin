# Fields -- DS Reference

> Entry point for all field types. This is a compact summary -- read the linked detail pages only when you need deeper syntax.

## DS Pattern (all field types)


must have unique <Field_Label>
(
    type = <type>
    displayname = "<Display Name>"
    <type-specific properties>
    <common properties>
    <layout properties>
)

- `must have` -- mandatory field (platform rejects submit if empty)
- `unique` -- unique constraint (platform rejects duplicates)
- `must have unique` -- both
- Auto Number fields: NO prefix (just the label name)

---

## Critical Rules

1. **Mandatory first section**: First field of every form MUST be `type = section`, `row = 1`, `column = 0`. Second field MUST NOT be a section.
2. **Row = parent section's row**: Every field's `row` must match its parent section's `row`. Fields with `row = 2` belong to the section that has `row = 2`.
3. **Sections after first need `visibility = true`**: The first section omits it; all others MUST include `visibility = true`.
4. **Column range 0--3**: `0` = first section only; `1` = default for fields and subsequent sections; `2`/`3` = additional columns in multi-column layouts.
5. **NEVER `private = true` + `must have` or `unique`**: Private fields are admin-only -- non-admin users cannot fill them. Combining with mandatory or unique makes the form unusable.
6. **NEVER `unique` + `isencrypted = true`**: Encrypted fields cannot have a unique constraint. Do not combine the `unique` prefix with `isencrypted = true`.
7. **Date/DateTime/Time initial value MUST be double-quoted**: `initial value = "01-Jan-2025"` or `initial value = "${zoho.currentdate}"`. Unquoted is invalid.
8. **Numeric initial value MUST NOT be quoted**: For `number`, `decimal`, `percentage`, and currency (`USD`, `INR`, etc.) fields, `initial value` must be a raw numeric literal — e.g. `initial value = 100`, `initial value = 12.5`. NEVER quote it (`initial value = "100"` is invalid). For `percentage`, do NOT include the `%` symbol — use `initial value = 50`, not `initial value = 50%`.
9. **NEVER `type = percent`**: Use `type = decimal` instead.
10. **Lookup displayformat NEVER `[ID]`**: Must be a single human-readable field. For composite fields use dot notation: `[Name.first_name]`, `[Address.district_city]`.

**MUST ReadDoc before using sections**: [fields/section_rules](fields/section_rules.md)

---

## Type Reference

### Simple types (no detail page needed)

| Type keyword | DS syntax | Notes |
|---|---|---|
| `text` | `type = text` | Single-line. `maxchar = <N>` (default 255) |
| `email` | `type = email` | Validates email format. `initial value = "${zoho.loginuserid}"` or `"${zoho.adminuserid}"` |
| `textarea` | `type = textarea` | Multi-line. `height = <N>px` |
| `number` | `type = number` | Integer. `maxchar = <N>` (default 10) |
| `decimal` | `type = decimal` | Also use for percentages. `decimalplace = <N>` (default 2) |
| `percentage` | `type = percentage` | `initial value = 50%` (includes % suffix) |
| `phonenumber` | `type = phonenumber` | `allowedcountries={us,in,gb}`, `defaultcountry="us"` (ISO alpha-2 lowercase) |
| `url` | `type = url` | `target = same window`, `enable = linkname, title` |
| `users` | `type = users` | Picks a user of the app. Can also be named by `record owner = <fieldName>` (see [forms.md](forms.md)) |
| `checkbox` | `type = checkbox` | Boolean. `initial value = true\|false` |
| `date` | `type = date` | `initial value = "01-Jan-2025"` or `"${zoho.currentdate}"` |
| `datetime` | `type = datetime` | `mins_displayinterval = <N>`, `allowedhours = 00:00-02:00` (HH:mm-HH:mm format) |
| `time` | `type = time` | `initial value = "10:00:00"` or `"${zoho.currenttime}"` |
| `plaintext` | `type = plaintext` | Read-only display. `value = "<text>"` |
| `qrcode` | `type = qrcode` | `value = "<expression>"` |
| `barcode` | `type = barcode` | `value = "<expression>"`, `barcode type = "<type>"` |

### Types with detail pages

> **IMPORTANT**: The summary below is NOT enough to write these field types correctly. You MUST ReadDoc the linked detail page before writing any file that uses these types. Skipping the detail page leads to incorrect syntax.

| Type keyword | DS syntax | MUST READ before using |
|---|---|---|
| `picklist` | `type = picklist` | Static: `values = {"A","B","C"}`. Lookup: `values = Form.ID, displayformat = [Field]`. **ReadDoc** [fields/lookup](fields/lookup.md), [fields/choice](fields/choice.md) |
| `radiobuttons` | `type = radiobuttons` | Single-select radio. **ReadDoc** [fields/choice](fields/choice.md) |
| `list` | `type = list` | Multi-select. **ReadDoc** [fields/choice](fields/choice.md) |
| `checkboxes` | `type = checkboxes` | Multi-select checkboxes. **ReadDoc** [fields/choice](fields/choice.md) |
| `richtext` | `type = richtext` | `toolbar = enable`, toolbar config. **ReadDoc** [fields/richtext](fields/richtext.md) |
| `<ISO_code>` | `type = USD\|INR\|EUR\|...` | Currency. MUST be ISO code, NOT `type = currency`. **ReadDoc** [fields/currency_codes](fields/currency_codes.md) |
| `formula` | `type = formula` | `value = <expression>`, `visibility = true\|false`. **ReadDoc** [fields/formula_autonumber](fields/formula_autonumber.md) |
| `autonumber` | `type = autonumber` | `start index = <N>`. No must have/unique prefix. **ReadDoc** [fields/formula_autonumber](fields/formula_autonumber.md) |
| `name` | `type = name` | Composite: prefix, first_name, last_name, suffix. ALL sub-fields required. **ReadDoc** [fields/name](fields/name.md) |
| `address` | `type = address` | Composite: address_line_1, address_line_2, district_city, state_province, postal_Code, country, latitude, longitude. ALL sub-fields required. **ReadDoc** [fields/address](fields/address.md) |
| `grid` | `type = grid` | Sub-form. `values = Form.ID`. **ReadDoc** [fields/subform](fields/subform.md) |
| `image` | `type = image` | Image / Multi-image. `source`, `file count`, `aspect ratio`, camera attrs. **ReadDoc** [fields/image](fields/image.md) |
| `signature` / `audio` / `video` / `upload file` | various | Signature, audio/video (duration in seconds), file upload (`browse`, `file count`). **ReadDoc** [fields/media](fields/media.md) |
| `section` | `type = section` | Layout divider. **ReadDoc** [fields/section_rules](fields/section_rules.md) |

### Integration types

| Type keyword | Notes | MUST READ before using |
|---|---|---|
| `zohocrm` | `module = <crm_module>`, `service = zohocrm` | **ReadDoc** [integration_components](integration_components.md) |
| `sdpod` | `module = <module>`, `service = sdpondemand` | **ReadDoc** [integration_components](integration_components.md) |

---

## Common Properties (all fields)

```
displayname = "..."                -- if link name != display name (ALWAYS required on a sub-form / type = grid field)
description [ type = tooltip  message = "..." ]
private = true                     -- admin-only (NEVER with must have/unique)
personal data = true               -- PII (GDPR)
isephi = true                      -- EPHI (HIPAA)
isencrypted = true                 -- encrypted storage; report columns for this field MUST include `encryption format` (see [field-columns](../reports/field-columns.md#encryption-format-values))
datasource field = <linkName>      -- stateful forms with third-party datasource only; NOT supported in stateless forms. When present, omit `type` — it is inferred from the datasource definition. Value must be unquoted (no double quotes)
```

---

## Layout Properties (all fields)

```
row = <int>                        -- MANDATORY. MUST match parent section's row
column = <int>                     -- optional. 0 = first section only; 1 = default; 2/3 = additional columns
width = <size>                     -- optional. small | medium | large | <N>px (preferred: medium)
```

- `row` is MANDATORY on every field.
- `column` and `width` are optional. Add only for multi-column layouts.
- `width` MUST be the same across all fields within a single form (pick one value and use it consistently).
- Sub-form child fields do NOT get row/column.

---

## Numeric Format Values

Used by number, decimal, and currency fields via `format = <value>`:

| Value | Display | Example |
|---|---|---|
| `commadotwestern` | `1,234,567.89` | Western (default) |
| `commadotindian` | `12,34,567.89` | Indian lakh/crore |
| `spacecomma` | `1 234 567,89` | Space + comma |
| `dotcomma` | `1.234.567,89` | Dot + comma |
| `quotedot` | `1'234'567.89` | Apostrophe + dot |

Omit `format` property when using the default system format.

---

## User Input / Camera Properties (scan-capable fields)

```
manual input = true                -- disable keyboard (scan-only)
qrcode = true                     -- QR scanning
barcode = true                     -- barcode scanning
show onload = true                 -- auto-open camera
timer allowed = true               -- capture timer
camera = primary|secondary         -- default camera
show gallery = true                -- allow photo gallery
submit onscan = true               -- auto-submit after scan
```
