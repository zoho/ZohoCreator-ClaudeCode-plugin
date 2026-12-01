# Filters & Sorting

> **Parent**: [Reports -- DS Reference](./index.md)  
> **Applies To**: Filters — All report types; Group By — List, Calendar (not Spreadsheet); Sort By — All except Map and Calendar

---

## Overview

**Filters** allow users to narrow down displayed records using field-based quick filters or criteria-based custom filters. **Group By** groups records by one or more fields with optional record count. **Sort By** defines the default sort order, including support for custom value ordering.

> **⚠️ Mandatory**: All fields referenced in `filters` (quick filters), `custom filters` (criteria expressions), `group by`, and `sort by` blocks **must** exist in the field definition (`show all rows from` block) of the report. Any field used for filtering, grouping, or sorting that is not included as a field column in the report's field definition will result in an invalid DS.

> Prefer the report properties (`filters`, `group by`, `sort by`, the `[criteria]` on `show all rows from`) over helper fields or workflows that only imitate filtering or sorting. If a property cannot do what the user asked, say what it can do.

> **⚠️ Mandatory**: The **ID** field is **not allowed** in `sort by` or `filters` blocks. Using the ID field for sorting or filtering will result in an invalid DS.

---

## 1. Filters

### DS Structure

```
filters
(
    <field_link_name_1>                              ← quick filter
    <field_link_name_2>
    "<custom_filter_name>" : <criteria_expression>   ← custom filter
)
```

### Filter Types

| Type | Syntax | Description |
|---|---|---|
| **Quick Filter** | `<field_link_name>` | User selects values from the field's data |
| **Custom Filter** | `"<name>" : <criteria>` | Predefined filter with a boolean criteria expression |

> **⚠️ Mandatory**: Lookup or subform related fields are **not supported** in filters. The dot-notation syntax `<field>.<field>` (e.g., `Department.Department_Name`) is not supported and will result in an invalid DS.

### Criteria Syntax

Criteria expressions support:

- **Comparison Operators**: `==`, `!=`, `>`, `<`, `>=`, `<=`
- **String Operators**: `is`, `is not`, `.contains()`, `.startsWith()`, `.endsWith()`
- **Date Operators**: `is today`, `is yesterday`, `is tomorrow`, `in this week`, `in last week`, `in next week`, `in this month`, `in last month`, `in next month`, `in this year`, `in last year`, `in next year`, `in last <n> days`, `in next <n> days`, `in last <n> months`, `in next <n> months`, `in last <n> years`, `in next <n> years`
- **Null Checks**: `is null`, `is not null`
- **Logical Joins**: `&&` (AND), `||` (OR)
- **Grouping**: Parentheses `()` for precedence

### Criteria Operator Reference

| Category | Operator | Example |
|---|---|---|
| Equality | `==` | `Status == "Active"` |
| Inequality | `!=` | `Department != "Archived"` |
| Greater than | `>` | `Salary > 50000` |
| Less than | `<` | `Age < 30` |
| Greater or equal | `>=` | `Experience >= 5` |
| Less or equal | `<=` | `Rating <= 3` |
| Contains | `.contains()` | `Name.contains("John")` |
| Is today | `is today` | `Due_Date is today` |
| Is null | `is null` | `Email is null` |
| Is not null | `is not null` | `Phone is not null` |
| Date range | `in last <n> days` | `Join_Date in last 30 days` |
| Date range | `in next <n> months` | `Expiry_Date in next 3 months` |
| Logical AND | `&&` | `Status == "Active" && Role == "Admin"` |
| Logical OR | `\|\|` | `Priority == "High" \|\| Priority == "Critical"` |

### Filter Examples

#### Basic Filters
```
filters
(
    Department
    Status
    Join_Date
)
```

#### Custom Filters
```
filters
(
    "Active Employees" : (Status == "Active")
    "Recent Hires" : (Join_Date in last 30 days)
    "Senior Staff" : (Years_of_Experience > 10 && Status == "Active")
)
```

