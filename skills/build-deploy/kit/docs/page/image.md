# Image / Icon

## Overview

Image elements display **icons, web URL images, or gallery images** inside panel columns. They support sizing, coloring, and rounded corners as decorative elements.

**ZML Element:** `<image>` (inside `<pc>`)

See also: [Feature Catalog in index.md](./index.md#supported-page-features)

---

## ZML Syntax

```xml
<image type="icon"
       value="business-chart"
       iconType="outline"
       size="48"
       width="medium"
       height="medium"
       color="#0066cc"
       bgColor="#f0f4ff"
       borderColor="#0066cc"
       borderWidth="1"
       cornerRadius="8" />
```

---

## Image Types

| Type       | Description                                | `value` Format                         |
|------------|--------------------------------------------|----------------------------------------|
| `icon`     | Built-in icon from the [Icons Library](../icons/index.md) | Icon identifier from the icons documentation (e.g., `business-gold`, `media-1-ticket-76`) |
| `weburl`   | Image from a web URL                       | Full URL (e.g., `https://example.com/img.png`) |
| `gallery`  | Image uploaded to the application          | File name of the uploaded image        |
| `none`     | No image displayed                         | N/A                                    |

---

## Attributes

| Attribute      | Type     | Required | Description                                              |
|----------------|----------|----------|----------------------------------------------------------|
| `type`         | String   | Yes         | Image type: `icon`, `weburl`, `gallery`, `none`           |
| `value`        | String   | Conditional | Required when `type` is not `none`. For `icon`: icon identifier from the [Icons Documentation](../icons/index.md); for `weburl`: a URL; for `gallery`: the uploaded file name |
| `iconType`     | String   | No          | Icon style: `solid`, `outline` (only applicable when `type="icon"`) |
| `color`        | String   | No          | Icon color in hex (only applicable when `type="icon"`)   |
| `size`         | String   | No          | Icon size in pixels (e.g., `48`, `64`)                   |
| `width`        | String   | No          | Icon border width — predefined: `small` (40px), `medium` (52px), `large` (80px), or `custom` (explicit px value) |
| `height`       | String   | No          | Icon border height — predefined: `small` (40px), `medium` (52px), `large` (80px), or `custom` (explicit px value) |
| `bgColor`      | String   | No          | Background color of the icon container                   |
| `borderColor`  | String   | No          | Border color of the icon container (hex)                 |
| `borderWidth`  | String   | No          | Border width of the icon container in pixels             |
| `cornerRadius` | String   | No          | Corner radius of the icon container (e.g., `8`, `50%` for circle) |
| `marginTop`    | String   | No          | Top margin (e.g., `4px`)                                 |
| `marginRight`  | String   | No          | Right margin (e.g., `2px`)                               |
| `marginBottom` | String   | No          | Bottom margin (e.g., `3px`)                              |
| `marginLeft`   | String   | No          | Left margin (e.g., `4px`)                                |

> **Icon Values:** When `type="icon"`, the `value` must be a valid icon identifier from the [Icons Documentation](../icons/index.md).

---

## DS Output

### Example — Icon in DS Content

```
Content="...<pc width=\"30%\"><image type=\"icon\" value=\"users-single-02\" iconType=\"outline\" size=\"48\" color=\"#0066cc\" /><\/pc>..."
```

### Example — Web Image

```
Content="...<pc width=\"100%\"><image type=\"weburl\" value=\"https://example.com/logo.png\" width=\"large\" height=\"large\" cornerRadius=\"8\" /><\/pc>..."
```

### Example — Icon and Text Together in a Column

```
Content="...<pc width=\"50%\"><image type=\"icon\" value=\"business-chart-growth\" iconType=\"outline\" size=\"40\" color=\"#28a745\" /><text type=\"Form Data\" value=\"sum:Revenue\" formLinkName=\"Sales\" prefix=\"$\" fontSize=\"24\" fontWeight=\"bold\" /><text type=\"Static\" value=\"Total Revenue\" fontSize=\"12\" fontColor=\"#999\" /><\/pc>..."
```

---

## DS Content Processing

| Processing Step | Result |
|-----------------|--------|
| String escaping | Quotes and special characters escaped for DS embedding |
| [Variable conversion](./pageVariables.md) | Not typically affected (static values) |

---

## Related DS Structure Files

- [Panel](./panel.md) — Container (images live inside `<pc>` columns)
- [Text Element](./text.md) — Sibling element inside columns
- [Button](./button.md) — Sibling element inside columns
- [Page Parameters](./pageParameters.md) — Dynamic image URLs via `<image type='weburl' value='${param}'>` syntax; see [Parameter Usage in ZML Elements](./pageParameters.md#parameter-usage-in-zml-elements)
- [DS Output Structure](./dsOutputStructure.md) — Complete DS syntax reference
- [index.md — Feature Catalog](./index.md#supported-page-features) — All supported features
