# Device Configuration -- Index

## Primary References

| Document | Description |
|---|---|
| [devices.md](./devices.md) | **Start here.** Device block structure, file layout, forms label placement, customize. |
| [deviceReports.md](./deviceReports.md) | Per-report `quickview` / `detailview` layouts for web/phone/tablet. Contains the critical "device report field rule". |
| [menu.md](./menu.md) | Device menu structure: spaces, sections, components, mandatory `SharedAnalytics_Section`. |

> Menu and theme are related but distinct: the menu's section/item order and grouping is what the customer actually navigates; the theme is only the visual layer on top. Pick the theme based on the app's components, requirements, and permission model, then arrange the menu to fit that theme's layout -- see [details/web_themes](./details/web_themes.md).

## Detail Pages -- MUST ReadDoc before writing device config files

| Document | Description |
|---|---|
| [details/report_examples](./details/report_examples.md) | **MUST ReadDoc** before writing report quickview/detailview layouts |
| [details/menu_examples](./details/menu_examples.md) | **MUST ReadDoc** before writing menu configuration |
| [details/web_customize](./details/web_customize.md) | **MUST ReadDoc** before writing web customize block |
| [details/web_themes](./details/web_themes.md) | **MUST ReadDoc** before choosing a theme -- visual reference for menu alignment, style, sub-menu access, colors, and Space/Section behavior per theme |
| [details/mobile_customize](./details/mobile_customize.md) | **MUST ReadDoc** before writing phone/tablet customize block |
