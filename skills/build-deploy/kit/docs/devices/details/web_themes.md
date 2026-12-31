# Web Themes -- Visual Reference

> **Parent**: [web_customize.md](web_customize.md)

Visual/design reference for the web menu themes -- menu alignment, style, sub-menu access, and default colors -- plus the `Space` and `Section` concepts used inside the menu. Use this to pick a theme and describe its look; use [web_customize.md](web_customize.md) for the actual DS syntax and `theme_N` values.

> **Choose only from these seven themes: `theme_1`, `theme_3`, `theme_5`, `theme_6`, `theme_7`, `theme_11`, `theme_12`.** The others Creator lists (`theme_2`, `theme_4`, `theme_8`, `theme_9`, `theme_10`) are not described here -- never pick one yourself, but when the user names one, write it with its presets from [web_customize.md](web_customize.md#themes-used-only-on-request). Each theme is named by its DS value: `theme_3` here is `theme = "theme_3"` in the `customize` block. (The Primary/Background shown per theme is a sample; its exact color presets are in [web_customize.md](web_customize.md).)

## Choosing a theme

The user's choice always wins, including one of the on-request themes. Otherwise choose in three steps. `theme_1` is the default only in the sense that it needs no `layout` line; it is not a fallback.

**1. Shortlist by who uses the app and how.**

| The app's main users... | Shortlist |
|---|---|
| Staff working in it daily: records, back office, operations (ERP, HR, inventory, admin) | `theme_1`, `theme_7`, `theme_6` |
| Managers and reviewers: reports, dashboards, approvals, wide tables | `theme_11`, `theme_12`, `theme_7` |
| End users, customers or employees in a portal or self-service app | `theme_3`, `theme_12`, `theme_6` |
| Field staff on phones or tablets | `theme_5` |

Size the menu from the profile most users have, not the Administrator.

**2. Drop what the menu cannot fit.**
- More than 7 top-level menu groups: drop `theme_11` and `theme_12` (their pills overflow the bar).
- More than 5 top-level menu groups: drop `theme_5` (bottom tabs); if that empties the shortlist, use the staff row.
- Several Spaces: keep `theme_3` and `theme_7` if they are on the shortlist and drop the rest (their Space switchers scale best -- see Space below).

**3. Pick one from what is left, by the app's name.** Count the letters in the app's display name (letters only -- no spaces, digits or punctuation), divide by the number of themes left, and take the theme at the position of the remainder, counting from 0 in the order listed. "Inventory Tracker" has 16 letters; with three themes left, 16 / 3 leaves 1, so the second theme. Do not skip this step or always take the first theme: it is what keeps different apps from all getting the same look.

## Theme Summary

| Value | Menu Alignment | Style | Sub-menu Access | Primary / Background |
|---|---|---|---|---|
| `theme_1` | Left sidebar | Classic list | Flat -- always expanded | `#5051F9` violet-blue / `#12132B` near-black navy |
| `theme_3` | Left, narrow light rail (icon+label) | Modern, gradient hero banner | Click flyout popup | `#8643F4` purple / `#EA4289` pink |
| `theme_5` | Bottom tab bar | Modern, mobile-app style | Tap-to-popup (floats above the bar) | `#4D3AC6` indigo / `#C131F1` magenta |
| `theme_6` | Left, narrow solid indigo rail (icon+label) | Modern | Click flyout popup | `#F9258F` magenta / `#4825C6` indigo |
| `theme_7` | Left, dual-panel (rail + list) | Modern | Flat -- sections expanded by default, collapsible | `#3F27B4` indigo / `#1B1452` deep navy-purple |
| `theme_11` | Top bar, one row (name + pills) | Modern, horizontal-island style | Click dropdown per pill | see [web_customize.md](web_customize.md) presets |
| `theme_12` | Top header, two rows (name row, pill row) | Modern, horizontal-island style | Dropdown per pill | see [web_customize.md](web_customize.md) presets |

## Per-theme Detail

**`theme_1` -- Classic list.** Left sidebar, solid dark navy, app logo+name header. Elements segregate into named section blocks (bold header), each with its always-visible child links -- plain color-based distinction, no card chrome. **Space (optional):** name+chevron dropdown docked above the section list; click reveals other spaces as a flat list.

**`theme_3` -- Sleek vertical.** Left, a narrow light rail: app badge on top, then one icon-over-label button per section. Clicking a button opens a flyout card listing that section's items. Across the top of the content runs a gradient hero banner (Primary -> Background) with the user's avatar and name and the action icons (accessibility, settings, notifications) on its right. **Space (optional):** a row of pill tabs above the section list, with a "more spaces" overflow icon once space count exceeds the row width.

**`theme_5` -- Bottom tab bar.** No sidebar -- gradient top header for branding, navigation lives in a bottom icon+label tab bar (mobile-app pattern). A tab with children pops a small floating list above the bar on tap. **Space (optional):** dropdown-with-chevron in the top header, styled with a pointer/triangle accent -- separate from the bottom bar.

**`theme_6` -- Sleek rail.** Left, a narrow solid indigo rail: app badge in the Primary color on top, one icon-over-label button per section, and the accessibility, notification and profile icons at the bottom. Clicking a section opens a dark flyout panel beside the rail listing its items (not an accordion -- nothing expands in place). Plain white content area, no banner. **Space (optional):** dropdown+chevron at the top of the sidebar.

**`theme_7` -- Dual-panel.** Left, a slim icon-only rail (app badge on top, accessibility/notification/profile icons at the bottom) plus a second wider dark panel showing the app name and the full section list, both always present. Each section is a card with a header and chevron, expanded by default (collapsible); its items are listed inside with icons. **Space (optional):** the icon-only rail itself doubles as the space switcher -- the adjacent panel shows that space's sections.

**`theme_11` -- Horizontal island, one row.** No sidebar -- a single top bar holds the app badge and name on the left, the menu pills right after them in the same row, and the accessibility/notification/profile icons on the right. Content fills the rest of the page. Each top-level pill represents one group; clicking a pill opens a dropdown panel underneath listing its children, which can themselves include a title-card separator (e.g. "Report Title") between items. Segregation is per-pill, collapsed by default (no flat/always-open state). **Space (optional):** a rectangular dropdown next to the app name in the top row, opened on hover rather than click.

**`theme_12` -- Horizontal island, two rows.** No sidebar -- a dark header with two rows: the app badge and name on the left with the icons and the user's name and avatar on the right, then a row of menu pills beneath. The header band continues behind the top of the content card, which overlaps it. Pills open a dropdown of their items like `theme_11`; same rectangular Space dropdown next to the app name.

## Color Notes

Each theme ships its own large fixed palette (menu, submenu, sidebar, profile, and space-switcher surfaces) that isn't user-editable. Only **Primary** and **Background** are customizable per theme -- changing Primary re-tints every "active/selected" surface (menu highlight, submenu highlight, space-switcher selection, app icon); changing Background re-tints the shell base. `theme_3`, `theme_5` and `theme_7` also drive their gradient hero banners off the Primary color rather than Background. For `theme_11` and `theme_12`, see their preset tables in [web_customize.md](web_customize.md).

## Space

A **Space** is a named, switchable workspace that sits above the regular menu -- it groups one or more Sections together and lets the user jump between different sets of Sections without leaving the app.

**Possible values / properties:**

- **Optional** -- a theme works perfectly well with zero Spaces configured; in that case the menu falls back to a single flat list of Sections with no switcher shown at all. Use Space only where the app genuinely needs multiple independent groupings.
- **Cardinality (N)** -- a theme supports any number of Spaces (0, 1, 2, … N). All themes were sampled with 2 Spaces ("Space", "Space 2") to demonstrate the feature, but the switcher itself is built to scale: several themes include an explicit "more spaces" overflow control (a `⋯` affordance that reveals a secondary popup list) for when there are more Spaces than fit on screen.
- **Naming** -- each Space has its own display name (e.g. "Space", "Space 2") and its own icon, shown wherever the switcher renders.
- **Switcher presentation** -- the same underlying feature, re-skinned per theme to match its own navigation idiom:
  - *Dropdown* -- current Space name + chevron; click expands a list of the other Spaces (`theme_1`, `theme_6`, and a "triangle" pointer variant in `theme_5`).
  - *Pill row* -- all Spaces shown side by side as tabs, with overflow into a "more" popup once they don't fit (`theme_3`).
  - *Icon rail* -- a vertical strip of icon-only buttons with tooltips, one per Space; in some themes this rail is the same rail used for the main menu itself (`theme_7`).
  - *Rectangular hover dropdown* -- a boxed name label sitting in the top bar next to the app name, opened on hover rather than click (`theme_11`, `theme_12`).
- **Contents** -- each Space independently owns its own set of Sections; switching Spaces swaps out which Sections/components are shown below the switcher.

## Section

A **Section** is a named, collapsible group that lives inside a Space (or inside the theme's default single list, when no Space is configured). It is the container that actually holds the menu content.

**Possible components inside a Section** (in any order, repeatable):

- **Menu item** -- a link to a form or report (the normal navigational entry).
- **Break Separator** -- a plain horizontal divider line with no label; used purely to add visual breathing room between groups of items.
- **Title Card** -- a bold text label with no line, acting as a mini sub-heading inside the Section (e.g. "Report Title").
- **Title with Line Separator** -- a bold text label combined with a horizontal rule, functioning as both a heading and a divider (e.g. "Text with Line").

A Section's own sub-menu (its list of menu items/components) is shown either **flat** (always expanded) or via a **flyout or dropdown** (collapsed until clicked), matching whichever sub-menu access mode the theme uses overall (see Theme Summary table above).
