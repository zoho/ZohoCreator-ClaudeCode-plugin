# HTML Snippet with Deluge

## Overview

> **Preferred, together with widgets.** Build page content with an HTML snippet or a custom widget (`<widgets>`) first, whichever suits the use case better — a widget for self-contained, interactive, or reusable UI; HTML for layout and Deluge-driven content. Native components (`<chart>`, `<gauge>`, `<board>`, `<panel>`, embedded report/form) are the last resort. See the order of preference in [index.md](./index.md#feature-catalog).

HTML Snippets embed **raw HTML with inline Deluge scripting** inside a `<dsp>` element with CDATA. They provide HTML/CSS control combined with server-side Deluge data access — ideal for custom UI components that go beyond the standard ZML layout system.

> **JavaScript is NOT supported** inside HTML Snippets. Do not include `<script>` tags or any inline JavaScript (`onclick="..."`, `onload="..."`, etc.). Use Deluge `<% ... %>` blocks for all logic and data access.

**ZML Element:** `<dsp>`

See also: [Feature Catalog in index.md](./index.md#supported-page-features)

---

## MANDATORY — No emojis; use Nucleo icons

> **Do NOT use emoji characters** (e.g. `✅`, `⚠️`, `🔍`, `📊`, `🛒`, `❤`, `▶`, `📅`, …) anywhere inside an HTML Snippet — not in `htmlpage { ... }` content, not in `<%= ... %>` outputs, not in button/link labels, not as bullets or status markers.
>
> **Use Nucleo icons via the Zoho icon-font classes instead.** Render them as `<i>` (or any inline element) with the `zc-li-<style> <icon-name>` class pair — the same family used by ZML `<image type='icon'>`:
>
> ```html
> <!-- Outline style -->
> <i class="zc-li-outline ui-1-check-circle-08" style="font-size:18px;color:#16AD78;"></i>
>
> <!-- Solid style -->
> <i class="zc-li-solid ui-2-time" style="font-size:18px;color:#EA4335;"></i>
>
> <!-- Inline with a label, replacing what a "✅ Done" emoji bullet would have been -->
> <span style="display:inline-flex;align-items:center;gap:6px;">
>   <i class="zc-li-outline ui-1-check-circle-08" style="font-size:16px;color:#16AD78;"></i>
>   Done
> </span>
> ```
>
> - `<style>` is `outline`, `solid`, or `filled`.
> - `<icon-name>` is the Nucleo icon link name (e.g. `ui-1-check-circle-08`, `ui-2-time`, `e-commerce-shopping-cart-simple`, `arrows-1-tail-right`).
> - Size with `font-size`, color with `color`. They behave like any other glyph in HTML.
>
> Rationale: emojis render inconsistently across OS / browser / theme, do not respect the app theme color, and break print / PDF export. Nucleo icons are vector, themable, and match the rest of the Creator UI (`<image type='icon' value='zc-li-outline …'/>` in ZML).

---

## ZML Syntax

The `<dsp>` element carries a CDATA block using the `htmlpage Name() content` envelope. Authoring moves the **entire CDATA content** (the `htmlpage` header, `content`, and the `<%{%> ... <%}%>` body) into its own file at `pages/<PageName>/content/<SnippetName>.dshtml` (raw, not entity-escaped -- write `<div>`, not `&lt;div&gt;`). The page has no CDATA: `<dsp>` holds only `<file name:SnippetName.dshtml/>`. See [index.md Step 2/3](./index.md).

Main page stub (inside `<content><zml><layout><row><column>...</column></row></layout></zml></content>`):
```xml
<dsp id='html_snippet_1' elementName='html_snippet_1'>
    <file name:html_snippet_1.dshtml/>
</dsp>
```

`pages/<PageName>/content/html_snippet_1.dshtml` (the whole former CDATA content, raw, unescaped):
```
htmlpage html_snippet_1()
content
<%{%>
<h2>Sales Overview</h2>
<p>Total Records: <%= count %></p>
<%}%>
```

---

## Structure

| Part              | Syntax               | Description                                          |
|-------------------|----------------------|------------------------------------------------------|
| Wrapper element   | `<dsp id="...">`     | Container element with unique ID                     |
| CDATA block       | `<![CDATA[...]]>`    | Wraps the content to prevent XML parsing             |
| `htmlpage { ... }`| HTML markup           | Raw HTML/CSS content (JavaScript not supported)      |
| `<% ... %>`       | Deluge block          | Server-side Deluge code that computes values         |
| `<%= var %>`      | Expression tag        | Outputs a Deluge variable value into the HTML        |

---

## Attributes

| Attribute | Type     | Required | Description                                    |
|-----------|----------|----------|------------------------------------------------|
| `id`      | String   | Yes      | Unique snippet identifier                      |

---

## Deluge Integration

### Server-Side Data Access

```
<%
  records = Deals[Stage == "Negotiation"];
  totalValue = records.sum(Deal_Value);
  topDeal = records.max(Deal_Value);
  dealList = records.toJSONList();
%>
```

### Rendering Values in HTML

```html
<div class="metric-card">
  <span class="label">Pipeline Value</span>
  <span class="value">$<%= totalValue %></span>
</div>
```

### Accessing Page Parameters

```
<%
  dept = input.Department;
  employees = Employees[Department == dept];
  empCount = employees.count();
%>
```

---

## Embedded Zoho Components

HTML Snippets can embed Zoho Creator components using `zc-component`:

```html
<div zc-component="form" zc-linkname="Add_Employee" zc-height="400px"></div>
<div zc-component="report" zc-linkname="Employee_List" zc-criteria="Department == &quot;Sales&quot;"></div>
```

---

## Entity Escaping

When HTML content is embedded inside the ZML `Content` attribute, special characters must be entity-escaped:

| Character | Escaped Form in Content | Description                     |
|-----------|------------------------|---------------------------------|
| `"`       | `&quot;` or `\"`       | Double quotes inside attributes |
| `<`       | `&lt;`                 | HTML tags inside Content        |
| `>`       | `&gt;`                 | HTML tags inside Content        |
| `&`       | `&amp;`                | Ampersands                      |

For complex HTML, a separate `.dshtml` file may be used to avoid escaping complexity.

---

## DS Output

During DS export, the CDATA content is preserved intact.

### Example — HTML Snippet in DS Content

```
page Custom_Dashboard
{
    displayname = "Custom Dashboard"
    Content="<zml><panel elementName=\"panel_1\" type=\"default\"><pr><pc width=\"100%\"><dsp id=\"html_1\"><![CDATA[htmlpage{<div style=\"padding:20px\"><h2><%= title %><\/h2><p>Count: <%= count %><\/p><\/div>}<%title=\"Dashboard\";count=Sales.count();%>]]><\/dsp><\/pc><\/pr><\/panel><\/zml>"
}
```

### Example — HTML Snippet with Embedded Zoho Component

```
page Employee_Portal
{
    displayname = "Employee Portal"
    Content="<zml><panel elementName=\"panel_1\" type=\"default\"><pr><pc width=\"40%\"><dsp id=\"sidebar\"><![CDATA[htmlpage{<div class=\"sidebar\"><h3>Quick Actions<\/h3><div zc-component=\"form\" zc-linkname=\"Add_Task\" zc-height=\"300px\"><\/div><\/div>}]]><\/dsp><\/pc><pc width=\"60%\"><report linkName=\"Task_List\" showHeader=\"true\" /><\/pc><\/pr><\/panel><\/zml>"
}
```

---

## HTML Snippet vs ZML Snippet

| Aspect           | HTML Snippet (`<dsp>`)                    | ZML Snippet (`<dspZml>`)                  |
|------------------|-------------------------------------------|-------------------------------------------|
| Markup language  | Raw HTML/CSS (no JavaScript)              | ZML (panels, rows, columns)               |
| Deluge access    | `<% ... %>` blocks and `<%= %>`           | `<% ... %>` blocks and `<%= %>`           |
| Layout system    | Custom HTML/CSS                           | Uses ZML grid system                      |
| JS support       | Not supported                             | Not supported                             |
| Best for         | Custom UI, third-party libraries, complex interactions | Data-driven ZML layouts          |
| Reference        | This file                                 | [ZML Snippet](./zmlSnippet.md)            |

---

## DS Content Processing

| Processing Step | Result |
|-----------------|--------|
| String escaping | Quotes and special characters escaped for DS embedding |
| [Variable conversion](./pageVariables.md) | Variable references inside snippet converted to portable link names |

---

## Related DS Structure Files

- [ZML Snippet](./zmlSnippet.md) — ZML-based alternative to HTML Snippets
- [Panel](./panel.md) — Container that holds HTML Snippet elements
- [Page Parameters](./pageParameters.md) — Parameters accessible inside snippets via `${param}` syntax; see [Parameter Usage in ZML Elements](./pageParameters.md#parameter-usage-in-zml-elements)
- [Page Onload Scripts](./pageOnloadScripts.md) — Pre-computed values available to snippets; variables accessed via `<%=input.variable_name%>` in HTML snippets
- [DS Output Structure](./dsOutputStructure.md) — Complete DS syntax reference
- [index.md — Feature Catalog](./index.md#supported-page-features) — All supported features
