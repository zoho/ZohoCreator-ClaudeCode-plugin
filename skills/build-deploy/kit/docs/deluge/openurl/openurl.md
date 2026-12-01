# openUrl

The `openUrl` Deluge task directs the user to a specified URL or Zoho Creator URL parameter, with support for opening URLs within various window types including iframes (enabling Web 2.0/AJAX-like experiences by refreshing parts of a web page without reloading). Applicable to Zoho Creator, Zoho CRM, Zoho Books, Zoho Billing, Zoho Invoice, and Zoho Inventory.

**Important Notes:**

- `openUrl()` is a terminal statement; only the last `openUrl` task will execute if multiple are configured.
- The task will not execute if called from a user-defined function invoked by a custom action placed in the View header with the type set to "execute action for each record." This restriction prevents multiple browser windows from opening unintentionally when the action is applied to many records.

## Syntax

```
openUrl(<URL>, <window>, [optional_param]);
```

| Parameter | Data type | Description |
|-----------|-----------|-------------|
| `<URL>` | TEXT | URL or Zoho Creator URL parameter to open. Examples of Zoho Creator URL params: `#Form:form1`, `#Report:report1`. See [functionality-based URLs](functionality-based-urls.md), [navigational URLs](navigational-urls.md), and [style-based URLs](style-based-urls.md) for supported patterns. All URLs except Zoho Creator URL params must include the appropriate protocol (e.g., `https://`). |
| `<window>` | TEXT | Window type to open the URL in. Valid values: `same window`, `new window`, `parent window`, `popup window`, `iframe`. Only Zoho Creator URL params can be opened in a popup window — if `popup window` is specified with a non-Zoho Creator URL param, the URL opens in a new window. |
| `[optional_param]` | TEXT | For `popup window`, customize dimensions: `"height=<height>,width=<width>"`. For `new window`, specify `"successive=true"` to open each click in a new window. For `iframe`, specify the frame name to open the URL inside the iframe. |

## Examples

### Open a report of the same application

```deluge
openUrl("#Report:My_Contacts_Report", "same window");
```

### Open a form of the same application in a popup window

```deluge
openUrl("#Form:Orders?zc_BgClr=#34ebd2", "popup window", "height=510px,width=420px");
```

### Open a form of a different application

```deluge
openUrl("https://app.zohocreator.com/shawn24/customer-details#Form:Registration", "same window");
```

### Redirect to the previous URL in browser history

```deluge
openUrl("#Script:page.back", "same window");
```

### Use iframe on a Zoho Creator page

Given an iframe in a Zoho Creator page:

```html
<iframe name="frameName" width="1000" height="1000" frameborder="0" scrolling="yes"></iframe>
```

Load different URLs into the iframe based on the selected product:

```deluge
if (Product == "Creator") {
    openUrl("https://www.zoho.com/creator", "iframe", "frameName");
} else if (Product == "CRM") {
    openUrl("https://www.zoho.com/crm", "iframe", "frameName");
}
```
