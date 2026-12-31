# Device Configuration -- DS Reference

> Covers web, phone, and tablet. All three share the same top-level block structure (`forms`, `menu`, `customize`). The `customize` block differs between web and phone/tablet -- differences are noted in the Differences section.

## Device Block Structure

Each device is a standalone named block: `web { }`, `phone { }`, `tablet { }`. Each contains three sub-blocks:

```
web|phone|tablet
{
    forms     { ... }     -- label placement per form
    menu      { ... }     -- navigation: spaces, sections, components
    customize { ... }     -- theme, font, color
}
```

> `reports` are NOT a sub-block of the device block. Each report is a separate file at `components/<FormName>/reports/<ReportName>/devices/<device>.ds` — see File layout below.

## File layout when split

The nested DS structure above is the combined form. On disk, sub-blocks live in separate files:

| Component | File path |
|---|---|
| `forms`     | `devices/<device>/forms.ds`     (contains the `forms { ... }` block) |
| `menu`      | `devices/<device>/menu-sections.ds`      (contains the `menu { ... }` block) |
| `customize` | `devices/<device>/theme.ds` (contains the `customize { ... }` block) |
| `reports`   | **one file per report, co-located with the form**: `components/<FormName>/reports/<ReportName>/devices/<device>.ds` -- each contains the bare `report <ReportName> { quickview (...) detailview (...) }` block (NO outer `reports { }` or `<device> { }` wrapper). |

So for a report `All_Employees` on form `Employee` with web + phone layouts you get two files:

```
components/Employee/reports/All_Employees/devices/web.ds
components/Employee/reports/All_Employees/devices/phone.ds
```

**MANDATORY**: every report MUST have a `devices/web.ds` file in its report folder. `tablet.ds` and `phone.ds` are optional -- emit them only when the report is actually surfaced on those devices.

---

## Forms -- Label Placement

```
forms
{
    form <form_link_name>
    {
        label placement = left|right|top|labelinplace|auto
    }
}
```

Set once per form, applies to all fields. One `form` block per form inside the `forms` wrapper.

| Value | Web | Phone | Tablet |
|---|---|---|---|
| `left` | yes | yes | yes |
| `right` | yes | yes | yes |
| `top` | yes | NO | NO |
| `labelinplace` | yes | NO | NO |
| `auto` | -- | yes | yes |

---

## Reports

Per-report `quickview` / `detailview` layouts -- see [deviceReports](./deviceReports.md).

---

## Menu

Navigation: spaces, sections, components -- see [menu](./menu.md). The section/item order and grouping here is exactly what the customer sees and navigates; theme (below) is only the visual layer on top -- choose the theme first based on the app's components, requirements, and permission model, then arrange the menu to fit it.

---

## Customize

### Web

```
customize
{
    layout { theme = "<theme>"  variant = "<variant>" }
    font = "<font>"                               -- required; the user's font, else one that suits the app's tone (values and guide: details/web_customize or details/mobile_customize)
    color options { color = "<color>" }           -- predefined color
    -- OR, for a custom color:
    color options
    {
        name = "<name>"
        brand color = "<hex>"
        type = "custom"
        dark mode color = "<hex>"
    }
    logo { preference = "<pref>"  placement = "<pos>" }
    custom css { content = "<css>" }
}
```

Themes -- choose only from these seven: `theme_1` (default), `theme_3`, `theme_5`, `theme_6`, `theme_7`, `theme_11`, `theme_12`. Write `theme_2`, `theme_4`, `theme_8`, `theme_9` or `theme_10` only when the user names one (their presets are under **Themes used only on request** in [details/web_customize](details/web_customize.md)); never pick one yourself. Choose with the **Choosing a theme** guide in [details/web_themes](details/web_themes.md) (menu size, audience, device, permissions); `theme_1` is the default value, not a default choice.
Variants: `variant_1` (default), `variant_2`, `variant_3`. Omit both when using defaults.

### Phone / Tablet

```
customize
{
    layout = <layout_name>
    font = "<font>"                               -- required; the user's font, else one that suits the app's tone (values and guide: details/web_customize or details/mobile_customize)
    style = "<int>"
    color options { color = "<color>" }           -- predefined color
    -- OR, for a custom color:
    color options
    {
        name = "<name>"
        brand color = "<hex>"
        type = "custom"
        dark mode color = "<hex>"
    }
    logo { preference = "<pref>" }
}
```

Layouts: `slidingpane`, `tabbar`, `bottombar`, `onecolumn`, `onecolumncard`, `twocolumn`, `twocolumncard`, `threecolumn`, `threecolumncard`.

### Differences

| Feature | Web | Phone/Tablet |
|---|---|---|
| Layout | Nested `{ theme, variant }` | Flat `layout = <name>` |
| `style` | NO | Yes (nav bar style int) |
| `logo > placement` | Yes | NO |
| `custom css` | Yes | NO |

**MUST ReadDoc before writing customize blocks**: [details/web_customize](details/web_customize.md), [details/mobile_customize](details/mobile_customize.md)
