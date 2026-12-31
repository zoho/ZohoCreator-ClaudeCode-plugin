# Page Tabs Pattern

A reusable pattern for building **tab navigation inside a page** — each tab loads a different child page into the same in-place embed slot, so the user never leaves the host page.

## When to use

- Dashboards / multi-section views where each section is itself a Creator page (e.g. Summary, Primary, Secondary, Tertiary).
- You want **iframe-like behavior** (load another page in place) but without using `<iframe>` — so themes, auth, and scroll context are preserved.
- The active section should be highlighted in the tab bar based on the current URL parameter.

## How it works (4 steps)

1. **Host page** takes a URL parameter (e.g. `module=Primary`).
2. **Deluge maps** the parameter to a target `pageLinkName` and a `divName`.
3. **`openUrl("#Page:<target>?zc_LoadIn=embed-<divName>", "same window")`** loads the target page into the named embed slot below.
4. **Tab bar** renders anchor buttons whose `href` changes the `module=` parameter; active tab styling is applied via a conditional `<style>` branch based on `input.module`.

## Structure

```
<%{
    // 1. Map parameter -> target page + embed slot
    if (input.module == "Primary") {
        pageLinkName = "Primary_Sales1";
        divName      = "primary1sales";
    }
    else if (input.module == "Secondary") {
        pageLinkName = "Secondary_Sales2";
        divName      = "sales2frame";
    }
    else if (input.module == "Tertiary") {
        pageLinkName = "Tertiary_Sales1";
        divName      = "tertiarysales";
    }
    else {
        pageLinkName = "Summary_Dashboard";
        divName      = "summarydash";
    }

    // 2. Tell Creator to load the target page into the named embed slot
    openUrl("#Page:" + pageLinkName + "?zc_LoadIn=embed-" + divName, "same window");
    %>

<style> /* tab bar + active-tab styling */ </style>

<!-- 3. Tab bar -->
<div class="tabs">
    <a class="a0" href="#Page:Index_htmlview?module=Summary">
        <button class="tabzero"><svg>...</svg> Summary</button>
    </a>
    <a class="a1" href="#Page:Index_htmlview?module=Primary">
        <button class="tabone"><svg>...</svg> Primary</button>
    </a>
    <a class="a2" href="#Page:Index_htmlview?module=Secondary">
        <button class="tabtwo"><svg>...</svg> Secondary</button>
    </a>
    <a class="a3" href="#Page:Index_htmlview?module=Tertiary">
        <button class="tabthree"><svg>...</svg> Tertiary</button>
    </a>
</div>

<!-- 4. Conditional branches: active-tab styling + embed slot -->
<%
    if (input.module == "Primary") {
        %>
        <style> .tabone { background:#1877f2; color:white; ...active styling... } </style>
        <div elName='zc-component' name="primary1sales" class="frame1" pageLinkName=''></div>
        <%
    }
    else if (input.module == "Secondary") {
        %>
        <style> .tabtwo { background:#1877f2; color:white; ...active styling... } </style>
        <div elName='zc-component' name="sales2frame" class="frame1" pageLinkName=''></div>
        <%
    }
    else if (input.module == "Tertiary") {
        %>
        <style> .tabthree { background:#1877f2; color:white; ...active styling... } </style>
        <div elName='zc-component' name="tertiarysales" class="frame1" pageLinkName=''></div>
        <%
    }
    else /* Summary or default */ {
        %>
        <style> .tabzero { background:#1877f2; color:white; ...active styling... } </style>
        <div elName='zc-component' name="summarydash" class="frame1" pageLinkName=''></div>
        <%
    }
}%>
```

## Key parts

### 1. The embed-slot URL fragment

```deluge
openUrl("#Page:" + pageLinkName + "?zc_LoadIn=embed-" + divName, "same window");
```

- `#Page:<linkname>` — navigate to a Creator page.
- `zc_LoadIn=embed-<divName>` — the **critical** part: this tells Creator to render the page **into the existing `<div>` whose `name="<divName>"`**, instead of replacing the whole page.
- `"same window"` — keep the user on the host page.

