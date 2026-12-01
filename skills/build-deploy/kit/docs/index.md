# Zoho Creator DS Structure -- Overview

## What is a DS File?

A DS (Deluge Script) file is a single declarative artifact that defines an entire Zoho Creator application -- its data model, UI, business logic, permissions, schedules, and device-specific configuration.

A single `form` block in a DS file simultaneously creates:
- A database table (columns matching the fields)
- A CRUD UI (auto-rendered from the field definitions)
- REST API endpoints (auto-generated for the form)
- Validation and event hooks (via Deluge scripts)

## Top-Level Application Structure

```
application "<AppName>" {

    // --- App-level attributes (all optional) ---
    date format = "<format>"
    time zone = "<timezone>"
    time format = "<format>"
    allow html = true|false
    feature property = <digit>

    // --- Component blocks (one or more, in any order) ---

    forms        { ... }      // Data model + CRUD UI
    reports      { ... }      // Views and reports over form data
    pages        { ... }      // Custom pages (ZML / Deluge)
    chats        { ... }      // AI-powered chat agents over application data
    functions    { ... }      // Reusable Deluge functions
    schedules    { ... }      // Scheduled jobs
    customize    { ... }      // Theme, layout, CSS
    share_settings { ... }    // Profiles, roles, sharing rules
    connectors   { ... }      // External connectors
    connections  { ... }      // Connection instances
    custom api   { ... }      // Custom HTTP API endpoints backed by Deluge functions
    datasources  { ... }      // External data sources
    Portal       { ... }      // Customer portal for external user access
    variables    { ... }      // App-level variables
    workflow     { ... }      // App-level workflows / approval processes
    web|phone|tablet { ... }  // Device-specific configuration
    contextual_messages { ... } // Contextual help messages
    presets      { ... }      // Panel presets
    reports configuration { ... }  // Report config (version + key)
}
```

## Component Capabilities

### Forms and Fields

A form defines a database table with CRUD UI. Each field becomes a column. Forms documentation is hierarchical -- start with the summary files, then MUST ReadDoc the detail sub-pages for any field types or features you use:

- [forms/fields](forms/fields.md) -- **Start here for fields.** All field types, critical rules, type reference table. The summary alone is NOT enough for complex types -- you MUST ReadDoc the linked detail sub-pages (e.g. `fields/lookup`, `fields/name`, `fields/address`, `fields/formula_autonumber`) before writing any file that uses them.
- [forms/forms](forms/forms.md) -- Form-level structure: wrapper, title, properties, actions, blueprint, restrictions, geofencing. MUST ReadDoc detail sub-pages under `forms/forms/` before using those features.
- [forms/integration_components](forms/integration_components.md) -- Integration components: Integration Form (datasource-backed), Integration Field (lookup), and Integration Report
- [forms/AI_fields](forms/AI_fields.md) -- AI / Zia field properties
- [forms/stateless_forms](forms/stateless_forms.md) -- Stateless (DB-less) forms with inline edit patterns
- [forms/chat-agent](forms/chat-agent.md) -- Chat Agent DS syntax (AI-powered natural language assistant over application data)
- [forms/record-templates](forms/record-templates.md) -- Record Templates (structured document layouts — invoices, certificates, etc. — generated from form records)
- [forms/record-template-schema](forms/record-template-schema.md) -- **MUST ReadDoc when writing a record template JSON.** Full JSON schema for the `content = { ... }` layout: element types, columns, images array, ID conventions

Key field modifiers: `must have` (required), `unique` (unique constraint).

### Views and Reports

Views display form data in different layouts. Do NOT default to plain list views for everything -- choose the report type that best fits the data.

