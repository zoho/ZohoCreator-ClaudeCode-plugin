# Custom Layouts (Templates)

> **Parent**: [Reports -- DS Reference](./index.md)  
> **Applies To**: All report types

---

## Overview

Custom layouts allow reports to use HTML-based templates for rendering record displays. Templates are referenced by link name and configured through `template_config` blocks. Reports can also reference print templates for PDF/print output.

---

## Template Reference

Reports can reference a template and/or a print template at the top level of the report definition:

```
<report_type> <report_link_name>
{
    ...
    template = <template_link_name>
    print template = <print_template_link_name>
    ...
}
```

### Template Properties

| Property | Type | Possible Values | Description | When Emitted |
|---|---|---|---|---|
| `template` | LinkName | `<template_link_name>` — link name of an HTML template defined in the application | HTML template for record display | When a custom template is assigned |
| `print template` | LinkName | `<print_template_link_name>` — link name of a print/PDF HTML template | HTML template for print/PDF output | When a print template is assigned |

---

## Template Config in Options

Template layout configuration is defined inside the `options` block:

```
options
(
    template_config
    (
        source = "<template_name>"
        selectedlayout = "<layout_name>"
    )
)
```

### Template Config Properties

| Property | Type | Possible Values | Description |
|---|---|---|---|
| `source` | String | Any valid template name string (e.g., `"employee_card"`, `"product_grid"`) | Name of the template source |
| `selectedlayout` | String | Any valid layout name string (e.g., `"card_layout"`, `"grid_layout"`, `"compact_view"`) | Active layout from the template |

---

## Custom Layouts Block

Custom layouts are defined in a `customlayouts` block within the report, allowing HTML-based record rendering:

```
customlayouts
(
	template
	(
		displayname="<displayname>"
		content="..."
	)

	template
	(
		displayname="<displayname>"
		content="..."
	)
)
```

### Custom Layout Properties

| Property | Type | Possible Values | Description |
|---|---|---|---|
| `displayname` | String | Any descriptive string (e.g., `"Invoice Card View"`, `"Compact Layout"`) | Display name of the custom layout |
| `content` | String | Pages panel content using `<panel>.....</panel>` | Layout content defined using the pages panel |

---

## Quick View / Detail View Template Reference

> 🚨 **MANDATORY**: `quickview` and `detailview` blocks must be generated **only inside device configurations** (`web > reports > report <link_name>`, `phone > reports > report <link_name>`, `tablet > reports > report <link_name>`). They must **NOT** be placed directly inside the report definition. The examples below show the DS structure as it would appear within a device configuration's report block. See [Device Configuration](../devices/index.md).

Quick view and detail view layouts can reference custom templates using `type = Custom` and `selectedlayout`:

```
quickview
(
    layout
    (
        type = Custom
        selectedlayout = "<displayname>"
        recordsperrow = 1          ← optional
    )
)
```

```
detailview
(
    layout
    (
        type = 1
        datablock1
        (
            layout type = -6
            title = "<displayname>"
            fields
            (...)
        )
    )
)
```

---

## Template Applicability

| Report Type | template | print template | template_config | customlayouts |
|---|---|---|---|---|
| List | ✅ | ✅ | ✅ | ✅ |
| Spreadsheet | ✅ | ❌ | ✅ | ✅ |
| Calendar | ✅ | ✅ | ✅ | ✅ |
| Timeline | ✅ | ✅ | ✅ | ✅ |
| Kanban | ✅ | ✅ | ✅ | ✅ |
| Map | ✅ | ✅ | ✅ | ✅ |

---

## Examples

### Report with Template Reference
```
list Employee_Cards
{
    displayName = "Employee Cards"
    template = Employee_Card_Template
    print template = Employee_Print_Template
    show all rows from Employees
    (
        Employee_Name
        Email
        Department
    )
}
```

### Report with Template Config in Options
```
list Product_Catalog
{
    displayName = "Product Catalog"
    show all rows from Products
    (
        Product_Name
        Price
        Category
    )
    options
    (
        template_config
        (
            source = "product_card"
            selectedlayout = "grid_layout"
        )
    )
}
```

### Report with Custom Layouts Block

> **MANDATORY — both directions apply**:
> - If a report has a `customlayouts` block → its type keyword MUST be `custom`, not `list` or any other type.
> - If a report uses `custom` as its type keyword → it MUST contain a `customlayouts` block.

```
custom Invoice_List
{
    displayName = "All Invoices"
    show all rows from Invoices
    (
        Invoice_Number
        Customer_Name
        Total_Amount
    )
    customlayouts
    (
        template
        (
            displayname = "Invoice Card View"
            content = "<panel>.....</panel>"
        )
    )
}
```

---

## Related Documents

| Document | Covers |
|---|---|
| [Reports -- DS Reference](./index.md) | Report types, attributes, critical rules |
| [Views & Formatting](./views-formatting.md) | Quick/detail view layout structure |
| [Field Columns](./field-columns.md) | Fields referenced in template merge fields |
