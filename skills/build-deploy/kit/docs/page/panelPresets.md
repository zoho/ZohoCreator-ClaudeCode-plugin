# Panel Presets

## Overview

Panel Presets are **reusable aggregate value definitions** defined at the same hierarchy level as pages in the application DS (i.e., not inside a page). Each preset computes an aggregate value (e.g., min, max, sum, count) from a form and can be referenced in any page across the application — or even from other applications.

**DS Syntax:** `Presets { }` block

See also: [Feature Catalog in index.md](./index.md#supported-page-features)

---

## DS Syntax

```
Presets
{
    <PresetLinkName>
    {
        displayname = "<Display Name>"
        value = <DelugeAggregateExpression>
    }
}
```

Multiple presets can be defined in the same block:

```
Presets
{
    MinProduct
    {
        displayname = "Min Product"
        value = Product.min(Price)
    }
    MaxProduct
    {
        displayname = "Max Product"
        value = Product.max(Price)
    }
}
```

---

## Preset Properties

| Property      | Type   | Required | Description                                                              |
|---------------|--------|----------|--------------------------------------------------------------------------|
| `displayname` | String | Yes      | Human-readable label for the preset                                      |
| `value`       | String | Yes      | Deluge aggregate expression — `<FormLinkName>.<aggregateFunction>(<FieldLinkName>)`. Optionally include criteria: `<FormLinkName>[<criteria>].<aggregateFunction>(<FieldLinkName>)` (e.g., `Product[Price > 100].min(Price)`). See [filters-sorting.md](../reports/filters-sorting.md) for criteria syntax. |

### Supported Aggregate Functions

| Function        | Syntax Example                          | Description                           |
|-----------------|-----------------------------------------|---------------------------------------|
| `min`           | `Product.min(Price)`                    | Minimum value of the field            |
| `max`           | `Product.max(Price)`                    | Maximum value of the field            |
| `sum`           | `Product.sum(Price)`                    | Sum of all values of the field        |
| `avg`           | `Product.avg(Price)`                    | Average value of the field            |
| `count`         | `Product.count(ID)`                     | Count of records. The field must be the system-generated `ID` field. |
| `distinctCount` | `Product.distinctCount(Price)`          | Count of distinct values of the field |
| `median`        | `Product.median(Price)`                 | Median value of the field             |

---

## DS Output

### Example — Presets

```
Presets
{
    Youngest
    {
        displayname = "Youngest Employee"
        value = Employee.min(Age)
    }
    Oldest
    {
        displayname = "Oldest Employee"
        value = Employee.max(Age)
    }
}
```

### Example — Preset Used in a Page (ZML)

A preset value is consumed by a `<text>` element with **`type='preset'`** and **`value='<AppLinkName>.<FormLinkName>.<PresetLinkName>'`**. Presets from other applications can also be referenced by using the respective app's link name:

```xml
<text margin='0px' padding='0px' color='#FF4C2F' size='36px' bold='true' type='preset' bgColor='transparent' bgColorType='noFill' cornerRadius='0px' displayType='actual' thousandsSeperator='LOCALE' decimalSeperator='DOT' numberScale='none' borderColor='#FF4C2F' borderWidth='0px' value='thisapp.Employee.Youngest'> </text>
```

### Example — Preset Used in a Page (DS)

```
pages
{
    page YoungestEmployee
    {
        displayname = "Youngest Employee"
        Content="<zml><layout><row><column width='100%'><panel elementName='Panel'><pr width='fill' height='fill'><pc padding='20px' bgColor='#FFFFFF' width='100%' hAlign='center' vAlign='middle'><pr width='auto' height='auto'><pc padding='5px'><pr><pc><text margin='0px' padding='0px' color='#FF4C2F' size='36px' bold='true' type='preset' bgColor='transparent' bgColorType='noFill' cornerRadius='0px' displayType='actual' thousandsSeperator='LOCALE' decimalSeperator='DOT' numberScale='none' borderColor='#FF4C2F' borderWidth='0px' value='thisapp.Employee.Youngest'><\/text><\/pc><\/pr><pr><pc><text color='#333333' size='16px' type='Text' value='Youngest Employee'><\/text><\/pc><\/pr><\/pc><\/pr><\/pc><\/pr><\/panel><\/column><\/row><\/layout><\/zml>"
    }
}
```

### Example — Preset with Criteria

```
Presets
{
    MinFilteredProduct
    {
        displayname = "Min Filtered Product"
        value = Product[Price > 100].min(Price)
    }
}
```

---

## Generation

The `Presets` block is defined at the same hierarchy level as pages in the application DS — it is not nested inside any page.

---

## Related DS Structure Files

- [DS Output Structure](./dsOutputStructure.md) — Where presets appear in the DS
- [index.md — Feature Catalog](./index.md#supported-page-features) — All supported features