| Type | When to use |
|------|-------------|
| `list` | Standard tabular view. Use for master data and general-purpose browsing. |
| `pivot chart` | Visual analytics on numeric or categorical data (e.g. attendance distribution, fee collection trends). |
| `pivot table` | Grouped aggregation (e.g. marks by exam, fees by academic year). Use `group by` and `display = total, average, min, max` on numeric columns. |
| `spreadsheet` | Data-entry-heavy views where inline editing is important. |
| `kanban` | When the form has a stage/status picklist managed by a blueprint. |
| `calendar` | When the form has date/date-time fields for schedules or events. Set `start date`, `end date`, and `display field` in options. |
| `timeline` | Chronological timeline display of events or activities based on date fields. |
| `map` | When the form has location/address fields and geographic visualization is useful. |

**Best practices:**

- Every form should have at least one default list view PLUS additional views suited to its data.
- Name a form's default list view `All <plural form name>`, as Creator does: form `Patient` gets report `All_Patients` with `displayName = "All Patients"`. Never name it only the plural (`Patients`): in the menu it reads the same as the form. Other views keep names that say what they show (`Appointment Calendar`, `My Appointments`).
- Use `group by` on reports where grouping adds clarity (e.g. marks grouped by exam, attendance grouped by class).
- Use aggregate columns (`display = total, average, min, max`) on numeric fields in list and pivot table views.
- Use `sort by` to set a meaningful default sort order (e.g. dates descending, names ascending).
- Use `conditional formatting` to highlight important states (e.g. overdue fees, absent students).
- Use `custom actions` on reports where bulk or per-record actions are useful.
- Use `relatedgroups` on detail-oriented reports to show related data.

Views support: column definitions, filters, sorting, grouping, permissions, custom actions, conditional formatting, quickview (record preview), and detailview (full record layout). See [reports/index](reports/index.md) for full syntax.

Reports are grouping wrappers that bundle views under a single navigation entry.

### Workflows and Actions

Workflows are Deluge scripts triggered by events. They live inside a top-level `workflow { }` block. Workflow documentation is split across multiple files in the `workflows/` folder. **MUST ReadDoc the specific workflow type page before writing any workflow file:**

- [workflows/index](workflows/index.md) -- Documentation index and quick reference
- [workflows/overview](workflows/overview.md) -- MUST ReadDoc for top-level `workflow { }` and `functions { }` container syntax
- [workflows/formWorkflows](workflows/formWorkflows.md) -- MUST ReadDoc for form-event workflows (also covers schedule/date-based workflows in §5)
- [workflows/approval](workflows/approval.md) -- MUST ReadDoc for approval process workflows
- [workflows/blueprint](workflows/blueprint.md) -- MUST ReadDoc for blueprint state-machine workflows
- [workflows/batch_workflow](workflows/batch_workflow.md) -- MUST ReadDoc for batch/bulk-processing workflows
- [workflows/payment](workflows/payment.md) -- MUST ReadDoc for payment-event workflows
- [workflows/functions](workflows/functions.md) -- MUST ReadDoc for custom functions
- [workflows/tasks](workflows/tasks.md) -- MUST ReadDoc for task/action macros (sendmail, invokeurl, etc.)


### Blueprints

If the user's description implies a stage-based process (approval flows, status tracking, ticket lifecycle), include blueprints.

- Form-level: add a `blueprint components` block inside the form to define the stage field and its values.
- Workflow-level: define `start`, `stages`, and `transitions` blocks inside a workflow to model the lifecycle.
- See [workflows/blueprint](workflows/blueprint.md) for full syntax and examples.

### Pages and HTML Snippets

Custom pages built with ZML (Zoho Markup Language). Support panels, embedded reports, forms, charts, boards, HTML snippets, ZML snippets, widgets, buttons, text, images, search bars, and notes. Pages can accept typed parameters, include onload scripts, and define device-specific layouts for phone/tablet.

Pages documentation is split across multiple files in the `page/` folder. **MUST ReadDoc the specific feature page before writing any page that uses that feature:**

