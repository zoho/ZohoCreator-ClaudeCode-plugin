# DS Output Structure

## Overview

The generated DS (Deluge Script) output follows a structured format where all pages are nested inside a top-level `pages` block. Each `page` entry within that block declares its own properties and optional blocks. This document is the complete reference for the DS syntax.

---

## General Syntax

```
pages
{
	page <LinkName>[(<Parameters>)]
	{
		displayname = "<DisplayName>"
		[icon = "<IconIdentifier>"]
		[hide = true]
		Content="<EscapedZMLContent>"
		[script
		{
			<DelugeStatements>
		}]
	}
	page <LinkName>[(<Parameters>)]
	{
		displayname = "<DisplayName>"
		[icon = "<IconIdentifier>"]
		[hide = true]
		Content="<EscapedZMLContent>"
		[script
		{
			<DelugeStatements>
		}]
	}
}
```

Square brackets `[ ]` indicate optional elements.

---

## Page Properties

| Property      | Type    | Condition                                | Description                                              |
|---------------|---------|------------------------------------------|----------------------------------------------------------|
| `pages`       | Keyword | Always                                   | Top-level block that contains all page definitions        |
| `page`        | Keyword | Always                                   | Declares a single page component                          |
| `linkname`    | String  | Always                                   | Programmatic identifier (e.g., `My_Dashboard`)            |
| `parameters`  | List    | Optional                                 | Typed declarations in parentheses — covers both page parameters (passed via URL, accessed as `input.Name`) and page variables (set by the onload script). Both use the same `type name` syntax. |
| `displayname` | String  | Always                                   | Human-readable label shown in the UI                      |
| `icon`        | String  | When App Menu is disabled                | Icon identifier for the navigation sidebar                |
| `hide`        | Boolean | Creator5 + component is hidden on web    | Hides page from the web device navigation                 |
| `Content`     | String  | Always                                   | Escaped ZML content string (Java-escaped). The root element is always `<zml></zml>` — **no attributes allowed on `<zml>`**. |
| `script`      | Block   | Optional                                 | Onload Deluge script block                                |

---

## Examples

### Basic Page (No Parameters, No Script)

```
pages
{
	page My_Dashboard
	{
		displayname = "My Dashboard"
		icon = "zc-icon-page"
		Content="<zml>...</zml>"
	}
}
```

The simplest structure — a page with only a display name, icon, and ZML content.

### Page with Parameters

```
pages
{
	page Team_Dashboard(string Developer, int Quarter)
	{
		displayname = "Team Dashboard"
		Content="<zml>...</zml>"
	}
}
```

Parameters are declared in parentheses after the link name, with type and name pairs separated by commas. See [Page Parameters](./pageParameters.md).

### Page with Onload Script

```
pages
{
	page Sales_Dashboard
	{
		displayname = "Sales Dashboard"
		Content="<zml>...</zml>"
		script
		{
			data = Sales[Status == "Open"];
			count = data.count();
			total = Sales[Status == "Open"].sum(Amount);
		}
	}
}
```

The `script` block appears after `Content` and contains Deluge statements. See [Page Onload Scripts](./pageOnloadScripts.md).

### Page with Variables (set by script)

Page variables are declared in the parentheses — same position as page parameters — and assigned inside the `script` block (not from `input.`):

```
pages
{
	page Revenue_Dashboard(int totalSales, float threshold)
	{
		displayname = "Revenue Dashboard"
		Content="<zml>...</zml>"
		script
		{
			totalSales = Sales.sum(Amount);
			threshold = 50000;
		}
	}
}
```

Variables declared this way are typed in the page signature and set by the onload script. They can be referenced directly in regular ZML element attributes as `${variable_name}`, inside a ZML snippet (`<dspZml>`) as `<text type='variable' value='${variable_name}'> </text>`, or inside an HTML snippet (`<dsp>`) as `<%=input.variable_name%>`.

### Page with Hidden Flag (Creator5)

```
pages
{
	page Hidden_Page
	{
		displayname = "Hidden Page"
		icon = "zc-icon-hidden"
		hide = true
		Content="<zml>...</zml>"
	}
}
```

The `hide = true` property is only emitted for Creator5 pages that are hidden on the web device.

### Full Example (All Properties)

```
pages
{
	page Employee_Dashboard(string Department, int Year, float Budget)
	{
		displayname = "Employee Dashboard"
		icon = "zc-icon-dashboard"
		hide = true
		Content="<zml><panel id=\"p1\" type=\"default\"><row><column width=\"50%\"><widget linkname=\"Team_Overview_Widget\" /><\/column><column width=\"50%\"><chart linkname=\"Budget_Chart\" /><\/column><\/row><\/panel><\/zml>"
		script
		{
			employees = Employee[Department == input.Department && Year == input.Year];
			totalBudget = Budget[Department == input.Department].sum(Amount);
			isOverBudget = totalBudget > input.Budget;
		}
	}
}
```

