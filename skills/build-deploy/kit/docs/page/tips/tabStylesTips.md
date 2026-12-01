# Form-Driven Nav Tabs Pattern

A reusable pattern for building a **dashboard tab bar from a stateless form**, where each tab is a radio choice and the selection drives an embedded report/view next to it. Supports two visual styles: **underline-model** and **background-model**.

> Differs from [tabsTips.md](tabsTips.md):
> - **tabsTips.md** — each tab loads a separate Creator **page** into an embed slot via `#Page:<x>?zc_LoadIn=embed-<divName>`. Navigation = URL fragment change.
> - **formNavTabsTips.md (this file)** — single host page; tabs are radio choices on an embedded **stateless form**. The form's `onUserInput` workflow updates a single `<div elName='zc-component'>` slot with a new view link name.

## When to use

- Multi-section dashboards/reports where the section list is small (~3-7 tabs) and uniform in shape.
- You want one **single** scroll/page context (no page navigation, no iframe).
- You want polished interaction: an animated indicator (underline that slides) or a filled pill (background).

## Architecture (3 pieces)

1. **Stateless form `DashNav`** — has a single radio field whose values are the tab labels (e.g. *Documents*, *Stock*, *Reports*, …). Each form is created once per dashboard.
2. **Host page** — embeds the form (rendered as the tab bar) + an empty report/view slot below it.
3. **Style injector** — three Deluge string functions in the app (`styles.getFormStyles`, `styles.getReportStyles`, `styles.getModifiedHeaderStyles`) return `<style>` blocks. These keep the bulky CSS out of the page itself and let multiple dashboards reuse the same theme.

## Structure

```html
<%= thisapp.styles.getFormStyles("3") %>           <!-- "3" = number of tabs -->
<%= thisapp.styles.getReportStyles() %>
<%= thisapp.styles.getModifiedHeaderStyles() %>

<style>
    :root {
        --page-tab-size: 5;
        --nav-bar-height: 49px;
        --nav-bg-clr: #F8F8F8;
        --nav-border-clr: #EFF0F6;
        --report-btn-bg-clr: white;
        --report-btn-clr: black;
        --report-tr-height: 63px;
        /* ...more theme tokens... */
    }

    /* Stretch Creator's nested containers so the host fills the viewport */
    div#zppagesLive,
    div#elementsContainer,
    .Layout.elemContainment,
    div#row_1,
    .zc-pb-formreport-placeholder { height: 100% !important; }

    .container-outerwrapper {
        background: white;
        height: 100%;
        width: 100%;
        overflow: auto;
        padding: 20px;
        box-sizing: border-box;
    }
    #splash-screen { display: none; }
</style>

<div class="container-outerwrapper">

    <!-- 1. Tab bar = stateless form rendered with the .navigation .underline-model classes -->
    <div elName='zc-component'
         class="dashboard-nav navigation underline-model"
         formLinkName='DashNav'
         params='zc_Header=false&zc_Focus=false&Page_Name=Documents'>
    </div>

    <!-- 2. Embed slot driven by the form's onUserInput workflow -->
    <div elName='zc-component'
         class="custom-report"
         name='DashStock'
         viewLinkName=''
         params=''>
    </div>
</div>
```

## Key parts

### 1. Style injector — `styles.getFormStyles(tab)`

This Deluge function returns a `<style>` block that transforms a Creator radio field into a tab bar. It takes the number of tabs as a string ("3", "4", …) so it can compute `--tab-size` for the CSS:

```deluge
string styles.getFormStyles(string tab)
{
    tablengthlist  = "".leftPad(10).toList("");
    navigtionSytle = "";
    for each index ind in tablengthlist {
        indexValue        = ind + 1;
        childNumberValue  = 3 * indexValue + 2;
        navigtionSytle    = navigtionSytle +
            ".navigation .form-group .form-field div[type=\"radio\"]"
            + ":has(.choice-table-cell:nth-of-type(" + childNumberValue + ") span input:checked)::after "
            + "{ left: calc((var(--label-width) * " + indexValue + ") + calc(var(--label-width) / 2)); }";
    }
    return "<style>...big CSS string...</style>" + navigtionSytle + "...trailing CSS...</style>";
}
```

Why a function: the indicator position has to be hardcoded per tab index (`:nth-of-type(N)`), so the loop generates one CSS rule per tab.

### 2. Style variants — two ways to highlight the active tab

| Variant class | Visual treatment | Use when |
|---|---|---|
| `underline-model` | An animated horizontal bar slides under the active tab (`::after` pseudo-element with `transition: 300ms linear`). | Slim, modern dashboards. Minimal vertical real-estate. |
| `background-model` | The active tab is filled with the theme color as a pill (`::after` covers the full label width). | Bold, button-like nav. Better discoverability. |