- [page/index](page/index.md) -- Complete page documentation index, feature catalog, architecture diagram, and DS output quick reference
- [page/panel](page/panel.md) -- MUST ReadDoc for panel layout containers with grid system (`<pr>`/`<pc>`)
- [page/board](page/board.md) -- MUST ReadDoc for board data views (`grid`, `carousel`)
- [page/chart](page/chart.md) -- MUST ReadDoc for data visualization (Pie, Donut, Column, Bar, Line, Area, Funnel, etc.)
- [page/zmlSnippet](page/zmlSnippet.md) -- MUST ReadDoc for ZML markup with embedded Deluge logic
- [page/htmlSnippet](page/htmlSnippet.md) -- MUST ReadDoc for raw HTML/CSS/JS with inline Deluge scripting
- [library/widgets](library/widgets.md) -- MUST ReadDoc for custom embedded widgets
- [library/widgetjsapi](library/widgetjsapi.md) -- MUST ReadDoc before writing widget JS (Zoho Creator JS API v2: data/meta/util calls, search criteria)
- [page/embeddedReport](page/embeddedReport.md) -- MUST ReadDoc for embedded reports/views
- [page/embeddedForm](page/embeddedForm.md) -- MUST ReadDoc for embedded forms
- [page/searchBar](page/searchBar.md) -- MUST ReadDoc for search bar widgets
- [page/text](page/text.md) -- MUST ReadDoc for text elements
- [page/image](page/image.md) -- MUST ReadDoc for image/icon elements
- [page/button](page/button.md) -- MUST ReadDoc for buttons
- [page/pageParameters](page/pageParameters.md) -- MUST ReadDoc for typed input parameters
- [page/pageOnloadScripts](page/pageOnloadScripts.md) -- MUST ReadDoc for onload scripts
- [page/pageVariables](page/pageVariables.md) -- MUST ReadDoc for variable bindings
- [page/panelPresets](page/panelPresets.md) -- MUST ReadDoc for reusable panel presets
- [page/multiDeviceLayouts](page/multiDeviceLayouts.md) -- MUST ReadDoc for phone/tablet layouts
- [page/dsOutputStructure](page/dsOutputStructure.md) -- MUST ReadDoc for complete DS syntax reference

**Key guidelines:**

- When creating pages with embedded Deluge logic that need **custom HTML/CSS/JS**, use HTML snippets (`<dsp>`) — see [page/htmlSnippet](page/htmlSnippet.md).
- When creating pages with embedded Deluge logic that need **ZML layout**, use ZML snippets (`<dspZml>`) — see [page/zmlSnippet](page/zmlSnippet.md).
- For board data views (leaderboards, grids, carousels), use the `<board>` element (NOT `<report>`) — see [page/board](page/board.md).
- [page/htmlSnippet](page/htmlSnippet.md) also carries the escaping rules and a complete worked example; [page/zmlSnippet](page/zmlSnippet.md) carries the full ZML page syntax.

### Permissions

`share_settings` block defines profiles (field-level access), roles (hierarchy), and sharing rules (record visibility). Permissions documentation is split across multiple files in the `permissions/` folder:

- [permissions/index](permissions/index.md) -- Overview, structure, mandatory profiles, sharing rules
- [permissions/profiles](permissions/profiles.md) -- MUST ReadDoc before writing profile permission files
- [permissions/roles](permissions/roles.md) -- MUST ReadDoc before writing roles

### Device Configuration

`web`, `phone`, `tablet` blocks define per-device navigation menus, section groupings, form layouts, and report quickview/detailview configurations. Device configuration docs are split across multiple files in the `devices/` folder:

- [devices/index](devices/index.md) -- Overview, block structure, feature comparison across devices
- [devices/devices](devices/devices.md) -- MUST ReadDoc before writing any device config block
- [devices/details/web_customize](devices/details/web_customize.md) -- web-specific customize detail
- [devices/details/web_themes](devices/details/web_themes.md) -- MUST ReadDoc before choosing a web theme
- [devices/details/mobile_customize](devices/details/mobile_customize.md) -- phone and tablet customize detail (one file covers both)
- [devices/menu](devices/menu.md), [devices/deviceReports](devices/deviceReports.md) -- menus and per-report device layouts

