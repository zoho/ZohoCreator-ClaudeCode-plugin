# Special Fields -- Detail

> **Parent**: [fields.md](../fields.md)

## Barcode / QR Code

```
type = qrcode|barcode
displayname = "<name>"
value = "<expression>"               -- see "Value expression" below
display type = textarea              -- qrcode only. emit when content can exceed 255 chars
barcode type = EAN-8|EAN-13|UPC-A|UPC-E|Code-128   -- barcode only. Required.
<user input properties>
<camera properties>
```

### Value expression

`value` defines what data the QR / barcode encodes. It may combine **static text** with **dynamic field references** (similar to a source/formula component). Use `${<Field_Link_Name>}` to embed a field value.

- Example: `value = "${Decision_box}20Tons"` — concatenates the `Decision_box` field value with the literal text `20Tons`.
- Pure field reference: `value = "${Product_Code}"`.
- Pure static: `value = "https://example.com"`.

> ⚠️ **Field reference rule**: Every `${<Field_Link_Name>}` referenced inside `value` MUST exist in the same form, and the name MUST match the field's link name exactly.

### QR Code — character-limit rule

QR codes can hold long strings. If the encoded value may exceed **255 characters**, you MUST emit `display type = textarea`. Otherwise omit `display type`.

### Barcode types and `value` rules

| `barcode type` | `value` allowed |
|---|---|
| `Code-128` | Static text, field reference, or combination (e.g. `"${Field}20Tons"`) |
| `EAN-8` | Field reference only (`value = "${Field}"`) |
| `EAN-13` | Field reference only |
| `UPC-A` | Field reference only |
| `UPC-E` | Field reference only |

> ⚠️ **MANDATORY**: Only `Code-128` supports a static / mixed `value`. All other barcode types (`EAN-8`, `EAN-13`, `UPC-A`, `UPC-E`) MUST reference a single field — never static text and never a combination.

## AR Field

```
type = ar
displayname = "<name>"
ar sets = <ar_set_list>
annotation = false                   -- if no annotation
show onload = true                   -- to get input before the form is displayed
```

## Plain Text (Read-only Display)

```
type = plaintext
value = "<escaped_text>"
```
