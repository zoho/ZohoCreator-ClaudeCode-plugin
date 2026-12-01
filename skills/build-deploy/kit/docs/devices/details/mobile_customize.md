# Phone / Tablet Customize -- Detail

> **Parent**: [devices.md](../devices.md)

Phone and tablet use the same customize structure.

## DS Structure

```
customize
{
    layout = <layout_name>

    font = "<font_name>"

    style = "<style_value>"

    color options
    {
        color = "<color_value>"
    }

    logo
    {
        preference = "<logo_preference>"
    }
}
```

No `placement` on logo (web only). No `custom css` (web only). Has `style` (phone/tablet only).

## Font Values

`font` must be one of these DS values (quoted). Any other value is invalid. Always write a `font` line. The user's font always wins; otherwise pick one that suits the app's tone with the font guide in [web_customize.md](web_customize.md#font-values), and use the same font as the app's web `customize` block.

`barlow`, `comfortaa`, `lato` (the platform default), `montserrat`, `nunito`, `opensans`, `poppins`, `quicksand`, `raleway`, `rubik`, `inter`, `noto-serif-jp`, `noto-sans-jp`, `zohopuvi`

DS values are the lowercase display name, with two quirks: Noto fonts are hyphenated (`noto-serif-jp`, not `notoserifjp`), and Zoho Puvi has no separator (`zohopuvi`, not `zoho-puvi`).

## Layout Values (APP_THEME_LAYOUT)

| Value | Description |
|---|---|
| `slidingpane` | Sliding pane navigation |
| `tabbar` | Tab bar navigation |
| `bottombar` | Bottom bar navigation |
| `onecolumn` | Single column layout |
| `onecolumncard` | Single column card layout |
| `twocolumn` | Two column layout |
| `twocolumncard` | Two column card layout |
| `threecolumn` | Three column layout |
| `threecolumncard` | Three column card layout |

## Example

```
customize
{
    layout = slidingpane

    font = "lato"

    style = "3"

    color options
    {
        color = "11"
    }
}
```