Every device menu must include a section with `type = shared_user_report_section`. The menu's section/item order and grouping is what the customer navigates; theme is only the visual layer -- choose the theme based on the app's components, requirements, and permission model, then arrange the menu to fit it.

**Icon selection**: Every `icon` property in the menu must use a valid icon name. Read [icons/index](icons/index.md) to browse categories, then read only the relevant ones.

---

## Syntax Conventions

| Symbol | Usage | Example |
|--------|-------|---------|
| `{ }` (flower braces) | Block delimiters for major components | `form "Contacts" { ... }` |
| `( )` (parentheses) | Field property delimiters, function params | `"Name" ( type = name )` |
| `[ ]` (square braces) | List values, display format | `displayformat = [ ... ]` |
| `=` | Attribute assignment | `displayname = "My Form"` |
| `:` | Alternative assignment (tasks, payments, permissions) | `type : paypal`, `Chat:true` |
| `as "<name>"` | Rename / display name alias | `field1 as "Renamed Field"` |
| `must have` | Required field modifier | `must have "Email" ( ... )` |
| `unique` | Unique constraint modifier | `unique "Code" ( ... )` |
| `delete` | Marks component for deletion | `delete "OldField" ( ... )` |
| `on <event>` | Event handler | `on add { ... }` |
| `,` | Parameter separator in lists | `values = { "A", "B", "C" }` |
| `.` | Dot notation for field references | `FormName.FieldName` |

## Component Name Rules

A component name (used for applications, forms, fields, views, etc.) can be:
- An identifier (unquoted alphanumeric name): `Contacts`
- A quoted constant (string literal): `"Contact Details"`

## Attribute Pattern

Most attributes follow one of these patterns:

```
// Simple assignment
<key> = <value>

// Multi-word key
field alignment = left|right|top|bottom

// Boolean
allow html = true
hide = false
captcha = true
```

**Display name variations:** The display name attribute has different casing depending on context:
- Forms and fields: `displayname = "<name>"` (lowercase, no space)
- Views/reports: `displayName = "<name>"` (camelCase)
- Alternate keyword: `display_name` in some grammar rules (treated as multi-word attribute)

## File Organization

| Document | Covers |
|----------|--------|
| [forms/](forms/index.md) | Forms and fields. Start with forms/fields.md (all field types) and forms/forms.md (form structure). Detail pages under forms/fields/ and forms/forms/. |
| [reports/](reports/index.md) | Views (list, pivot chart, pivot table, spreadsheet, kanban, calendar, timeline, map), reports, quickview, detailview |
| [workflows/](workflows/index.md) | Form workflows, schedule, approval, blueprint, batch, payment workflows, custom functions, action tasks |
| [workflows/blueprint](workflows/blueprint.md) | Stage-based process workflows (state machines) |
| [permissions/](permissions/index.md) | Share settings, profiles, roles, sharing rules |
| [workflows/functions](workflows/functions.md) | User-defined functions, service handlers |
| [page/](page/index.md) | NewPage DS structure: panels, boards, charts, ZML/HTML snippets, widgets, embedded reports/forms, search bars, text, images, buttons, page parameters, onload scripts, variables, presets, multi-device layouts |
| [page/zmlSnippet](page/zmlSnippet.md) | ZML page content, elements (panel, chart, report, form, etc.) |
| [customization.md](customization.md) | Theme, layout, CSS, app-level customization |
| [devices/](devices/index.md) | Device config for web, phone, tablet (forms, reports, menu, customize per device) |
| [icons/](icons/index.md) | Icon catalog for menu items -- browse categories, then pick icons by description |
| [connections/](connections/index.md) | Connections (Zoho-managed + custom connectors), datasources. Start with the index, then read the detail pages. |
| [custom_api/custom-api](custom_api/custom-api.md) | Custom API DS -- defining HTTP endpoints backed by Deluge functions (method, auth, scope, status codes, actions). MUST ReadDoc before writing any `custom api { }` block. |
| [customer_portal/customer_portal](customer_portal/customer_portal.md) | Customer Portal DS -- external user portal (URL, auth, MFA, scope, email templates, portal pages, Google Analytics, branding). MUST ReadDoc before writing any `Portal { }` block. |
| [misc.md](misc.md) | Variables, contextual messages, presets |