Apply by adding the class to the wrapper div:

```html
<div elName='zc-component' class="dashboard-nav navigation underline-model" ...>
<div elName='zc-component' class="dashboard-nav navigation background-model" ...>
```

The CSS for both lives in `getFormStyles()` — only the toggle class on the wrapper changes.

### 3. Theme tokens (CSS custom properties)

Centralize colors / sizes at `:root` so the same dashboard can be reskinned without touching the form HTML:

| Token | Used by |
|---|---|
| `--nav-bar-height` | underline-model tab bar height |
| `--background-nav-bar-height` | background-model tab bar height |
| `--nav-bg-clr` | tab bar background |
| `--nav-border-clr` | tab bar border |
| `--theme_brand_color` | active-tab color (underline / background fill). Read from Creator theme. |
| `--report-bg-clr`, `--header-bg-clr`, `--panel-bg-clr` | report styling |
| `--report-tr-height` | row height in the embedded report |
| `--report-header-height`, `--custom-report-header-height` | report header height |
| `--background-model-label-checked-clr` | active label color for the filled style |

### 4. Embed slot

```html
<div elName='zc-component'
     class="custom-report"
     name='DashStock'
     viewLinkName=''
     params=''>
</div>
```

- `name='DashStock'` — referenced by the form's `onUserInput` workflow when it calls `openUrl("#View:<v>?zc_LoadIn=embed-DashStock", "same window")`.
- `viewLinkName=''` — starts empty; the workflow assigns it on every tab change.
- The same slot is reused for every tab — no need to maintain N hidden slots.

### 5. Form workflow (DashNav.Tab onUserInput)

In the `DashNav` stateless form, attach an `onUserInput` script to the radio field that maps the chosen label → view link name and loads it into the slot:

```deluge
if (input.Tab == "Documents") {
    openUrl("#View:All_Documents?zc_LoadIn=embed-DashStock", "same window");
} else if (input.Tab == "Stock") {
    openUrl("#View:Stock_Report?zc_LoadIn=embed-DashStock", "same window");
}
// ... one branch per tab
```

(Use a `Map` for cleaner code when the tab list is long.)

### 6. Report-style injector — `styles.getReportStyles()`

Returns the CSS that restyles the embedded report (`.zc-reporttype-list`, `.handsontable`, headers, group rows, popups, etc.) to match the dashboard theme. Include this once per host page that embeds a report.

### 7. Header-style injector — `styles.getModifiedHeaderStyles()`

Re-positions the embedded report's header / option buttons so they overlap the tab bar (header is absolutely positioned on the right side of the tab strip). Use this when the design calls for a single combined header row instead of two stacked headers.

## Reuse checklist

1. **Build the `DashNav` form** — one stateless form per dashboard, with a single radio field. Values = tab labels. No DB persistence (`store data in zc = false`).
2. **Write the form's `onUserInput` script** — branch on the input value and call `openUrl("#View:<view>?zc_LoadIn=embed-<slotName>", "same window")`.
3. **Call `getFormStyles(<tabCount>)`** with the number of tabs in your form. Choose the style variant: add `underline-model` **or** `background-model` to the wrapper div.
4. **Embed the form** as the tab bar — `formLinkName='<YourForm>'`, `params='zc_Header=false&zc_Focus=false'`.
5. **Embed an empty view slot** below — `name='<slotName>'`, `viewLinkName=''`, matching the slot name used in the workflow.
6. **Include `getReportStyles()` and `getModifiedHeaderStyles()`** if the slot contains a list report — they handle the report header overlap and row/cell typography.
7. **Tune `:root` tokens** for your brand colors, row height, and tab bar height.

## Notes

- The CSS uses `:has()` for active-state detection on radios. The `getFormStyles()` function emits a `@supports not selector(:has(*))` fallback that uses a pseudo-element on the input's sibling label — so the pattern degrades gracefully on older browsers.
- The `Search_Bar-group` is hidden by default (`display: none !important;`) — uncomment the search-bar block in `getFormStyles()` if you want a tab-bar-inline search field.
- The pattern relies on Creator's stateless form being rendered inside the host page — make sure the form has `store data in zc = false` and its single radio field has `values = {"Tab1", "Tab2", ...}` matching exactly the labels the workflow expects.
- The padding-zeroing rules (`.Layout.elemContainment { padding: 0 !important; }`) are necessary because Creator adds default padding around embedded components — without these, the tab bar gets pushed away from the report below.
