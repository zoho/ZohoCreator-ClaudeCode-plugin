# NewPage DS Structure — Index

This directory contains the complete documentation for the **NewPage DS (Deluge Script) structure** — covering every supported feature, ZML element, and pipeline component involved in generating, transforming, and importing page DS in Zoho Creator.

---

## Overview

This index catalogs every supported feature and every DS structure file for Page DS generation.

---

## Supported Page Features

New-style ZML pages support the following visual components and features. Each feature maps to a ZML element placed inside the page's `Content` attribute and has a dedicated reference file. **You MUST ReadDoc the specific feature's reference file before writing any page that uses that feature.** The brief descriptions in this table are NOT enough for correct syntax.

### Feature Catalog

**Order of preference when building a page:** HTML Snippet (row 6) and custom Widget (row 7, `<widgets>`) first → native components (rows 1–5, 8+: Panel, Board, Chart, Gauge, ZML Snippet, embedded reports/forms) only as a last resort. **Between HTML and Widgets, pick whichever suits the use case better:** use a Widget when the need is a self-contained, interactive, or reusable UI unit (or an existing widget already covers it); use an HTML Snippet for page layout, content display, and Deluge-driven markup. Fall back to a native component only for what neither can express.

| #  | Feature | ZML Element | Description | Reference |
|----|---------|-------------|-------------|-----------|
| 1  | [Panel](#panel) | `<panel>` | Container with grid layout (`<pr>`/`<pc>`) for text, images, buttons. Sub-elements: `<text>`, `<image>`, `<button>` (inside `<pc>`) — see [text.md](./text.md), [image.md](./image.md), [button.md](./button.md) | [panel.md](./panel.md) |
| 2  | [Board](#board) | `<board>` | Multi-layout data view (`grid`, `carousel`) with mandatory `<boardHeader>` and `<boardLayout>` sub-elements | [board.md](./board.md) |
| 3  | [Chart](#chart) | `<chart>` | Data visualization (Pie, Donut, Column, Bar, Line, Area, Funnel, Scatter, Web) | [chart.md](./chart.md) |
| 4  | [Gauge](#gauge) | `<gauge>` | Single-metric data visualization (actual, percentage, fraction) with targets and ranges | [gauge.md](./gauge.md) |
| 5  | [ZML Snippet](#zml-snippet) | `<dspZml>` | ZML markup with embedded Deluge logic | [zmlSnippet.md](./zmlSnippet.md) |
| 6  | [HTML Snippet with Deluge](#html-snippet-with-deluge) | `<dsp>` | Raw HTML with inline Deluge scripting | [htmlSnippet.md](./htmlSnippet.md) |
| 7  | [Widgets](#widgets) | `<widgets>` | Custom embedded widgets | [widgets.md](../library/widgets.md) |
| 8  | [Embedded Report](#embedded-report) | `<report>` | Embed any report/list view with visibility toggles | [embeddedReport.md](./embeddedReport.md) |
| 9  | [Embedded Form](#embedded-form) | `<form>` | Embed a form with pre-fill parameters | [embeddedForm.md](./embeddedForm.md) |
| 10 | [Search Bar](#search-bar) | `<search>` | Search widget targeting a page or report | [searchBar.md](./searchBar.md) |
| 11 | [Page Parameters](#page-parameters) | DS syntax | Typed input parameters passed to the page | [pageParameters.md](./pageParameters.md) |
| 12 | [Onload Scripts](#onload-scripts) | `script { }` | Server-side Deluge scripts before rendering | [pageOnloadScripts.md](./pageOnloadScripts.md) |
| 13 | [Page Variables](#page-variables) | DS syntax | Page-scoped typed variables set by the onload script | [pageVariables.md](./pageVariables.md) |
| 14 | [Panel Presets](#panel-presets) | `presets { }` | Reusable panel configuration sets | [panelPresets.md](./panelPresets.md) |
| 15 | [Multi-Device Layouts](#multi-device-layouts) | `mobileDeviceConfig` | Device-specific layouts for phone/tablet | [multiDeviceLayouts.md](./multiDeviceLayouts.md) |

---

### Panel

**ZML Element:** `<panel>` — Primary layout containers using a grid system of panel rows (`<pr>`) and panel columns (`<pc>`) to arrange text, images, buttons, and other sub-elements.

**Key capabilities:** Layout grid, background images with overlays, click actions, conditional criteria on `<pc>`.

**Full reference:** [panel.md](./panel.md)

---

### Board

**ZML Element:** `<board>` — Multi-layout data views embedded within a page using a dedicated `<board>` tag. Supports 2 layout types: `grid` and `carousel`. Requires mandatory attributes (`layoutType`, `appLinkName`, `formLinkName`) and mandatory sub-elements (`<boardHeader>` and `<boardLayout>`).

**Key capabilities:** 2 layout types (`grid`, `carousel`), mandatory `layoutType`/`appLinkName`/`formLinkName` attributes, styling via `bgColor`/`bgColorType`/`padding`/`elementName`, data control via `groupBy`, `rankBy`, `rankOrder` (`highestToLowest`/`lowestToHighest`), `rankAggregate` (`count`/`sum`/`avg`/`min`/`max`), `limit`, `criteriaString`, and `items` (grid only) on the `<board>` element. `<boardHeader>` and `<boardLayout>` contain `<pr>`/`<pc>` layout children with `<text type="boardData">` elements for rendering `rank`, `groupedField`, and `rankAggregate` values. Does not support report/embed attributes.

**Full reference:** [board.md](./board.md)

---

### Chart

**ZML Element:** `<chart>` — Data visualization directly inside pages. Nine chart types: Pie, Donut, Column, Bar, Line, Area, Funnel, Scatter, and Web.

**Key capabilities:** 9 chart types, data aggregation (count/sum/avg/min/max), Deluge criteria filtering, date grouping, theming, legend positioning.

**Full reference:** [chart.md](./chart.md)

---

### Gauge

**ZML Element:** `<gauge>` — Single-metric data visualization for KPIs and performance indicators. Five gauge types displaying actual values, percentages, or fractions with needle indicators, progress arcs, targets, color ranges, and maximum values.

**Key capabilities:** 5 gauge types (`actual`, `Percentage against total value`, `Percentage against a number`, `Fraction with total value in denominator`), data aggregation (`sum`/`min`/`max`/`median`/`avg`), `<target>` and `<maximumvalue>` sub-elements, `<ranges>` with color-coded segments, `compareTo` reference values, Deluge criteria filtering, full font and color styling.

**Full reference:** [gauge.md](./gauge.md)

---

### ZML Snippet

**ZML Element:** `<dspZml>` — ZML markup with server-side Deluge logic using the `htmlpage` syntax inside a CDATA block. Enables dynamic, data-driven panels.

**Key capabilities:** Inline Deluge logic, dynamic value rendering with `<%= %>`, full ZML element support inside snippets, page parameter access.

**Full reference:** [zmlSnippet.md](./zmlSnippet.md)

---

### HTML Snippet with Deluge

**ZML Element:** `<dsp>` — Raw HTML with inline Deluge scripting inside CDATA. HTML/CSS control with server-side data access. JavaScript is NOT supported.

**Key capabilities:** HTML/CSS, inline Deluge scripting (`<% %>` / `<%= %>`), embedded Zoho components via `zc-component`, entity escaping. No `<script>` tags or inline JS.

**Full reference:** [htmlSnippet.md](./htmlSnippet.md)

---

### Widgets

**ZML Element:** `<widgets>` — Custom-built or third-party widgets embedded into pages. Each widget is a folder inside the page folder (containing `plugin-manifest.json` and `app/widget.html`) and is referenced inline in ZML within its own `<row>/<column>` block.

**Key capabilities:** Custom widget embedding, meaningful `elementName` and `linkName`, `heightType`/`bgColor` styling, widget configuration passthrough. Widget folder name matches `linkName`.

**Full reference:** [widgets.md](../library/widgets.md)

**Widget Creation Guide:** [library/widgets.md](../library/widgets.md) — Build & package custom widgets (plugin-manifest.json, widget.html)

---

### Embedded Report

**ZML Element:** `<report>` — Embed any existing report or view (list, calendar, timeline, map, gallery) with full control over visibility toggles and filtering. Board views use the dedicated `<board>` element instead (see [Board](#board)).

**Key capabilities:** Non-board view types, Deluge criteria filtering, visibility toggles (header, footer, add/edit/delete/duplicate/print/export/search), auto or custom height.

**Full reference:** [embeddedReport.md](./embeddedReport.md)

---

### Embedded Form

**ZML Element:** `<form>` — Embed a form directly in a page with pre-fill parameters, URL mode control, and header visibility.

**Key capabilities:** Pre-fill fields via `searchString` with parameter binding, edit/view URL modes, auto or custom height.

**Full reference:** [embeddedForm.md](./embeddedForm.md)

---

### Search Bar

**ZML Element:** `<search>` — A search bar widget that searches against a page or report using Deluge criteria with the `searchString` variable.

**Key capabilities:** Search against pages or reports, Deluge criteria with `searchString`, styling (shape, font, background, padding), target window control.

**Full reference:** [searchBar.md](./searchBar.md)

---

### Page Parameters

**DS Syntax:** `page PageName(type ParamName, ...)` — Typed input parameters for dynamic data filtering and inter-component communication. Parameters are passed via URL query strings (`#Page:Name?param=value`) and referenced in ZML elements using `${param}` syntax.

**Supported types:** `string`, `int`, `float`, `bool`, `collection`

**Key capabilities:** URL query string passing, `${param}` syntax in panels/buttons/images/charts/gauges/forms/search/embeds, `zc_LoadIn` parameter for loading components in popups (`dialog`) or embed containers (`embed-<name>`).

**Full reference:** [pageParameters.md](./pageParameters.md)

---

### Onload Scripts

**Authoring:** Write the raw Deluge script body (no `<script>` tag, no `script { }` wrapper) in its own file: `pages/<PageName>/scripts/<PageLinkName>_onLoad.ds`, and reference it from the parent page with `<script><file name:<PageLinkName>_onLoad.ds/></script>` after `</content>`. One script per page. Omit the file and the `<script>` block when the page has no onload script.

```
pages/<PageName>/scripts/<PageLinkName>_onLoad.ds
count = SomeForm.count();
```

**Key capabilities:** Variable data types (String, Integer, Boolean, Float, Collection), max 50 variables per page, access to page parameters via `input.ParamName`. Scripts cannot perform write operations.

**Full reference:** [pageOnloadScripts.md](./pageOnloadScripts.md)

---

### Page Variables

Typed variables are declared in the `parameters` attribute of the `<page>` tag in the parent page file (`<PageName>.zml`) and assigned in the onload script file (`scripts/<PageLinkName>_onLoad.ds`). Both are required together — declaring a variable without a script that assigns it leaves it empty.

```xml
<!-- pages/PageName/PageName.zml -->
<page linkname = "PageName" parameters = "int varName" displayname = "Page Name"/>
<content>...</content>
```
```
pages/PageName/scripts/PageName_onLoad.ds
varName = SomeForm.count();
```

Reference the variable directly in regular ZML element attributes as `${varName}`. Inside a ZML snippet (`<dspZml>`) use `<text type='variable' value='${varName}'> </text>`; inside an HTML snippet (`<dsp>`) use `<%=input.varName%>`.

**Full reference:** [pageVariables.md](./pageVariables.md)

---

### Panel Presets

Reusable configuration sets for page panels, defined in a top-level `presets { }` block and referenced by panels.

**Full reference:** [panelPresets.md](./panelPresets.md)

---

### Multi-Device Layouts

Device-specific layout configurations via `mobileDeviceConfig` and `tabletDeviceConfig` elements. Enable responsive layouts for phone and tablet devices.

**Full reference:** [multiDeviceLayouts.md](./multiDeviceLayouts.md)

---

## DS Structure Files

These files document the **pipeline components** that generate, transform, and import page DS:

| #  | File | Description |
|----|------|-------------|
| 1  | [DS Output Structure](./dsOutputStructure.md) | Complete reference for the generated DS syntax, properties, and formatting |
| 2  | [Page Parameters](./pageParameters.md) | Typed input parameter DS syntax and generation |
| 3  | [Page Onload Scripts](./pageOnloadScripts.md) | Server-side Deluge script block generation and parsing |
| 4  | [Page Variables](./pageVariables.md) | Typed variable declaration syntax and reference rules across ZML elements and snippets |

---

## Feature Files

These files document **each supported visual feature** in the NewPage DS:

| #  | File | ZML Element | Description |
|----|------|-------------|-------------|
| 1  | [panel.md](./panel.md) | `<panel>` | Layout container with grid system. Sub-elements: [text.md](./text.md), [image.md](./image.md), [button.md](./button.md) |
| 2  | [board.md](./board.md) | `<board>` | Multi-layout board views (`grid`, `carousel`) with `<boardHeader>` and `<boardLayout>` |
| 3  | [chart.md](./chart.md) | `<chart>` | Data visualization (9 types) |
| 4  | [gauge.md](./gauge.md) | `<gauge>` | Gauge metric visualization (5 types) |
| 5  | [zmlSnippet.md](./zmlSnippet.md) | `<dspZml>` | ZML with embedded Deluge |
| 6  | [htmlSnippet.md](./htmlSnippet.md) | `<dsp>` | HTML with inline Deluge |
| 7  | [widgets.md](../library/widgets.md) | `<widgets>` | Custom embedded widgets |
| 7a | [library/widgets.md](../library/widgets.md) | — | Widget creation & packaging guide (ZET CLI) |
| 7b | [widgetjsapi.md](../library/widgetjsapi.md) | — | Widget JS API v2 reference (Data, File, Meta, Util) |
| 8  | [embeddedReport.md](./embeddedReport.md) | `<report>` | Embedded report/view |
| 9  | [embeddedForm.md](./embeddedForm.md) | `<form>` | Embedded form with pre-fill |
| 10 | [searchBar.md](./searchBar.md) | `<search>` | Search bar widget |
| 11 | [panelPresets.md](./panelPresets.md) | `presets { }` | Reusable panel configuration |
| 12 | [multiDeviceLayouts.md](./multiDeviceLayouts.md) | Device configs | Phone/tablet layouts |

---

## DS Output Structure

For the complete DS syntax reference, see [dsOutputStructure.md](./dsOutputStructure.md).

### Quick Reference

```
page <LinkName>[(<type> <Param1>, <type> <Param2>, ...)]
{
    displayname = "<DisplayName>"
    [icon = "<IconIdentifier>"]
    [hide = true]
    [presets { ... }]
    Content="<EscapedZMLContent>"
    [script
    {
        <DelugeStatements>
    }]
}
```

---

## Page Generation Workflow

When creating pages (dashboards, analytics pages, data pages), generate sub-component files FIRST, then the main page file LAST.

### Supported Page Components

Pages support these ZML components (each goes in a separate `.zml` file under `pages/<PageName>/content/`):

| Component | ZML Element | File Pattern | Description |
|-----------|-------------|--------------|-------------|
| Panel | `<panel>` | `<PanelName>.zml` | Layout container with `<pr>`/`<pc>` grid for text, images, buttons |
| Board | `<board>` | `<BoardName>.zml` | Data views (`grid`, `carousel`) with `<boardHeader>` + `<boardLayout>` |
| Chart | `<chart>` | `<ChartName>.zml` | Data visualization (Pie, Donut, Column, Bar, Line, Area, Funnel, Scatter, Web) |
| Gauge | `<gauge>` | `<GaugeName>.zml` | Single-metric KPI (actual, percentage, fraction) with targets and ranges |
| Embedded Report | `<report>` | `<ReportName>.zml` | Embed list/calendar/timeline/map/gallery views with visibility toggles |
| Embedded Form | `<form>` | `<FormName>.zml` | Embed a form with pre-fill parameters and URL mode control |
| Search Bar | `<search>` | `<SearchName>.zml` | Search widget targeting a page or report |
| Widget | `<widget>` | `<WidgetName>/` (folder) | Custom widget ZET project (plugin-manifest.json + widget.html) |
| HTML Snippet | `<dsp>` | `<SnippetName>.dshtml` | Raw HTML / CSS with inline Deluge scripting |
| ZML Snippet | `<dspZml>` | `<SnippetName>.dszml` | ZML markup (`<panel>`/`<text>`/...) with inline Deluge scripting — split out the same way as `.dshtml` |

Read individual component docs for full syntax before writing each component.

### Step 1: Create component `.zml` files first

Each ZML component block goes in a separate file at `pages/<PageName>/content/<ComponentName>.zml`.
File extensions in `content/`: native components (panel, chart, ...) are `.zml`; HTML snippets (`<dsp>`) are `.dshtml`; ZML snippets (`<dspZml>`) are `.dszml`.
- The file contains the FULL component block including the opening and closing tags (e.g. `<panel elementName='...'>...</panel>`, `<board elementName='...'>...</board>`, `<chart elementName='...'>...</chart>`).
- The main page does NOT retain the component tag — it only has the `<file name:ComponentName.zml/>` reference.
- Use proper 2-space indentation. Collapse attributes onto a single line per tag.

### Step 2: Create snippet files (`.dshtml` and `.dszml`)

`.dshtml` snippets and `<widgets>` are the DEFAULT. **Build every part of the page with an HTML snippet or a widget first**, choosing whichever suits that part's use case better (a widget for self-contained/interactive/reusable UI, HTML for layout and Deluge-driven content). Use native components — `<chart>`, `<gauge>`, `<board>`, `<panel>` (with `<text>`/`<image>`/`<button>`), `.dszml` snippets, embedded reports/forms — as a LAST RESORT, only for a part that neither HTML nor a widget can express. Mixing HTML, widgets, and native components on one page is fine. Back any "not possible with HTML or a widget" decision with a read of the relevant reference doc.

Snippets are split into their own sub-files under `pages/<PageName>/content/` and referenced from the main page through a `<file name:.../>` tag that is the ONLY child of the `<dsp>` / `<dspZml>` element — the page has no CDATA. The snippet file holds the entire former CDATA content (the `htmlpage Name()` / `content` header and the `<%{%> ... <%}%>` wrapper). Order of preference: `.dshtml` / custom widget (`<widgets>`, whichever suits the use case better) → native component → `.dszml`.

**Choose `.dszml` (`<dspZml>`) only when** neither HTML nor a widget fits and no other native component does either, and the body can still be Creator-native ZML (`<panel>`/`<pr>`/`<pc>`/`<text>`/`<image>`/`<button>`) driven by Deluge loops or queries. ZML inherits the page's theme, spacing, and click semantics for free.

**Choose `.dshtml` (`<dsp>`) by default** for layout and content — arbitrary HTML/CSS such as custom tables, animations, third-party CSS, hand-rolled grids — unless the use case suits a widget better (self-contained, interactive, or reusable UI).

#### `.dshtml` files — `pages/<PageName>/content/<SnippetName>.dshtml`
- Holds the whole snippet: `htmlpage <SnippetId>()`, `content`, then the body opened by `<%{` [optional Deluge] `%>` (so `<%{%>` when there is none) and closed by `<%}%>`, around the **DSP (similar to JSP, but Deluge instead of Java)** body. NOT entity-escaped: write `<div>`, not `&lt;div&gt;`.
- Deluge blocks use `<% ... %>` and `<%= expr %>` (raw, not escaped).
- Include `<style>`, `<link>`, and `<script>` tags as normal HTML.

```
htmlpage SnippetId()
content
<%{
  title = "Hello";
%>
<div><%= title %></div>
<%}%>
```

Deluge that runs before the markup goes INSIDE the opening tag -- `<%{` Deluge `%>` -- never after a bare `<%{%>` followed by a stray `%>`. Use `<%{%>` only when there is no Deluge to run first.

#### `.dszml` files — `pages/<PageName>/content/<SnippetName>.dszml`
- Same envelope as `.dshtml` (`htmlpage` header, `content`, `<%{%>` ... `<%}%>`), with raw ZML markup and `<% ... %>` Deluge blocks inside — NOT entity-escaped.
- Use `<%= expr %>` inside ZML attributes/text to print Deluge values.
- See [zmlSnippet.md](./zmlSnippet.md) for the full ZML element/attribute reference.

### Step 3: Create the parent page `.zml` file last

`pages/<PageName>/<PageName>.zml` (extension is `.zml`, not `.ds`) using the XML-style format:
```xml
<page linkname = "PageLinkName" parameters = "int varName" displayname = "Page Display Name"/>
<content>
<zml>
  <layout>
    <row>
      <column width='50%'>
        <file name:PanelName.zml/>
      </column>
      <column width='50%'>
        <file name:ChartName.zml/>
      </column>
    </row>
    <row>
      <column width='33%'>
        <file name:GaugeName.zml/>
      </column>
      <column width='33%'>
        <file name:BoardName.zml/>
      </column>
      <column width='34%'>
        <file name:ReportName.zml/>
      </column>
    </row>
    <row>
      <column width='50%'>
        <dsp id='SnippetId' elementName='SnippetName'>
          <file name:SnippetName.dshtml/>
        </dsp>
      </column>
      <column width='50%'>
        <dspZml id='ZmlSnippetId' elementName='ZmlSnippetName'>
          <file name:ZmlSnippetName.dszml/>
        </dspZml>
      </column>
    </row>
    <row>
      <column width='50%'>
        <widgets elementName='Star Rating' linkName='starrating' heightType='auto' bgColor='#FFFFFF'/>
      </column>
      <column width='50%'>
        <widgets elementName='Timer Widget' linkName='timerwidget' heightType='auto' bgColor='#FFFFFF'/>
      </column>
    </row>
  </layout>
</zml>
</content>
<script>
<file name:PageLinkName_onLoad.ds/>
</script>
```

- The onload script body does NOT go in this file. Put it in `pages/<PageName>/scripts/<PageLinkName>_onLoad.ds` (raw Deluge body) and keep the `<script><file name:.../></script>` block after `</content>`; omit both when the page has no onload script.
- App.ds no longer carries a `Content="..."` entry for pages; the page markup lives only in this `.zml` file.
- The `<page>` tag is self-closing with `linkname` and `displayname` attributes. If the page has **typed input parameters** (passed via URL) or **page variables** (set by the onload script), add a `parameters` attribute — **never** embed the signature inside `linkname`. Omit the attribute entirely when the page has neither.
  ```xml
  <!-- Page parameters (passed via URL) -->
  <page linkname = "Sales_Overview" parameters = "string Region, int Year" displayname = "Sales Overview"/>

  <!-- Page variables (set by onload script) -->
  <page linkname = "Revenue_Dashboard" parameters = "int totalSales, float threshold" displayname = "Revenue Dashboard"/>

  <!-- Both combined -->
  <page linkname = "Team_Dashboard" parameters = "string Department, int totalCount" displayname = "Team Dashboard"/>
  ```
  See [pageParameters.md](./pageParameters.md) and [pageVariables.md](./pageVariables.md) for details.
- The actual ZML content goes between `<content>` and `</content>` tags.
- Use `<file name:ComponentName.zml/>` directly in place of the entire component block (the component tag is inside the sub-file, NOT in the main page).
- A `<dsp>` element holds only `<file name:SnippetName.dshtml/>`; a `<dspZml>` element holds only `<file name:SnippetName.dszml/>`. No CDATA in the page file — the whole CDATA content (including the `htmlpage` header and the `<%{%>` / `<%}%>` markers) lives in the snippet file.

### Step 4: File reference syntax (self-closing)

All component types use the same file reference pattern:
- `<file name:PanelName.zml/>` — replaces the entire `<panel>` block
- `<file name:BoardName.zml/>` — replaces the entire `<board>` block
- `<file name:ChartName.zml/>` — replaces the entire `<chart>` block
- `<file name:GaugeName.zml/>` — replaces the entire `<gauge>` block
- `<file name:ReportName.zml/>` — replaces the entire `<report>` block
- `<file name:FormName.zml/>` — replaces the entire `<form>` block
- `<file name:SearchName.zml/>` — replaces the entire `<search>` block
- `<file name:SnippetName.dshtml/>` — the only child of a `<dsp>` element; the file holds the entire CDATA content
- `<file name:SnippetName.dszml/>` — the only child of a `<dspZml>` element; the file holds the entire CDATA content
- **Widgets** do NOT use `<file name:.../>` — the `<widget linkname='...'/>` tag goes inline in the page ZML. The widget folder (`<WidgetName>/app/...`) is a separate deliverable.

### Step 5: Register the page in the device menu (REQUIRED — do not skip)

Creating the page's `.ds` files is not enough to make it visible. A page is only shown in navigation once it is mapped into a `space > section` inside `devices/<device>/menu-sections.ds`, for **every** device (web, phone, tablet) the app supports. A page left out of `menu-sections.ds` is effectively hidden — nothing else in the pipeline adds it there automatically.

- Add a `page <PageLinkName> { icon = "..." }` entry inside an existing or new `section` under the appropriate `space`, in each device's `menu-sections.ds`.
- Follow [devices/menu.md](../devices/menu.md) for the full menu block structure, section/space rules, and icon selection — **ReadDoc it before editing any `menu-sections.ds`**.
- If the page is intentionally not meant to appear in navigation yet, place it under `unused` instead of omitting it — do not leave it unmapped.

---

## Related Documentation

| Document | Description |
|----------|-------------|
| [isNewPage-definition.md](../isNewPage-definition.md) | Master reference for the `isNewPage` definition |
| [PageDefinition.md](../PageDefinition.md) | Complete page definition reference |
| [ZML Pages](../zml-pages.md) | ZML page content and element reference |
| [HTML Snippets](../html-snippets.md) | HTML snippet escaping rules and examples |
| [Subcomponents Index](../subcomponents/index.md) | Index of all subcomponent templates |
