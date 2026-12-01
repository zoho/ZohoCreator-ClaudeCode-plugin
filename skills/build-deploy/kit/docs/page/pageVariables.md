# Page Variables & Collection Variables

## Overview

Page variables are typed values declared in the page signature and populated by the [onload script](./pageOnloadScripts.md). Reference syntax depends on where the variable is used:

- **Regular ZML element** (panel, chart, gauge, search, form, report, button, etc.): `${variable_name}` directly in the attribute value, e.g. `<text value='${variable_name}'>`
- **Collection variable** — by index: `${collectionVar.get(0)}`; by key: `${collectionVar.get("Name")}`
- **ZML Snippet** (`<dspZml>`): `<text type='variable' value='${variable_name}'> </text>`
- **HTML Snippet** (`<dsp>`): `<%=input.variable_name%>`

---

## DS Syntax

Page variables are declared as typed parameters in the page signature:

```
page PageName(int varName, string anotherVar, ...)
{
    displayname = "Display Name"
    Content="..."
    script
    {
        varName = someExpression;
        anotherVar = "some value";
    }
}
```

If a page has no variables, the parentheses are omitted:

```
page PageName
{
    displayname = "Display Name"
    Content="..."
}
```

### Supported Types

| DS Keyword   | Description       |
|--------------|-------------------|
| `string`     | Text value        |
| `int`        | Whole number      |
| `float`      | Decimal number    |
| `bool`       | True/false        |
| `collection` | List or map       |

A `collection` variable holds either a **list** (`["john", "smith", "emma"]`, accessed by index) or a **map** (`{"name": "stevin", "gender": "male"}`, accessed by key) — both use the same `collection` DS keyword.

### Naming Rules

Max 50 characters, must start with a letter, only letters/numbers/underscores, case-sensitive. Maximum 50 variables per page. Avoid Deluge reserved words as variable names.

---

## DS Output Examples

### Example — Page with Variables

```
page Revenue_Dashboard(int totalSales, float threshold)
{
    displayname = "Revenue Dashboard"
    Content="..."
    script
    {
        totalSales = Sales.sum(Amount);
        threshold = 50000;
    }
}
```

### Example — Page without Variables

```
page Static_Page
{
    displayname = "Static Page"
    Content="..."
}
```

---

## Related

- [Page Parameters](./pageParameters.md) — Typed input parameters passed via URL
- [Page Onload Scripts](./pageOnloadScripts.md) — Scripts that populate variable values
