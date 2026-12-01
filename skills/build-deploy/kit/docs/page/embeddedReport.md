# Embedded Report

## Overview

Embedded reports allow any existing **report or view** (list, calendar, timeline, map, gallery) to be embedded directly within a page. They provide full control over visibility toggles, filtering, and sizing. **Note:** Board views use the dedicated `<board>` element (`grid` and `carousel` layout types) with mandatory sub-elements — see [Board](./board.md). The `<board>` element does not share any attributes with `<report>`.

**ZML Element:** `<report>`

See also: [Feature Catalog in index.md](./index.md#supported-page-features) | [Board](./board.md) for multi-layout `<board>` element (`grid`, `carousel`) — separate element with no shared attributes

---

## ZML Syntax

**File content**: An embedded report `.ds` file contains the full `<report elementName='...'>...</report>` ZML block with visibility toggles and criteria.

```xml
<report elementName='Order_Pipeline_Status'
        title='In-Production Orders'
        titleColor='#222326'
        appLinkName='thisapp'
        linkName='All_Order_Report'
        criteriaString='Status == &quot;In Production&quot;'
        iszreport='false'
        zc_Footer='false'
        zc_AddRec='false'
        zc_EditRec='false'
        zc_Print='false'
        zc_Export='false'
        zc_DelRec='false'
        zc_DuplRec='false'
        zc_Search='false'
        zc_EditBulkRec='false'
        zc_BulkDelete='false'
        zc_BulkDuplicate='false'
        heightType='custom'
        heightValue='700' />
```

---

## Attributes

| Attribute          | Type     | Required | Description                                                  |
|--------------------|----------|----------|--------------------------------------------------------------|
| `elementName`      | String   | Yes      | Unique element name for this report component within the page |
| `linkName`         | String   | Yes      | Link name of the report/view to embed                        |
| `appLinkName`      | String   | Yes      | Application link name — use `thisapp` for the current app    |
| `title`            | String   | No       | Custom title text displayed above the report                 |
| `titleColor`       | String   | No       | Title text color (e.g., `#222326`)                           |
| `boldTitle`        | String   | No       | Whether the title text is bold — `true` or `false`           |
| `italicTitle`      | String   | No       | Whether the title text is italic — `true` or `false`         |
| `titleFontFamily`  | String   | No       | Font family for the title text (e.g., `lato, arimo, sans-serif`, `default`) |
| `criteriaString`   | String   | No       | Deluge filter criteria applied to the embedded report. Follows Deluge conditional operator syntax — see [filters-sorting.md](../reports/filters-sorting.md). String values must be enclosed in double quotes (`"`), number/boolean values are direct, and date values must be enclosed in single quotes (`'`) |
| `iszreport`        | Boolean  | No       | Flag indicating whether this is a zreport (default `false`)  |
| `zc_Footer`        | Boolean  | No       | Show/hide the report footer (pagination, count) — defaults to `true` |
| `zc_AddRec`        | Boolean  | No       | Show/hide the add record button — defaults to `true`         |
| `zc_EditRec`       | Boolean  | No       | Show/hide the edit action per record — defaults to `true`    |
| `zc_DelRec`        | Boolean  | No       | Show/hide the delete action per record — defaults to `true`  |
| `zc_DuplRec`       | Boolean  | No       | Show/hide the duplicate action per record — defaults to `true` |
| `zc_Print`         | Boolean  | No       | Show/hide the print option — defaults to `true`              |
| `zc_Export`        | Boolean  | No       | Show/hide the export option — defaults to `true`             |
| `zc_Search`        | Boolean  | No       | Show/hide the search bar within the report — defaults to `true` |
| `zc_RetainChanges` | Boolean  | No       | Retain unsaved changes in the report — defaults to `false`   |
| `zc_EditBulkRec`   | Boolean  | No       | Show/hide the bulk edit action — defaults to `true`          |
| `zc_BulkDelete`    | Boolean  | No       | Show/hide the bulk delete action — defaults to `true`        |
| `zc_BulkDuplicate` | Boolean  | No       | Show/hide the bulk duplicate action — defaults to `true`     |
| `heightType`       | String   | No       | Height mode: `auto` or `custom`                               |
| `heightValue`      | Number   | No       | Height in pixels — **required** when `heightType` is `custom` (e.g., `700`) |
| `allowPublicAccess` | Boolean | No       | Allows the embedded report to be accessible without authentication — requires both the page and the report to be published |

---

## Supported View Types

The `<report>` element embeds the following view types — the rendering is determined by the view linked:

| View Type    | Rendered As             |
|-------------|-------------------------|
| List         | Table/grid view          |
| Calendar     | Calendar view            |
| Timeline     | Timeline view            |
| Map          | Map view                 |
| Gallery      | Gallery/card view        |

> **Note:** Board views are **not** embedded using `<report>`. They use the dedicated `<board>` element with 2 layout types (`grid`, `carousel`), mandatory attributes (`layoutType`, `appLinkName`, `formLinkName`), and mandatory sub-elements (`<boardHeader>`, `<boardLayout>`) containing `<pr>`/`<pc>` layout children. The `<board>` element does not support any `<report>` attributes.
> See [Board](./board.md) for full details.

---

## DS Output

### Example — Embedded List Report

```
page Employee_Directory
{
    displayname = "Employee Directory"
    Content="<zml> <layout><row><column width='100%'> <report elementName='Active_Employees' appLinkName = 'thisapp' linkName = 'All_Order_Report' criteriaString = 'Status == &quot;Active&quot;' zc_Footer='true' zc_AddRec='true' zc_EditRec='true' zc_DelRec='false' zc_Search='true' heightType='auto' heightValue='500' /></column></row></layout></zml>"
}
```

### Example — Embedded Report with Parameter Filtering

```
page Filtered_Report(string Department)
{
    displayname = "Filtered Report"
    Content="<zml><panel elementName='panel_1' type='default'><pr><pc width='100%'><report elementName='Dept_Report' appLinkName='thisapp' linkName='Department_Report' criteriaString='Department == &quot;${input.Department}&quot;' zc_Footer='true' heightType='auto' heightValue='600' /></pc></pr></panel></zml>"
    script
    {
        deptInfo = Departments[Name == input.Department];
    }
}
```

---

## DS Content Processing

| Processing Step | Result |
|-----------------|--------|
| String escaping | Quotes and special characters escaped for DS embedding |
| [Variable conversion](./pageVariables.md) | Variable references in criteria converted to portable link names |

---

## Criteria Value Quoting Rules

When specifying values in `criteriaString`, follow these quoting rules:

| Value Type   | Quoting Rule                          | Example                                             |
|-------------|---------------------------------------|-----------------------------------------------------|
| **String**  | Enclosed in double quotes (`"`)       | `Department == &quot;Sales&quot;`                    |
| **Number**  | Direct value (no quotes)              | `Amount &gt; 1000`                                  |
| **Boolean** | Direct value (no quotes)              | `Active == true`                                    |
| **Date**    | Enclosed in single quotes (`'`)       | `Created_Date == &apos;01-Jan-2024&apos;`                     |

> **Note:** Inside XML attributes, double quotes must be XML-escaped as `&quot;`. In DS Content strings, the escaping is further doubled — see [Panel — Criteria Escaping in DS Content](./panel.md#ds-output) for the full escaping reference.

---

## Linking a Report via Panel and Button

As an alternative to directly embedding a `<report>` element, a report can be linked from within a panel using a `<button>` with `action='OpenReport'`. This keeps the report out of the page layout and opens it via user interaction instead. See [Panel](./panel.md) and [Button](./button.md) for full details.

---

## Related DS Structure Files

- [Board](./board.md) — Multi-layout board views (`grid`, `carousel`) using the dedicated `<board>` element — separate element, no shared attributes with `<report>`
- [Embedded Form](./embeddedForm.md) — Form embedding (similar pattern)
- [Panel](./panel.md) — Container that holds embedded reports; also supports linking a report via a button
- [Button](./button.md) — Button with `action='OpenReport'` as an alternative way to surface a report
- [Page Parameters](./pageParameters.md) — Parameters used in report criteria
- [DS Output Structure](./dsOutputStructure.md) — Complete DS syntax reference
- [index.md — Feature Catalog](./index.md#supported-page-features) — All supported features

---

## Agent Generation Rules

- MUST have `elementName` (unique within page), `linkName` (referencing an existing report), and `appLinkName` (use `thisapp` for current app).
- Optional: `title` (custom header text), `titleColor` (e.g. `#222326`), `boldTitle` (`true`/`false`), `italicTitle` (`true`/`false`), `titleFontFamily` (e.g. `lato, arimo, sans-serif`), `iszreport` (default `false`).
- Visibility toggles (all default to `true`): `zc_Footer`, `zc_AddRec`, `zc_EditRec`, `zc_DelRec`, `zc_DuplRec`, `zc_Search`, `zc_Print`, `zc_Export`, `zc_EditBulkRec`, `zc_BulkDelete`, `zc_BulkDuplicate`; `zc_RetainChanges` defaults to `false`.
- Height: use `heightType` (`auto` or `custom`); `heightValue` (pixels, e.g. `700`) is required when `heightType` is `custom`.
- Supports `criteriaString` for filtering — uses Deluge conditional operator syntax (see [filters-sorting.md](../reports/filters-sorting.md)).
- `allowPublicAccess` enables unauthenticated access — requires both the page and the report to be published.

### Row Placement — Field-Count Rule

Before placing an embedded `<report>` inside a panel, inspect the linked report/view's column count and decide its row layout:

| Column count of the embedded report | Row placement |
|---|---|
| **≤ 6 columns** (narrow report) | MAY share a row with other elements (`width` < 100%) |
| **> 6 columns** (wide report) | MUST occupy its **own dedicated row** at `width = '100%'` |

> ⚠️ **Why**: A wide report squeezed into a partial-width column produces an inner horizontal scrollbar — the UI looks broken. Placing wide reports in their own full-width row keeps the layout clean.

Apply the same logic when placing **multiple** embedded reports on a page: only group reports side-by-side in the same `<pr>` row when each is narrow (≤ 6 columns). Otherwise, give each its own row.
