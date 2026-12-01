# Page Parameters

## Overview

New-style pages in Zoho Creator can accept **typed input parameters**, declared in parentheses after the page name in DS output. Parameters allow pages to be invoked with dynamic values — enabling data filtering, conditional rendering, and inter-component communication.

> **Note:** Page parameters have been upgraded to **page variables** in the Zoho Creator UI. Existing parameters are automatically available in the "Page Variables and Script" tab. The DS syntax remains unchanged.

---

## Parameter Naming Rules

- **Case-sensitive** — `Region` and `region` are different parameters
- Must **start with a letter**
- Only letters, numbers, and underscores (`_`) allowed
- Maximum **100 characters**
- Restricted/reserved words will trigger a warning

---

## URL Format

Parameters are passed as query strings appended to the page URL after a `?`:

```
#<PageLinkName>?param1=<value>&param2=<value>
```

Multiple parameters are separated by `&`. Data is **retained on browser refresh and reload**.

### Example URLs

```
#Page:Sales_Overview?Region=North&Year=2024
#Page:Employee_Profile?EmployeeId=12345
#Page:Track_Order?OrderID=98765
```

---

## DS Syntax

```
page <PageLinkName>(<type> <ParamName1>, <type> <ParamName2>, ...)
{
    ...
}
```

### Example

```
page Sales_Overview(string Region, int Year, float Budget)
{
    displayname = "Sales Overview"
    Content="<zml>...</zml>"
}
```

---

## Split Authoring Format

The packed `page <Name>(<params>) { ... }` form above is the final assembled DS the Creator API consumes. When authoring a page in the split source tree (`pages/<PageName>/<PageName>.zml`), parameters live on their **own attribute** of the self-closing `<page .../>` tag — they must NOT be jammed into `linkname`.

```xml
<page linkname = "Sales_Overview" parameters = "string Region, int Year, float Budget" displayname = "Sales Overview"/>
<content>
<zml>...</zml>
</content>
```

Rules:
- `linkname` is the bare page name — no parentheses, no types.
- `parameters` is the exact comma-separated `<type> <Name>` list, alphabetically sorted by name, that would have appeared inside `(...)` in the packed form.
- Omit the `parameters` attribute entirely when the page has none — do not write `parameters = ""`.

The pack step re-assembles this into `page Sales_Overview(string Region, int Year, float Budget) { ... }` automatically.

---

## Supported Parameter Types

| DS Type      | Data Type Code | Description              |
|--------------|----------------|--------------------------|
| `string`     | 1              | Text parameter            |
| `int`        | 2              | Integer parameter         |
| `float`      | 3              | Decimal/floating-point    |
| `bool`       | —              | Boolean parameter         |
| `collection` | —              | Collection parameter      |
| _(empty)_    | —              | Untyped/object parameter  |

