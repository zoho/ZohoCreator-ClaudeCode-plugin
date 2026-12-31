# Text Element

## Overview

Text elements display **static text, form data aggregates, or field references** inside panel columns. They support full font styling, number formatting, prefix/suffix decorators, and click actions.

**ZML Element:** `<text>` (inside `<pc>`)

See also: [Feature Catalog in index.md](./index.md#supported-page-features)

---

## ZML Syntax

```xml
<text type="Static"
      value="Hello World"
      fontSize="18"
      fontColor="#333333"
      fontWeight="bold"
      textAlign="center"
      prefix="$"
      suffix=" USD"
      numberFormat="###,###"
      clickAction="Link"
      clickTarget="https://example.com"
      clickWindow="new window" />
```

---

## Text Types

| Type         | Description                                                      | `value` Format                        |
|--------------|------------------------------------------------------------------|---------------------------------------|
| `Static`     | Fixed text string                                                | Plain text (e.g., `"Hello World"`)    |
| `Form Data`  | Aggregate from a form's records                                  | `<aggregate>:<fieldLinkName>` (e.g., `count:ID`, `sum:Amount`) |
| `Field`      | Reference to a specific field value                              | Field link name                       |

---

## Attributes

| Attribute       | Type     | Required | Description                                              |
|-----------------|----------|----------|----------------------------------------------------------|
| `type`          | String   | Yes      | Text type: `Static`, `Form Data`, `Field`                |
| `value`         | String   | Yes      | Text content or data reference (depends on type)         |
| `formLinkName`  | String   | Cond.    | Source form (required for `Form Data` type)               |
| `criteriaString`| String   | No       | Filter criteria for `Form Data` aggregates. String values must be enclosed in double quotes (`"`), number/boolean values are direct, and date values must be enclosed in single quotes (`'`) |
| `fontSize`      | String   | No       | Font size in pixels                                      |
| `fontColor`     | String   | No       | Font color (hex, e.g., `#333333`)                        |
| `fontWeight`    | String   | No       | Font weight: `normal`, `bold`                            |
| `fontStyle`     | String   | No       | Font style: `normal`, `italic`                           |
| `textAlign`     | String   | No       | Alignment: `left`, `center`, `right`                     |
| `prefix`        | String   | No       | Text/symbol displayed before the value                   |
| `suffix`        | String   | No       | Text/symbol displayed after the value                    |
| `numberFormat`  | String   | No       | Number formatting pattern (e.g., `###,###.00`)           |
| `clickAction`   | String   | No       | Action type: `OpenForm`, `OpenReport`, `Link`, `Page`, `ExecuteFunction` |
| `clickTarget`   | String   | No       | Target link name or URL for the click action             |
| `clickWindow`   | String   | No       | Window behavior: `popup`, `same window`, `new window`    |

---

## Aggregation Functions (Form Data Type)

| Function  | Example Value          | Description                    |
|-----------|------------------------|--------------------------------|
| `count`   | `count:ID`             | Count of records               |
| `sum`     | `sum:Amount`           | Sum of a numeric field         |
| `avg`     | `avg:Score`            | Average of a numeric field     |
| `min`     | `min:Price`            | Minimum value                  |
| `max`     | `max:Deal_Value`       | Maximum value                  |

---

## DS Output

### Example — Static Text

```
Content="...<pc width=\"50%\"><text type=\"Static\" value=\"Welcome to the Dashboard\" fontSize=\"24\" fontWeight=\"bold\" fontColor=\"#1a1a1a\" textAlign=\"center\" /><\/pc>..."
```

### Example — Form Data Aggregate

```
Content="...<pc width=\"50%\"><text type=\"Form Data\" value=\"sum:Amount\" formLinkName=\"Sales\" criteriaString=\"Status == &quot;Active&quot;\" prefix=\"$\" numberFormat=\"###,###.00\" fontSize=\"32\" fontWeight=\"bold\" /><\/pc>..."
```

### Example — Text with Click Action

```
Content="...<pc width=\"100%\"><text type=\"Static\" value=\"View All Reports\" fontSize=\"14\" fontColor=\"#0066cc\" clickAction=\"Page\" clickTarget=\"Reports_Page\" clickWindow=\"same window\" /><\/pc>..."
```

---

## DS Content Processing

| Processing Step | Result |
|-----------------|--------|
| String escaping | Quotes and special characters escaped for DS embedding |
| [Variable conversion](./pageVariables.md) | Variable references in values/criteria converted to portable link names |

---

## Related DS Structure Files

- [Panel](./panel.md) — Container (text lives inside `<pc>` columns)
- [Image / Icon](./image.md) — Sibling element inside columns
- [Button](./button.md) — Sibling element inside columns
- [Page Parameters](./pageParameters.md) — Dynamic text values via `<text value='${param}'>` syntax; see [Parameter Usage in ZML Elements](./pageParameters.md#parameter-usage-in-zml-elements)
- [DS Output Structure](./dsOutputStructure.md) — Complete DS syntax reference
- [index.md — Feature Catalog](./index.md#supported-page-features) — All supported features
