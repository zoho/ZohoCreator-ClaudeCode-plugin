# Dashboard Greeting Header Pattern

A reusable pattern for a **dashboard page** with:
- A greeting header (`Hello <UserName>`) on the left,
- A filter form rendered as a styled dropdown picker on the right,
- A decorative gradient + concentric-circles SVG background on the header band,
- A single embedded view below that re-renders based on the filter selection.

> Related patterns:
> - [searchTips.md](searchTips.md) — product-search navbar with full search form + action icons. Use that for catalog/search UIs.
> - [tabsTips.md](tabsTips.md), [tabStylesTips.md](tabStylesTips.md) — tab-based navigation between sections.
> - This file is for the **single-filter dashboard** case: one greeting bar + one filter + one view.

## When to use

- A landing dashboard for an internal app — a single role-aware greeting plus one filter (e.g. by date range, by region, by status) that drives the embedded report below.
- You want a polished branded look (gradient + decorative shape pattern) without uploading background images.
- You want the dashboard to gracefully handle an **empty / no-data** state (different layout when there are no records).

## Structure

```html
<%{
    // 1. Optional pre-flight: count data, pick branch
    getStudent  = Add_Market[ID != 0];
    paperCount  = getStudent.count(ID);

    // 2. User greeting fallback chain (Employees = your app's own user/staff table, if any)
    user = Employees[Email == zoho.loginuserid].Name;
    if (user == "" || user == null) {
        user = zoho.loginuser;
    }
%>

<style>
    /* Fill container chain so the dashboard takes the full viewport */
    div#zppagesLive,
    div#elementsContainer,
    .Layout.elemContainment,
    div#row_1,
    .zc-pb-formreport-placeholder { height: 100% !important; padding: 0 !important; }

    .main-container-div {
        width: 100%;
        height: 100%;
        box-sizing: border-box;
        background: #F0F0F0;
        position: relative;
    }

    <% if (paperCount != 0) { %>
        /* Conditional layout: padding only when there's data to show */
        .main-container-div { height: 100% !important; padding: 10px; box-sizing: border-box; }
    <% } %>

    /* 3. Decorative header band */
    .header {
        height: 80px;
        border-radius: 8px;
        padding: 15px;
        display: flex;
        align-items: center;
        justify-content: space-between;
        gap: 12px;
        position: relative;
        background-image: url("data:image/svg+xml,%3Csvg...gradient + concentric circles...%3E%3C/svg%3E");
        background-size: cover;
        box-sizing: border-box;
    }
    .header .title { color: white; font-weight: 600; font-size: 16px; flex: 1; }

    /* 4. Filter form rendered as a single pill-dropdown */
    .search-dashboard { width: 235px; z-index: 3; padding-top: 10px; }
    .search-dashboard .zc-footer-wrapper { display: none; }
    .search-dashboard .form-group > label { display: none; }
    .search-dashboard .form-action.formbutton input { margin: unset; }
    .search-dashboard form[name="Dashboard_Filter"] .select2-container > a {
        height: 35px !important;
        min-height: 35px !important;
    }
    /* ...more select2 / form-table overrides to compress the form down to a single picker... */
</style>

<div class="main-container-div" style="overflow:hidden;">

    <!-- Header band: greeting + filter -->
    <div class="header">
        <div class="title">Hello <%= user %></div>
        <div class="search-dashboard"
             elName='zc-component'
             formLinkName='Dashboard_Filter'
             params='zc_Header=false&zc_Focus=false'>
        </div>
    </div>

    <!-- Embedded view, height = remaining viewport -->
    <div style='height:calc(100% - 58px);'
         name="SimpDashboard"
         elName='zc-component'
         viewLinkName="Inner_Dashboard"
         scrolling='Auto'>
    </div>
</div>
<% } %>
```

## Key parts

### 1. User greeting with fallback chain

Look up the user's display name from your own user table first, fall back to the Creator system value:

```deluge
user = Employees[Email == zoho.loginuserid].Name;
if (user == "" || user == null) {
    user = zoho.loginuser;
}
```

Render via `<%= user %>` inside the header markup. Always fall back — don't assume every logged-in user has a row in your custom user table.

### 2. Filter form rendered as a single dropdown