---

## Criteria Value Quoting Rules

All Deluge criteria expressions used in `criteriaString`, `criteria`, and `DelugeCriteria` attributes across page components must follow these value quoting rules:

| Value Type   | Quoting Rule                          | Example                                             |
|-------------|---------------------------------------|-----------------------------------------------------|
| **String**  | Enclosed in double quotes (`"`)       | `Status == "Active"`, `Name == "John"`              |
| **Number**  | Direct value (no quotes)              | `Amount > 1000`, `Year == 2024`                     |
| **Boolean** | Direct value (no quotes)              | `Active == true`, `IsArchived == false`             |
| **Date**    | Enclosed in single quotes (`'`)       | `Created_Date == '01-Jan-2024'`, `Due_Date > '15-Mar-2024'` |

> **XML Attribute Context:** When criteria is embedded inside an XML attribute (ZML), double quotes must be XML-escaped as `&quot;`. For example: `criteriaString="Status == &quot;Active&quot;"`. Single quotes must be XML-escaped as `&apos;`. For example: `criteriaString="Date_Field == &apos;01-Apr-2026&apos;"`
>
> **DS Content Context:** Inside the DS `Content="..."` string, XML escaping is further escaped. See individual component docs for double-escaping details.

These rules apply to all components that support criteria filtering:
- [`<report>` — criteriaString](./embeddedReport.md)
- [`<board>` — criteriaString](./board.md)
- [`<chart>` — DelugeCriteria](./chart.md)
- [`<gauge>` — criteria](./gauge.md)
- [`<search>` — criteriaString](./searchBar.md)
- [`<text>` — criteriaString](./text.md)
- [`<pc>` — criteria](./panel.md)

---

## Indentation and Formatting

```
pages\n
{\n
\tpage <LinkName>(<Params>)\n
\t{\n
\t\tdisplayname = "<DisplayName>"\n
\t\ticon = "<Icon>"\n
\t\thide = true\n
\t\tContent="<Content>"\n
\t\tscript\n
\t\t{\n
\t\t\t<Script Line 1>\n
\t\t\t<Script Line 2>\n
\t\t}\n
\t}\n
}\n
```

- Every line ends with `\n` (newline)
- `pages` keyword and its `{ }` use no indentation
- `page` keyword and its `{ }` are indented with 1 tab (`\t`)
- Properties inside a `page { }` are indented with 2 tabs (`\t\t`)
- Script lines inside `script { }` are indented with 3 tabs (`\t\t\t`)

---

## Supported Features in DS Content

The `Content="..."` property in DS output encodes all visual features of a page. See the [Page Index — Supported Page Features](./index.md#supported-page-features) for the complete feature catalog. The features that appear inside the `Content` value include:

| Feature | How It Appears in DS Content |
|---------|------------------------------|
| [Panel](./panel.md) | `<panel elementName='...'><pr>...<pc>...</pc></pr></panel>` |
| [Board](./board.md) | `<board elementName='...' layoutType='grid' appLinkName='...' formLinkName='...' groupBy='...' criteriaString='...'><boardHeader>...</boardHeader><boardLayout>...</boardLayout></board>` |
| [Chart](./chart.md) | `<chart type='Pie' formLinkName='...' xfield='...' yfields='...' />` |
| [ZML Snippet](./zmlSnippet.md) | `<dspZml id='...'><![CDATA[htmlpage ...]]></dspZml>` |
| [HTML Snippet](./htmlSnippet.md) | `<dsp id='...'><![CDATA[htmlpage ...]]></dsp>` |
| [Widgets](../library/widgets.md) | `<widget linkname='...' />` |
| [Embedded Report](./embeddedReport.md) | `<report linkName='...' criteriaString='...' />` |
| [Embedded Form](./embeddedForm.md) | `<form linkName='...' searchString='...' />` |
| [Search Bar](./searchBar.md) | `<search resultComponent='report' linkName='...' />` |
| [Multi-Device](./multiDeviceLayouts.md) | `<mobileDeviceConfig>...</mobileDeviceConfig>` inside Content |

---

## Related Sub-Components

- [Page Parameters](./pageParameters.md) — Parameter list syntax
- [Page Onload Scripts](./pageOnloadScripts.md) — Script block details
- [Page Variables](./pageVariables.md) — Typed variable declarations in the page signature; reference syntax across ZML elements and snippets
