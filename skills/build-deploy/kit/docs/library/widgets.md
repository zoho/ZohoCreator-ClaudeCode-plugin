# Widgets — Custom Embedded Widgets

Widgets embed custom-built or third-party UI components into pages. Each widget is a ZET project folder under `library/widgets/` — NOT a single `.ds` file. Widgets are referenced **inline** in page ZML by `linkName`; they do NOT use `<file name:.../>` references like embedded reports.

**ZML Element:** `<widgets>`

---

## Folder Structure

```
library/
└── widgets/
    ├── StarRating/                              ← Widget folder (folder name = linkName)
    │   ├── plugin-manifest.json                 ← Widget manifest
    │   └── app/
    │       ├── widget.html                      ← Widget entry point
    │       └── css/
    │           └── widget.css                   ← Widget styles
    └── Timer/
        ├── plugin-manifest.json
        └── app/
            ├── widget.html
            └── css/
                └── widget.css

pages/
└── My_Dashboard/
    ├── My_Dashboard.zml                         ← References widgets inline by linkName
    └── content/                                 ← Reports, panels, snippets — NOT widgets
```

### Key Rules

- Widget folder name = `linkName` value (e.g., folder `StarRating` → `linkName='starrating'`)
- Widgets live under `library/widgets/<WidgetName>/` — **NOT** inside `pages/.../content/`
- Each widget folder must contain `plugin-manifest.json` at root and `widget.html` inside `app/`; `css/widget.css` is optional but conventional
- JS API v2 task reference (data/meta/util calls, page parameters): [widgetjsapi.md](./widgetjsapi.md)
- In the VS Code extension, use the `CreateWidget` tool — never `Write` — to scaffold a new widget (checks Node.js + ZET prerequisites first). In the `zohocreator` CLI / agent-plugin flow there is no such tool: write exactly the three files below (`plugin-manifest.json`, `app/widget.html`, `app/css/widget.css`) under `library/widgets/<WidgetName>/`, with the v2 SDK and no `init()`. `zohocreator pack` does NOT include widgets — it writes one text `.ds` file, which cannot hold a binary widget zip, and only prints a warning per widget folder. Widgets are built by `zohocreator zdsbundle <app-dir>` and by `zohocreator create-app <app-dir>` when creating a NEW app: both run `zet pack` on each `library/widgets/<WidgetName>/` and put the zip plus `widgetMeta.json` in the `.zds` (pass `--yes` to allow installing ZET if it is missing). Run `zet validate` in the widget folder first. `zohocreator update-app <app-dir> --only <changed paths>` sends a widget too: when a file under `library/widgets/<WidgetName>/` is in `--only`, it repacks that whole widget with `zet pack` and sends it (pass `--yes` the same way)

---

## Required Files per Widget

| File | Purpose |
|------|---------|
| `plugin-manifest.json` | Widget metadata — service type, CSP domains, config fields |
| `app/widget.html` | Widget entry point; must load the JS API v2 SDK (no `init()` call) |
| `app/css/widget.css` | Widget styles (optional but conventional) |

### plugin-manifest.json

```json
{
  "service": "CREATOR",
  "name": "WidgetName",
  "type": "applications",
  "cspDomains": {
    "connect-src": []
  }
}
```

### app/widget.html

Must include the Zoho Creator Widget SDK **v2** (`version/2.0`). Do NOT call `ZOHO.CREATOR.init()` (v1 only):

```html
<!DOCTYPE html>
<html lang="en" dir="ltr">
<head>
    <meta charset="utf-8">
    <title>Star Rating</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.15.3/css/all.min.css"/>
    <link rel="stylesheet" href="css/widget.css"/>
</head>
<body>
    <!-- Widget content here -->
    <script src="https://static.zohocdn.com/creator/widgets/version/2.0/widgetsdk-min.js"></script>
    <script>
        // JS API v2: no ZOHO.CREATOR.init() needed.
        ZOHO.CREATOR.UTIL.getInitParams().then(function(data) {
            // Widget logic using Zoho Creator APIs
        });
    </script>
</body>
</html>
```