### 2. The embed slot

```html
<div elName='zc-component' name="primary1sales" class="frame1" pageLinkName=''></div>
```

- `elName='zc-component'` — marks the div as a Creator embed target.
- `name="<divName>"` — must match the value passed in `zc_LoadIn=embed-<divName>`.
- `pageLinkName=''` — left empty; Creator fills it in via the `openUrl` call.
- `class="frame1"` — your CSS class to size the embed area (typically `height: calc(100% - 50px); width: 100%`).

### 3. Tab bar layout

```html
<div class="tabs">
    <a class="a0" href="#Page:<host_page>?module=<value>">
        <button class="tab0"><svg>...icon...</svg> Label</button>
    </a>
    ...
</div>
```

- Each tab is an `<a>` wrapping a `<button>` so the tab is keyboard-clickable and gets browser hover/focus rings.
- `href="#Page:<host>?module=<value>"` — same host page, only the `module=` query param changes.
- Inline `<svg>` icons render without extra requests.

### 4. Active-tab visual treatment

The pattern uses a CSS trick to make the active tab look like a "raised" pill that visually merges with the content area below:

```css
.tabone {
    position: relative;
    padding: 10px 20px;
    background-color: #1877f2;
    color: white !important;
    border-radius: 10px 10px 0px 0px;   /* rounded top corners only */
}

/* The two pseudo-elements create the curved "tabs" effect on the bottom corners */
.tabone:before,
.tabone:after {
    content: "";
    position: absolute;
    height: 7px;
    width: 25px;
    bottom: 0;
}
.tabone:before {
    left: -25px;
    border-radius: 0 0 10px 0;
    box-shadow: 20px 0 0 0 #1877f2;
}
.tabone:after {
    right: -25px;
    border-radius: 0 0 0 10px;
    box-shadow: -20px 0 0 0 #1877f2;
}

/* Recolor the SVG icon stroke to white */
.tabone svg path { stroke: white; }
```

Switch the suffix (`.tabzero` / `.tabone` / `.tabtwo` / `.tabthree`) to whichever tab matches `input.module`.

### 5. Host page link in tabs

All four tabs point at the **same host page** (`Index_htmlview` in the sample) with different `module=` values. The host page is the one containing all this Deluge + ZML — child pages (`Primary_Sales1`, `Secondary_Sales2`, etc.) are plain pages that get loaded into the embed slot.

## Reuse checklist

1. **Host page link name** — replace `Index_htmlview` in the four tab `href`s with your host page's link name.
2. **Module values** — pick a query-param name (`module=`, `view=`, `section=`, …) and 1 value per tab.
3. **Mapping block** — adjust the Deluge `if/else if` chain to map each value to the target `pageLinkName` and `divName` (the `divName` is arbitrary — must just be unique per tab and match the matching `<div name="…">` below).
4. **Tab labels + icons** — keep the `<a><button><svg/>Label</button></a>` structure; change icon SVGs and labels.
5. **Active-tab style branches** — for each value, write a `<style>` block that targets that tab's class (`.tab<N>`) plus its anchor (`.a<N>`) and renders the active treatment. Keep the `:before`/`:after` shadow trick if you want the rounded "merged-into-content" look.
6. **Default branch** — handle the empty/null `input.module` case (typically defaults to the first tab).

## Notes

- The Creator-specific divs (`pagelinkname="..."`) need height-flow CSS overrides so the embedded page fills its container. The sample includes the boilerplate selectors for `Summary_Dashboard`, `Sales_Over_View`, etc. — adapt the list to your actual page link names.
- `#splash-screen { display:none }` suppresses Creator's loading splash inside the embed slot so the tab swap feels instant.
- `a[elname="zc-reportRegenerateEl"] { display:none !important; }` hides report-regenerate affordances on embedded reports — drop it if you want users to be able to refresh.
- Inside `.popupbox` the sample widens the popup to `80%/90%` — keep or drop depending on whether the child pages open any popups.