See [Type Code to DS Keyword Mapping](#type-code-to-ds-keyword-mapping) below for how each code resolves to a DS keyword, with example declarations.

---

## Conditional Generation

Parameters are only included in the DS output when the page has at least one parameter defined. If no parameters exist, the page declaration omits the parentheses entirely:

```
// With parameters:
page Sales_Overview(string Region, int Year)

// Without parameters:
page Sales_Overview
```

---

## Alphabetical Sorting

Parameters are **sorted alphabetically by name** before generating the DS string. This ensures deterministic output for:
- **Version control diffs** — Same page always produces identical DS
- **Import compatibility** — Parameter order doesn't affect import behavior

---

## Usage in Page Invocation

When a page with parameters is loaded, the caller provides values:

```deluge
// Navigating to a page with parameters
openUrl("#Page:Sales_Overview?Region=North&Year=2024", "same window");
```

The onload script can then access these parameter values for data filtering or conditional logic.

---

## Examples

### Single Parameter

```
page Employee_Profile(int EmployeeId)
{
    displayname = "Employee Profile"
    Content="<zml>...</zml>"
}
```

### Multiple Parameters

```
page Team_Dashboard(string Developer, int Quarter, float Target)
{
    displayname = "Team Dashboard"
    Content="<zml>...</zml>"
}
```

### No Parameters

```
page Dashboard
{
    displayname = "Dashboard"
    Content="<zml>...</zml>"
}
```

---

## Parameter Usage in ZML Elements

Parameters (and page variables) can be referenced in ZML elements using the `${param}` syntax. Below is a comprehensive reference of how parameters are used across different page elements.

### Panel Text / Labels

Use the `value` attribute to display parameter values in text elements:

```xml
<text type='Text' value='${param1}' size='20px' bold='true' uppercase='true'> </text>
```

### Button Text / Labels

Use the `text` attribute:

```xml
<button text='${param2}' size='15px' color='#ffffff' bgColor='#0072f4' type='rounded'/>
```

### Panel Images

The `value` attribute works with images when `type='weburl'`:

```xml
<image type='weburl' value='https://abc.com/public/uploads/large/${param1}.png' width='80px' height='80px'/>
```

Or pass the entire URL:

```xml
<image type='weburl' value='${param1}' width='80px' height='80px'/>
```

### Panel Actions

**Open a page/form/report with query parameters:**

```xml
<pc action='OpenPage' parameters='${param1}'/>
```

**Open an external URL with parameter in path:**

```xml
<text action='OpenURL' url='https://abc.com/resources/${pgprm}'/>
```

**Dynamic popup dimensions:**

```xml
<button action='OpenForm' popupWidth='${param}' popupHeight='${param}'/>
```

### Chart Elements

**Dynamic axis labels** using `xtitle` and `ytitle`:

```xml
<chart type='Column' xtitle='${param1}' ytitle='${param2}' xfield='Dropdown'/>
```

### Gauge Elements

**Dynamic maximum value:**

```xml
<maximumvalue value="${param2}"/>
```

**Dynamic target value:**

```xml
<target value="${param1}"/>
```

### Embed / Snippet Elements

**Dynamic URL, width, and height:**

```xml
<embed url='https://creator.zoho.com/appbuilder/john/orders/page/${param1}/' width='${param2}' height='${param3}'/>
```

### Form Elements

**Success message:**

```xml
<form zc_SuccMsg='${param1}'/>
```

**Submit button text:**

```xml
<form zc_SubmitVal='${param3}'/>
```

**Reset button text:**

```xml
<form zc_ResetVal='${param2}'/>
```

**Redirect URL after submission:**

```xml
<form zc_NextUrl='${pgprm}'/>
```

### Search Elements

**Default search value:**

```xml
<search defaultValue='${param2}' linkName='OrderForm_Report'/>
```

**Placeholder text:**

```xml
<search placeholder='${param1}' linkName='OrderForm_Report'/>
```

---

## The `zc_LoadIn` Parameter

The `zc_LoadIn` parameter enables loading Creator application components (forms, reports, pages) **in a popup window** or **inside an embed container** without refreshing the entire page.

### Popup Mode — `zc_LoadIn=dialog`

Opens a Creator component in a popup/dialog window:

```deluge
openUrl("#Form:Order_Details?zc_LoadIn=dialog", "same window");
```

No container dependency is needed — the component opens in a modal popup.

### Embed Container Mode — `zc_LoadIn=embed-<container_name>`

Loads a Creator component inside a named HTML `<div>` or `<iframe>` container on the page:

```deluge
openUrl("#Form:Product_Details?zc_LoadIn=embed-orderFormDiv", "same window");
```

The target container must be defined in an HTML snippet on the page:

```html
<div name="orderFormDiv"><!-- Form loads here --></div>
```

### Container Naming Rules

- Container names must contain only **alphanumeric characters and underscores**
- The `name` attribute in the HTML element must **exactly match** the name used in `embed-<name>`
- If the named container is **not found** on the page, the URL opens in a new tab instead
- If **duplicate container names** exist, the component loads in the **first matching** container only

### Key Behaviors

- `zc_LoadIn` works **only with Creator component URLs** using the `#` hash notation (e.g., `#Form:...`, `#Report:...`, `#Page:...`)
- External URLs (e.g., `https://google.com`) will **replace the current URL** — they do not load in containers
- Components load by **replacing** the previous content after the hash
- HTML `<div>` and `<iframe>` embeds function identically for Creator components

### Button Configuration Example

A button can be configured with `zc_LoadIn` via its action:
1. Set action type to "Open form" (or "Open report" / "Open page")
2. Set the query parameter to `zc_LoadIn=dialog` (for popup) or `zc_LoadIn=embed-<name>` (for embed)
3. Set "Open in" to "Same window"

### DS Example — Page with Embed Container and zc_LoadIn

```
page Order_Management
{
    displayname = "Order Management"
    Content="<zml><panel id=\"p1\" type=\"default\"><row><column width=\"100%\"><dsp><%\nout.print(\"<div name='orderForm'>Select an order to view details</div>\");\n%><\/dsp><\/column><\/row><\/panel><panel id=\"p2\" type=\"default\"><row><column width=\"100%\"><button text='New Order' action='OpenForm' formLinkName='Order_Details' parameters='zc_LoadIn=embed-orderForm' /><\/column><\/row><\/panel><\/zml>"
}
```

---

## DS Output Structure

### Syntax

Parameters appear in parentheses immediately after the page link name:

```
page <LinkName>(<type> <ParamName1>, <type> <ParamName2>, ...)
{
    ...
}
```

Parameters are sorted **alphabetically by name** for deterministic output.

### Example — String Parameter

```
page Employee_Directory(string Department)
{
    displayname = "Employee Directory"
    Content="<zml><panel id=\"p1\" type=\"default\"><row><column width=\"100%\"><widget linkname=\"Employee_Widget\" /><\/column><\/row><\/panel><\/zml>"
    script
    {
        employees = Employees[Department == input.Department];
    }
}
```

### Example — Multiple Parameter Types

```
page Budget_Analysis(float Budget, string Department, int Year)
{
    displayname = "Budget Analysis"
    Content="<zml><panel id=\"p1\" type=\"default\"><row><column width=\"50%\"><chart linkname=\"Budget_Chart\" /><\/column><column width=\"50%\"><chart linkname=\"Expense_Chart\" /><\/column><\/row><\/panel><\/zml>"
    script
    {
        expenses = Expenses[Department == input.Department && Year == input.Year];
        totalSpent = expenses.sum(Amount);
        isOverBudget = totalSpent > input.Budget;
    }
}
```

> Note: Parameters are alphabetically sorted — `Budget` appears before `Department`, which appears before `Year`.

### Example — Boolean and Collection Parameters

```
page Advanced_Search(bool IncludeArchived, collection Filters, string Query)
{
    displayname = "Advanced Search"
    Content="<zml><panel id=\"p1\" type=\"default\"><row><column width=\"100%\"><widget linkname=\"Search_Results_Widget\" /><\/column><\/row><\/panel><\/zml>"
    script
    {
        results = Records[Name.contains(input.Query)];
        if (input.IncludeArchived == false)
        {
            results = results[Status != "Archived"];
        }
    }
}
```

### Example — No Parameters

When the page has no parameters, parentheses are omitted entirely:

```
page Dashboard
{
    displayname = "Dashboard"
    Content="<zml><panel id=\"p1\" type=\"default\"><row><column width=\"100%\"><widget linkname=\"Summary_Widget\" /><\/column><\/row><\/panel><\/zml>"
}
```

### Type Code to DS Keyword Mapping

| DS Output    | Type Code | Example Declaration         |
|--------------|-----------|------------------------------|
| `string`     | 1         | `page P(string Name)`        |
| `int`        | 2         | `page P(int Count)`          |
| `float`      | 3         | `page P(float Amount)`       |
| `bool`       | —         | `page P(bool Active)`        |
| `collection` | —         | `page P(collection Items)`   |

---

## Feature Cross-Reference

Page Parameters are one of the supported features in the NewPage DS structure. See the [Feature Catalog](./index.md#supported-page-features) for the complete list.

Parameters work alongside other features — for example, parameter values can be used in:
- [Onload Scripts](./pageOnloadScripts.md) — `input.ParamName` for data filtering
- [ZML Snippet](./zmlSnippet.md) / [HTML Snippet](./htmlSnippet.md) — `${ParamName}` for inline values
- [Embedded Form](./embeddedForm.md) — `searchString` for pre-fill binding
- [Embedded Report](./embeddedReport.md) — `criteriaString` for filtering
- [Chart](./chart.md) — `criteriaString` for data filtering

---

## Related Sub-Components

- [DS Output Structure](./dsOutputStructure.md) — Where parameters appear in the final DS