**Fetching records:** `ZOHO.CREATOR.DATA.getRecords` (and `PUBLISH.getRecords`) **fails with HTTP 400 and code `9220`, `9280` or `9290` when no records exist**. That is a normal empty state, not a failure: catch it, treat `9220`, `9280` and `9290` (only those) as `[]`, and show an empty state. See [library/widgetjsapi](widgetjsapi.md) (DATA.getRecords) for the helper.

### app/css/widget.css

```css
@import url('https://fonts.googleapis.com/css?family=Poppins:400,500,600,700&display=swap');
* {
  margin: 0;
  padding: 0;
  box-sizing: border-box;
  font-family: 'Poppins', sans-serif;
}
/* ... widget-specific styles ... */
```

---

## ZML Syntax

```xml
<widgets elementName="StarRating" importedTemplate="false" heightType="auto" linkName="starrating" bgColor="#FFFFFF" />
```

Each widget is placed inside its own `<row>/<column>` block within the page `<layout>`:

```xml
<layout>
  <row>
    <column width='100%'>
      <widgets elementName='StarRating' importedTemplate='false' heightType='auto' linkName='starrating' bgColor='#FFFFFF' />
    </column>
  </row>
</layout>
```

### Page DS — Widget alongside an Embedded Report

Widgets stay inline in the ZML; reports use `<file name:.../>` references:

```xml
<page linkname = "Office_Summary_Dashboard" displayname = "Office Summary Dashboard"/>
<content>
<zml>
  <layout>
    <row>
      <column width='100%'>
        <widgets elementName='StarRating' importedTemplate='false' heightType='auto' linkName='starrating' bgColor='#FFFFFF' />
      </column>
    </row>
    <row>
      <column width='100%'>
        <file name:Overdue_Summary.zml/>
      </column>
    </row>
  </layout>
</zml>
</content>
```

### Widget with Custom Height and Title

```xml
<widgets elementName="StarRating" importedTemplate="false" heightType="custom" heightValue="150px"
         linkName="starrating" bgColor="#FFFFFF"
         title="Customer Rating" titleSize="16px" titleColor="#333333"
         boldTitle="true" italicTitle="false" titleFontFamily="Roboto" />
```

### Multiple Widgets

```xml
<layout>
  <row>
    <column width='50%'>
      <widgets elementName='Timer' importedTemplate='false' heightType='auto' linkName='timer' bgColor='#FFFFFF' />
    </column>
    <column width='50%'>
      <widgets elementName='Treemap' importedTemplate='false' heightType='auto' linkName='tree_map' bgColor='#FFFFFF' />
    </column>
  </row>
</layout>
```

---

## ZML Attributes

| Attribute          | Type    | Required | Description |
|--------------------|---------|----------|-------------|
| `elementName`      | String  | Yes      | Meaningful display name for the widget (e.g., `StarRating`, `Timer`) |
| `linkName`         | String  | Yes      | Widget link name — matches the folder name under `library/widgets/` (lowercased) |
| `importedTemplate` | String  | No       | `true`/`false`; default `false` |
| `heightType`       | String  | No       | `auto` — adjusts to content; `custom` — fixed height via `heightValue` |
| `heightValue`      | String  | No       | Fixed height (e.g., `150px`). Mandatory when `heightType='custom'` |
| `bgColor`          | String  | No       | Background color as hex (e.g., `#FFFFFF`) |
| `config`           | String  | No       | JSON configuration string passed to the widget |
| `title`            | String  | No       | Title text displayed above the widget |
| `titleSize`        | String  | No       | Font size of the title (e.g., `14px`) |
| `italicTitle`      | Boolean | No       | Render title in italic. Default: `false` |
| `boldTitle`        | Boolean | No       | Render title in bold. Default: `false` |
| `titleColor`       | String  | No       | Title text color (e.g., `#000000`) |
| `titleFontFamily`  | String  | No       | Title font family (e.g., `Arial`, `Roboto`) |

---

## Pack / ZIP Layout

At pack time, widget folders from `library/widgets/` are included in the `.zds` ZIP under `Library/Widgets/<WidgetName>/…` (all files included). Creator resolves widget references by `linkName` from that path.

---

## DS Content Processing

| Processing Step | Result |
|-----------------|--------|
| String escaping | Quotes and special characters escaped for DS embedding |
| Variable conversion | Variable references inside widget config converted to portable link names |