### Tips & Tricks (curated KB)

Seven curated tips files distilled from real customer-support cases. They override the formal docs where platform behaviour differs from what the docs imply. Always read alongside the matching area index.

| Tips doc | Covers |
|----------|--------|
| [forms/tips](forms/tips.md) | Form-builder features over code, subform/lookup limits, dropdown scripts, validation patterns, reserved-word linknames |
| [reports/tips](reports/tips.md) | 10k-record search filters, lazy-loading, image-URL helper for templates |
| [page/tips](page/tips/index.md) | A4 template, page breaks, repeated header/footer, alert-page workaround, multi-carousel function; also search, tabs, tab styles, dashboard headers, iframe targets |
| [permissions/tips](permissions/tips.md) | Login-user validation, template/PDF role checks, button-visibility, audit logs |
| [deluge/tips/patternsTips](deluge/tips/patternsTips.md) | Null/empty guards, 200-record range fetch, fetch-once-reuse, maps over many vars, 40-second wall, try/catch on invokeUrl, reusable snippets (email/phone regex, CSV export, date list, number-to-word) |
| [deluge/tips/integrationsTips](deluge/tips/integrationsTips.md) | Connections vs hardcoded auth, Microsoft Graph mail, undocumented Inventory endpoints, Twilio WhatsApp, multi-file zip + upload |
| [miscTips](miscTips.md) | Prod/Dev execution-statement caps, getJSON date-string requirement, iOS browser image-capture, 40-second termination, custom-PDF filename charset, compress limits, SVG-in-sendmail breakage |

### Deluge Scripting Reference

For writing Deluge code inside workflows, functions, and blueprint transitions, use `read_documentation` with doc_name `deluge/index` to browse the full Deluge scripting documentation (751 pages). Key areas:

| Deluge doc path | Covers |
|-----------------|--------|
| [deluge/index](deluge/index.md) | Top-level index of all Deluge categories |
| [deluge/built-in-functions](deluge/built-in-functions/index.md) | Text, numbers, date-time, lists, maps, collections, and common-function helpers |
| [deluge/core-language](deluge/core-language/index.md) | Datatypes, operators, statements, control flow, variables |
| [deluge/data-access](deluge/data-access/index.md) | Creator record operations (fetch, add/update/delete, iterate, aggregate; access form fields; subform utilities) |
| [deluge/creator-blueprint-tasks](deluge/creator-blueprint-tasks/index.md) | Blueprint attributes, change stage, and execute transition |
| [deluge/user-permissions](deluge/user-permissions/index.md) | App-user and portal-user permissions, profiles, roles, and admin lookups |
| [deluge/ui-functions](deluge/ui-functions/index.md) | Client-side form actions — alert, focus, hide/show, enable/disable, reload, openUrl, selection helpers |
| [deluge/webhook](deluge/webhook/index.md) | invokeUrl, invokeAPI, invokeAction (connector-action calls), getUrl, postUrl, webhooks |
| [deluge/xml-and-json](deluge/xml-and-json/index.md) | XPath extraction, JSON/MAP-to-XML conversion, XML-to-list parsing, getJSON value lookup, JSON-array-to-list conversion |
| [deluge/Integrations](deluge/Integrations/index.md) | CRM, Books, Cliq, Mail, Sign, Writer, and other product integrations |