#### Mixed Filters
```
filters
(
    Department
    Status
    Join_Date
    "Active Employees" : (Status == "Active")
    "Recent Hires" : (Join_Date in last 30 days)
    "Senior Staff" : (Years_of_Experience > 10 && Status == "Active")
)
```

---

## 2. Group By

### DS Structure

```
group by
(
    properties
    (
        display record count = true              ← if enabled
    )
    <field_link_name> ascending|descending
    <field_link_name> ascending|descending
)
```

### Properties

| Property | Possible Values | Description |
|---|---|---|
| `display record count` | `true` | Show count of records per group. Omit the property to disable |
| Sort direction | `ascending`, `descending` | `ascending` = A→Z, 0→9, oldest→newest; `descending` = Z→A, 9→0, newest→oldest |

### Group By Example

```
group by
(
    properties
    (
        display record count = true
    )
    Department ascending
    Join_Date descending
)
```

---

## 3. Sort By

### DS Structure

```
sort by
(
    <field_link_name> ascending|descending
    <field_link_name> ascending|descending
)
```

### Sort Direction Values

| Value | Description |
|---|---|
| `ascending` | Sort A→Z, 0→9, oldest→newest |
| `descending` | Sort Z→A, 9→0, newest→oldest |

### Sort By Example

```
sort by
(
    Priority descending
    Due_Date ascending
)
```

### Custom Sort Order

For fields with custom value ordering, only the `custom` keyword is supported:

```
sort by
(
    <field_link_name> custom
)
```

> **⚠️ Mandatory**: The `custom` keyword must be used **alone** without any value list. Holding values (e.g., `custom ["High", "Medium", "Low"]`) are **not supported** and will result in an invalid DS.

> **⚠️ Warning**: The custom sort order will be configured during accessing the application. The DS only declares that a field uses custom ordering via the `custom` keyword; the actual value sequence is set at the application level, not within the DS.

#### Custom Sort Example

```
sort by
(
    Priority custom
    Created_Date descending
)
```

---

### Sorting by Composite Fields (Address, Name)

A composite field (Address, Name) is sorted **as one field**: name it once in `sort by`. Creator orders the records by its subfields in a fixed cascade, so no helper field is needed.

```
sort by
(
    Address ascending
)
```

| Field | Cascade used when sorting | Result |
|---|---|---|
| Address | city / district, then state / province, then postal code, then country | "Sort by city, then state" is `Address ascending` |
| Name | prefix, then first name, then last name, then suffix (the column's display option influences the order) | "Sort by name" is `Name_Field ascending` |

Do NOT sort by a subfield (`Address.district_city`, `Address.state_province`). A subfield resolves to its parent field, so naming two subfields fails with `Field 'Address' is already specified in sort columns`, and the dotted form is not valid in `sort by`. Do not add helper text or formula fields, or a workflow that copies address parts just for sorting. If the user wants a different primary subfield than the cascade provides, say so.

### Sort By Possible Syntax Forms

| Form | Syntax | Description |
|---|---|---|
| Ascending sort | `<field_link_name> ascending` | Sort field in ascending order |
| Descending sort | `<field_link_name> descending` | Sort field in descending order |
| Custom order | `<field_link_name> custom` | Sort field by a custom value sequence (values are not supported inline) |

---

## Applicability by Report Type

| Report Type | Filters | Group By | Sort By |
|---|---|---|---|
| List | ✅ Yes | ✅ Yes | ✅ Yes |
| Spreadsheet | ✅ Yes | ❌ No | ✅ Yes |
| Calendar | ✅ Yes | ✅ Yes | ❌ No |
| Timeline | ✅ Yes | ❌ No | ✅ Yes |
| Kanban | ✅ Yes | ❌ No | ✅ Yes |
| Map | ✅ Yes | ❌ No | ❌ No |

---

## Related Documents

| Document | Covers |
|---|---|
| [Reports -- DS Reference](./index.md) | Report types, attributes, critical rules |
| [Field Columns](./field-columns.md) | Fields available for filtering, grouping, sorting |
| [Custom Actions](./custom-actions.md) | Custom actions |

