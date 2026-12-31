# Embedded Form

## Overview

Embedded forms allow a **form** to be placed directly inside a page with pre-fill parameters, post-submit redirect control, and header visibility. They enable inline data entry without navigating away from the page context.

**ZML Element:** `<form>`

See also: [Feature Catalog in index.md](./index.md#supported-page-features)

---

## ZML Syntax

**File content**: An embedded form `.ds` file contains the full `<form elementName='...'>...</form>` ZML block with pre-fill parameters.

```xml
<form elementName='Order_Entry'
      title='New Order'
      titleColor='#222326'
      appLinkName='thisapp'
      linkName='Add_Order'
      heightType='custom'
      heightValue='150'
      searchString='Customer_Name.first_name=John|Customer_Name.last_name=Smith|Email=john@zylker.com'
      urlType='form'
      urlAppLinkName='thisapp'
      zc_NextUrl='#Form:Add_Employee'
      zc_OpenUrlIn='same window'
      zc_SuccMsg='Order submitted successfully'
      zc_ResetVal='Cancel'
      zc_Header='false'
      zc_SubmitVal='Submit Order' />
```

---

## Attributes

| Attribute          | Type     | Required | Description                                                  |
|--------------------|----------|----------|--------------------------------------------------------------|
| `elementName`      | String   | Yes      | Unique element name for this form component within the page  |
| `linkName`         | String   | Yes      | Link name of the form to embed                               |
| `appLinkName`      | String   | Yes      | Application link name — use `thisapp` for the current app    |
| `title`            | String   | No       | Custom title text displayed above the form                   |
| `titleColor`       | String   | No       | Title text color (e.g., `#222326`)                           |
| `titleSize`        | String   | No       | Font size for the title text (e.g., `16px`, `14px`)          |
| `boldTitle`        | String   | No       | Whether the title text is bold — `true` or `false`           |
| `italicTitle`      | String   | No       | Whether the title text is italic — `true` or `false`         |
| `titleFontFamily`  | String   | No       | Font family for the title text (e.g., `lato, arimo, sans-serif`, `default`) |
| `searchString`     | String   | No       | Pre-fill string binding field values to parameters/variables (pipe-separated) |
| `urlType`          | String   | No       | Post-submit redirect type: `form`, `report`, `page`, `url`, or `none` |
| `urlAppLinkName`   | String   | No       | App link for internal redirect — required when `urlType` is `form`/`report`/`page`, not used for `url` or `none` |
| `zc_NextUrl`       | String   | No       | Redirect destination after submit — not used when `urlType` is `none` (see URL patterns below) |
| `zc_OpenUrlIn`     | String   | No       | Where to open the redirect: `same window` or `new window` — not used when `urlType` is `none` |
| `zc_SuccMsg`       | String   | No       | Custom success message shown after form submission           |
| `zc_ResetVal`      | String   | No       | Reset/cancel button label                                    |
| `zc_SubmitVal`     | String   | No       | Submit button label                                          |
| `zc_Header`        | Boolean  | No       | Show/hide the form header                                    |
| `heightType`       | String   | No       | Height mode: `auto` or `custom`                              |
| `heightValue`      | Number   | No       | Height in pixels — **required** when `heightType` is `custom`; defaults to `150` |
| `allowPublicAccess` | Boolean | No       | Allows the embedded form to be accessible without authentication — requires both the page and the form to be published |

---

## Post-Submit Redirect (`urlType`)

The `urlType` attribute controls where the user is redirected after form submission. Internal types (`form`, `report`, `page`) require `urlAppLinkName`; external (`url`) and `none` do not.

| `urlType` | `zc_NextUrl` Pattern             | `urlAppLinkName` | Description                        |
|-----------|----------------------------------|-------------------|------------------------------------|
| `form`    | `#Form:Add_Employee`             | Required          | Redirect to another form           |
| `report`  | `#Report:Employee_Report`        | Required          | Redirect to a report               |
| `page`    | `#Page:Operations_Dashboard`     | Required          | Redirect to a page                 |
| `url`     | `https://creator.zoho.com/`      | Not used          | Redirect to an external URL        |
| `none`    | —                                | Not used          | No redirect after submission       |

`zc_OpenUrlIn` controls whether the redirect opens in `same window` or `new window` — not applicable when `urlType` is `none`.

---

## DS Output

### Example — Embedded Add Form

```
page Add_Order_Page
{
    displayname = "Add Order"
    Content="<zml> <layout><row><column width='100%'><form elementName='AddOrder' appLinkName='thisapp' linkName='Add_Order' heightType='auto' urlType='none' zc_Header='false' /></column></row></layout></zml>"
}
```

### Example — Embedded Add Form with Pre-Fill

```
page Quick_Entry
{
    displayname = "Quick Entry"
    Content="<zml> <layout><row><column width='100%'> <form elementName='Order_Entry' appLinkName='thisapp' linkName='Add_Order' searchString='Customer_Name.first_name=Kalai|Customer_Name.last_name=Vani' urlType='form' urlAppLinkName='thisapp' zc_NextUrl='#Form:Add_Address' zc_OpenUrlIn='same window' zc_SuccMsg='Order Added Succesfully' zc_ResetVal='Reset Order' zc_Header='false' zc_SubmitVal='Add Order' heightType='auto' /></column></row></layout></zml>"
}
```

### Example — Embedded Form with Report Redirect

```
page Order_Processing
{
    displayname = "Order Processing"
    Content="<zml> <layout><row><column width='100%'> <form elementName='Process_Order' appLinkName='thisapp' linkName='Add_Order' heightType='auto' urlType='report' urlAppLinkName='thisapp' zc_NextUrl='#Report:Employee_Report' zc_OpenUrlIn='new window' zc_Header='false' /></column></row></layout></zml>"
}
```

### Example — Embedded Form with Page Redirect

```
page Task_Entry
{
    displayname = "Task Entry"
    Content="<zml> <layout><row><column width='100%'> <form elementName='Task_Form' appLinkName='thisapp' linkName='Add_Task' heightType='auto' urlType='page' urlAppLinkName='thisapp' zc_NextUrl='#Page:Operations_Dashboard' zc_OpenUrlIn='same window' zc_Header='false' /></column></row></layout></zml>"
}
```

### Example — Embedded Form with External URL Redirect, Title and Custom Height

```
page Detailed_Entry
{
    displayname = "Detailed Entry"
    Content="<zml> <layout><row><column width='100%'> <form elementName='Detail_Form' title='Employee Onboarding' titleColor='#222326' appLinkName='thisapp' linkName='Add_Employee' heightType='custom' heightValue='150' searchString='Email=zoho.loginuser' urlType='url' zc_NextUrl='https://creator.zoho.com/' zc_OpenUrlIn='new window' zc_SuccMsg='Onboarding complete' zc_ResetVal='Cancel' zc_Header='false' zc_SubmitVal='Complete' /></column></row></layout></zml>"
}
```

### Example — Embedded Form with Pre-Fill from Parameters

```
page Department_Form(string Department, string Manager)
{
    displayname = "Department Form"
    Content="<zml><panel elementName=\"panel_1\" type=\"default\"><pr><pc width=\"100%\"><form linkName=\"Add_Employee\" searchString=\"Department=${input.Department}&amp;Manager=${input.Manager}\" urlMode=\"add\" showHeader=\"true\" height=\"500px\" /><\/pc><\/pr><\/panel><\/zml>"
}
```

---

## Linking a Form via Panel and Button

As an alternative to directly embedding a `<form>` element, a form can be linked from within a panel using a `<button>` with `action='OpenForm'`. This approach keeps the form out of the page layout and opens it via user interaction instead.

```xml
<panel elementName='Panel'>
  <pr width='fill' height='fill'>
    <pc padding='20px' bgColor='#FFFFFF' width='100%' vAlign='middle'>
      <pr width='auto' height='auto'>
        <pc>
          <button action='OpenForm'
                  componentLinkName='Form_One'
                  target='new-window'
                  parameters='Number=15'
                  text='Open Form'
                  color='#FFFFFF'
                  bgColor='#0072F4'
                  size='16px'
                  cornerRadius='3px' />
        </pc>
      </pr>
    </pc>
  </pr>
</panel>
```

- Use `action='OpenForm'` and `componentLinkName` to specify which form to open.
- Use `parameters` to pre-fill form fields (e.g., `parameters='Number=15'`).
- Use `target` (`same-window`, `new-window`, `popup`) to control where the form opens.

See [Button](./button.md) for full button attribute reference.

---

## DS Content Processing

| Processing Step | Result |
|-----------------|--------|
| String escaping | Quotes and special characters escaped for DS embedding |
| [Variable conversion](./pageVariables.md) | Variable references in searchString converted to portable link names |

---

## Related DS Structure Files

- [Embedded Report](./embeddedReport.md) — Report embedding (similar pattern)
- [Panel](./panel.md) — Container that holds embedded forms
- [Page Parameters](./pageParameters.md) — Parameters used in form pre-fill; also supports `zc_SuccMsg`, `zc_SubmitVal`, `zc_ResetVal`, `zc_NextUrl` via `${param}`; see [Parameter Usage in ZML Elements](./pageParameters.md#parameter-usage-in-zml-elements) and [zc_LoadIn](./pageParameters.md#the-zc_loadin-parameter) for loading forms in popups/containers
- [DS Output Structure](./dsOutputStructure.md) — Complete DS syntax reference
- [index.md — Feature Catalog](./index.md#supported-page-features) — All supported features

---

## Agent Generation Rules

- MUST have `elementName` (unique within page), `linkName` (referencing an existing form), and `appLinkName` (use `thisapp` for current app).
- Optional: `title` (custom header text), `titleColor` (e.g. `#222326`), `titleSize` (e.g. `16px`), `boldTitle` (`true`/`false`), `italicTitle` (`true`/`false`), `titleFontFamily` (e.g. `lato, arimo, sans-serif`).
- Pre-fill fields via `searchString` with pipe-separated bindings (e.g. `Field1=val1|Field2=${input.Param}|Email=zoho.loginuser`). Supports sub-field dot notation (`Composite.sub_field=Value`).
- Post-submit redirect: `urlType` (`form`/`report`/`page`/`url`/`none`), `zc_NextUrl` (pattern: `#Form:Name`, `#Report:Name`, `#Page:Name`, or full URL — not used for `none`), `urlAppLinkName` (required for internal types, not used for `url`/`none`), `zc_OpenUrlIn` (`same window`/`new window` — not used for `none`).
- Submit/reset: `zc_SubmitVal` (submit button label), `zc_ResetVal` (reset button label), `zc_SuccMsg` (success message).
- Visibility: `zc_Header` (show/hide form header).
- Height: use `heightType` (`auto` or `custom`); `heightValue` (pixels, defaults to `150`) is required when `heightType` is `custom`.
