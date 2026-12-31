# The `zc_loadin` parameter

`zc_loadin` is a URL query parameter that controls how a Creator app component (form, report, page, etc.) is loaded when opened via `openUrl`. Append it to the target URL as `?zc_loadin=<value>` (or `&zc_loadin=<value>` if other query params already exist).

| Value | Behavior |
|-------|----------|
| `same window` | Loads the component in the same window (default). |
| `popup` | Opens the component as a popup/dialog over the current page. |
| `new window` | Opens the component in a new browser tab/window. |
| `parent window` | Loads the component in the parent window (when called from a popup or embedded context). |

## Syntax with `openUrl`

```deluge
openUrl("#Form:Form_Name?zc_loadin=popup", "same window");
openUrl("#View:View_Name?zc_loadin=newwindow", "same window");
openUrl("/page/Page_Name?zc_loadin=popup", "same window");
```

When `zc_loadin=popup` is used, the component opens as a popup regardless of the `openUrl` window-type argument — `zc_loadin` takes precedence over the window-type argument for popup behavior.