The trick is embedding a **stateless form** with a single picklist/lookup field, then collapsing the form chrome (label, footer, submit button) via CSS so it renders as just a styled select dropdown:

```html
<div class="search-dashboard"
     elName='zc-component'
     formLinkName='Dashboard_Filter'
     params='zc_Header=false&zc_Focus=false'>
</div>
```

CSS targets (applied via the `.search-dashboard` wrapper class — keep them scoped):

| Element | What to hide / style |
|---|---|
| `.zc-footer-wrapper` | `display: none` — hide the form's Submit/Reset footer |
| `.form-group > label`, `.zc-label-float > label` | `display: none` — hide the field label |
| `.cogLoader` | `display: none` — hide the inline spinner |
| `.select2-container > a` (the picklist trigger) | give it a fixed `height: 35px`, rounded `border-radius: 10px`, white background |
| `.select2-choice .select2-arrow b:before` | recolor the dropdown chevron |
| `form[name="Dashboard_Filter"]` | `width: 100% !important;` |

The form's `onUserInput` workflow on the dropdown field should update the view slot via `openUrl("#View:<view>?zc_LoadIn=embed-SimpDashboard&filter=<value>", "same window")`.

### 3. Decorative SVG background (inline data URI)

The header band uses a gradient + concentric-circles SVG inlined as `data:image/svg+xml,%3Csvg...%3E` in `background-image`. Benefits:

- **No external asset upload** — the design ships with the page DS.
- **No extra HTTP request** — instant render.
- **Vector — scales cleanly** at any width when paired with `background-size: cover`.

Pattern:

```css
.header {
    height: 80px;
    border-radius: 8px;
    padding: 15px;
    background-image: url("data:image/svg+xml,%3Csvg width='1270' height='54' ...%3E... %3C/svg%3E");
    background-size: cover;
    box-sizing: border-box;
}
```

When authoring: build the SVG in a vector tool, then URL-encode the markup. Common entities you'll need to escape: `<` → `%3C`, `>` → `%3E`, `#` → `%23`, `"` → `'`, newlines → space.

### 4. Conditional layout via Deluge-inside-CSS

Inject style rules that depend on data state by wrapping them in `<% if … %>`:

```html
<style>
    .main-container-div { background: #F0F0F0; }
    <% if (paperCount != 0) { %>
        .main-container-div { padding: 10px; }
    <% } %>
</style>
```

When `paperCount == 0`, the padding is dropped so an empty-state block can fill the container edge-to-edge.

### 5. Filling the remaining height

The header has a fixed `height: 80px` (+ a small gap), so the view below gets `calc(100% - 58px)`. Adjust the `58px` to match your header height + padding.

```html
<div style='height:calc(100% - 58px);' elName='zc-component' viewLinkName="Inner_Dashboard"></div>
```

## Reuse checklist

1. **Build the `Dashboard_Filter` form** — stateless, one picker field. Workflow: `openUrl("#View:<view>?zc_LoadIn=embed-<slot>&...", "same window")`.
2. **Pick your user-name lookup** — replace `Employees[Email == zoho.loginuserid].Name` with the equivalent in your user table (skip the lookup entirely if the app has none); keep the `zoho.loginuser` fallback.
3. **Author the header SVG** — gradient brand colour + decorative shape. Inline as data URI.
4. **Adjust `--theme_brand_color`** or hard-coded colour stops in the SVG gradient to match your brand.
5. **Decide the empty state** — drop the `<% if (count != 0) %>` block if you don't need one, or use it to swap in an "Add your first record" CTA when `count == 0`.
6. **Tune the height math** — set `calc(100% - <N>px)` on the view slot based on your final header height.

## Notes

- Always scope your CSS overrides under a wrapper class (`.search-dashboard`, `.main-container-div`) — otherwise the form CSS leaks and breaks other forms on the page.
- The `box-sizing: border-box` on `.main-container-div` is important — without it the `padding: 10px` would push the dashboard past the viewport edge.
- `overflow: hidden` on the outer container plus `overflow: auto` on the inner view slot prevents the dashboard from getting double scroll bars.
- The example also styles an alternative `Search_Problems` form (multi-select chips) — use that pattern if you need multiple filters per dashboard, or chain it with the dropdown for compound filtering.
