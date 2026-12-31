# Customization and Device Configuration

> **Device-specific configuration** (forms, reports, menu, customize per device) has moved to dedicated docs:
> [devices/index](devices/index.md) | [devices/webDeviceConfig](devices/webDeviceConfig.md) | [devices/phoneDeviceConfig](devices/phoneDeviceConfig.md) | [devices/tabletDeviceConfig](devices/tabletDeviceConfig.md)

> **App icon**: Read [icons/app_builder](icons/app_builder.md) in the same batch as this doc — it has the full `zc-ab-*` icon list you need to pick from before writing the `icon { }` block.

## App-Level Customization

```
customize {
    // Layout
    layout = "<layoutName>"
    screen width = <n>

    // Theme
    base theme = "<themeName>"
        custom theme = "<customThemeName>" {
            <property> = <value>
        }
    new theme = <n>
    new theme color = <n>

    // Font (the user's, else one that suits the app's tone -- guide in devices/details/web_customize.md; must be one of: "lato", "opensans", "comfortaa", "montserrat", "nunito", "poppins", "quicksand", "raleway", "rubik", "barlow", "inter", "noto-serif-jp", "noto-sans-jp", "zohopuvi")
    font = "<fontName>"

    // Style
    style = "<styleId>"

    // Label
    label width = <n>px
    color = "<colorValue>"

    // Icons
    icons = true|false
    icon type = <n>
    icon name = "<name>"
    icon theme = "<theme>"

    // App icon block -- sets the icon displayed on the app tile
    // Option 1: use a zc-ab-* icon
    icon
    {
        icon = "<icon_name>"             // zc-ab-* name from icons/app_builder.md
        background color = "<hex>"       // primary color of the chosen theme preset
        foreground color = "#ffffff"
    }

    // Option 2: use short text when no icon is a good domain match
    icon
    {
        text = "<ABBR>"                  // 2-4 letter abbreviation of the app name, e.g. "SAM"
        background color = "theme"
        foreground color = "#ffffff"
    }

    // Logo
    logo {
        preference = "none"|"custom"
        placement = "left"|"center"|"right"
    }

    // Color options
    color options {
        color = "<colorId>"|<colorName>
    }

    // Icons block
    icons_text {
        <key> = <value>
    }

    // Layout block
    layout {
        <key> = <value>
    }

    // Custom CSS
    custom css {
        <key> = <value>
    }

    // General attributes
    <key> = <value>
}
```

For available icon names see [icons/app_builder](icons/app_builder.md).

**Icon selection rules:**
- Choose a `zc-ab-*` icon whose **category matches the app's domain** — e.g. `zc-ab-hr-mgmt*` for HR apps, `zc-ab-finance*` for finance apps, `zc-ab-project-mgmt*` for project tracking, `zc-ab-sales-and-supp*` for CRM/support.
- Set `background color` to the **exact primary color hex of the chosen theme preset** — look it up from the color table in [devices/details/web_customize](devices/details/web_customize.md) for the `theme_N` + color number you used in `devices/web/theme.ds`. For example, if the device theme is `theme_1` color `4`, the primary is `#F8670D` so `background color = "#F8670D"`. Never guess or use a different hex.
- Set `foreground color` to a high-contrast value against the background (usually `#ffffff` for coloured backgrounds).
- **If no `zc-ab-*` icon is a good match for the app domain**, use the text form instead: `text = "<ABBR>"` (2-4 letter uppercase abbreviation of the app name, e.g. `"SAM"` for Sales and Marketing), with `background color = "theme"` and `foreground color = "#ffffff"`.
- **Always write the `icon { }` block** — either the icon form or the text form. Never omit it.
- **Always set the logo to `app_icon` in every device `customize { }` block** so the icon/text is actually displayed: `logo { preference = "app_icon" placement = "left" }` in `devices/web/theme.ds`, and `logo { preference = "app_icon" }` in the phone and tablet `theme.ds` (`placement` is web only).

### Real-World Example

```
customize
{
    new theme = 11
    font = "poppins"
    color options
    {
        color = "5"
    }
    logo
    {
        preference = "none"
        placement = "left"
    }
}
```

---

## Form-Level Customization

```
form <FormName> {
    ...
    customize (
        label width = <n> px|%
        icon = "<path>"
    )
}
```

---

For device-specific configuration (forms, reports, menu, customize per device), see:
- [devices/index](devices/index.md) -- Overview and feature comparison
- [devices/webDeviceConfig](devices/webDeviceConfig.md) -- Web device
- [devices/phoneDeviceConfig](devices/phoneDeviceConfig.md) -- Phone device
- [devices/tabletDeviceConfig](devices/tabletDeviceConfig.md) -- Tablet device
