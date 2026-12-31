# Button

## Overview

Buttons are **clickable action triggers** inside panel columns. They can open forms, reports, pages, external links, or execute functions. Buttons support full styling, confirmation dialogs, parameter passing, and multiple window targets.

**ZML Element:** `<button>` (inside `<pc>`)

See also: [Feature Catalog in index.md](./index.md#supported-page-features)

---

## ZML Syntax

```xml
<button text="Add Employee"
        action="OpenForm"
        componentLinkName="Add_Employee"
        target="popup"
        confirmMessage=""
        params="Department=${input.Department}"
        bgColor="#0066cc"
        color="#ffffff"
        size="14px"
        cornerRadius="4"
        width="auto" />
```

---

## Action Types

| Action             | Description                                          | `componentLinkName` Value       |
|--------------------|------------------------------------------------------|---------------------------------|
| `none`             | No action performed on click                         | *(not required)*                |
| `OpenForm`         | Opens a form (add/edit mode)                         | Form link name                  |
| `OpenReport`       | Opens a report/view                                  | Report link name                |
| `OpenPage`         | Navigates to another page                            | Page link name                  |
| `OpenURL`          | Opens an external URL                                | *(use `url` attribute instead)* |
| `ExecuteFunction`  | Executes a Deluge function                           | Function link name              |

---

## Attributes

### Data Source Attributes

| Attribute           | Type   | Required | Description                                                                                  |
|---------------------|--------|----------|----------------------------------------------------------------------------------------------|
| `text`              | String | Yes      | Button label text                                                                            |
| `action`            | String | Yes      | Action type (see table above)                                                                |
| `componentLinkName` | String | Yes      | Target link name (for OpenForm/OpenReport/OpenPage/ExecuteFunction)                          |
| `url`               | String | No       | Target URL (required when `action='OpenURL'`, use instead of `componentLinkName`)            |
| `functionName`      | String | No       | Link name of the function to execute. Required when `action='ExecuteFunction'`.              |
| `executeWorkflow`   | String | No       | Whether the function execution requires confirmation. Applicable only when `action='ExecuteFunction'`. |
| `confirmationMsg`   | String | No       | Confirmation dialog message shown before execution (default: `Are you sure you want to execute the action?`). Required when `executeWorkflow` is present. |
| `confirmButtonText` | String | No       | Label for the confirm button in the dialog (default: `Yes`). Required when `executeWorkflow` is present. |
| `cancelButtonText`  | String | No       | Label for the cancel button in the dialog (default: `No`). Required when `executeWorkflow` is present.  |
| `successMsg`        | String | No       | Message shown after successful function execution. Required when `action='ExecuteFunction'`. |
| `target`            | String | No       | Window behavior: `popup`, `same-window`, `new-window`. Not applicable when `action='none'` or `action='ExecuteFunction'`. |
| `popupWidth`        | String | No       | Width of the popup window (e.g., `600px`). Applicable only when `target='popup'`             |
| `popupHeight`       | String | No       | Height of the popup window (e.g., `400px`). Applicable only when `target='popup'`            |
| `confirmMessage`    | String | No       | Confirmation dialog message (shown before action)                                            |
| `params`            | String | No       | Parameter string passed to the target (e.g., `Field=Value&Field2=Value2`). Applicable for `ExecuteFunction`, `OpenPage`, `OpenForm`, and `OpenReport` actions. |
| `appLinkName`       | String | No       | Link name of the application containing the target component. Use `thisapp` for the current app. Not applicable when `action='none'`. |

### Styling Attributes

| Attribute      | Type    | Required | Description                                               |
|----------------|---------|----------|-----------------------------------------------------------|
| `bgColor`      | String  | Yes      | Button background color                                   |
| `color`        | String  | Yes      | Button text color                                         |
| `size`         | String  | Yes      | Font size with px unit (default: `16px`)                  |
| `fontFamily`   | String  | No       | Font family for the button text (e.g., `Arial`, `Roboto`) |
| `bold`         | Boolean | No       | Renders button text in bold. Default: `false`             |
| `italic`       | Boolean | No       | Renders button text in italic. Default: `false`           |
| `uppercase`    | Boolean | No       | Renders button text in uppercase. Default: `false`        |
| `underline`    | Boolean | No       | Underlines the button text. Default: `false`              |
| `width`        | String  | No       | Button width: `auto`, percentage, or pixel value          |
| `cornerRadius` | String  | No       | Corner radius in px (e.g., `4px`)                         |
| `borderColor`  | String  | No       | Border color of the button (e.g., `#cccccc`)              |
| `borderWidth`  | String  | No       | Border width in px (e.g., `1px`)                          |
| `icon`         | String  | No       | Icon displayed alongside button text                      |
| `iconPosition` | String  | No       | Icon position: `left`, `right`                            |
| `paddingTop`   | String  | Yes      | Top padding of the button (default: `12px`)               |
| `paddingLeft`  | String  | Yes      | Left padding of the button (default: `15px`)              |
| `paddingRight` | String  | Yes      | Right padding of the button (default: `15px`)             |
| `paddingBottom`| String  | Yes      | Bottom padding of the button (default: `12px`)            |
| `margin`       | String  | No       | Overall margin in px (e.g., `4px`). Use for uniform margin on all sides; use individual margin attributes for more specific control. |
| `marginTop`    | String  | No       | Top margin in px (default: `0px`)                         |
| `marginLeft`   | String  | No       | Left margin in px (default: `0px`)                        |
| `marginRight`  | String  | No       | Right margin in px (default: `0px`)                       |
| `marginBottom` | String  | No       | Bottom margin in px (default: `0px`)                      |

---

## Target Options

| Value          | Description                                          |
|----------------|------------------------------------------------------|
| `popup`        | Opens target in a modal popup dialog                 |
| `same-window`  | Navigates in the current window                      |
| `new-window`   | Opens target in a new browser tab/window             |

---

## DS Output

### Example — Button Opening a Form

```
Content="...<pc width=\"30%\"><button text=\"Add Employee\" action=\"OpenForm\" componentLinkName=\"Add_Employee\" target=\"popup\" bgColor=\"#0066cc\" color=\"#ffffff\" /><\/pc>..."
```

### Example — Button Navigating to a Page with Parameters

```
Content="...<pc width=\"50%\"><button text=\"View Department\" action=\"OpenPage\" componentLinkName=\"Department_Page\" target=\"same-window\" params=\"Department=${input.Department}\" bgColor=\"#28a745\" color=\"#fff\" /><\/pc>..."
```

### Example — Button Executing a Function with Confirmation

```
Content="...<pc width=\"30%\"><button text=\"Archive All\" action=\"ExecuteFunction\" componentLinkName=\"Archive_Records\" confirmMessage=\"Are you sure you want to archive all records?\" bgColor=\"#dc3545\" color=\"#fff\" /><\/pc>..."
```

### Example — Button Opening External Link

```
Content="...<pc width=\"25%\"><button text=\"Documentation\" action=\"openURL\" url=\"https://docs.example.com\" target=\"new-window\" bgColor=\"transparent\" color=\"#0066cc\" cornerRadius=\"0\" /><\/pc>..."
```

### Example — Multiple Buttons in a Row

```
page Action_Page
{
    displayname = "Action Page"
    Content="<zml><panel elementName=\"panel_1\" type=\"default\"><pr><pc width=\"33%\"><button text=\"New Task\" action=\"OpenForm\" componentLinkName=\"Add_Task\" target=\"popup\" bgColor=\"#0066cc\" color=\"#fff\" /><\/pc><pc width=\"33%\"><button text=\"View Tasks\" action=\"OpenReport\" componentLinkName=\"All_Tasks\" target=\"same-window\" bgColor=\"#6c757d\" color=\"#fff\" /><\/pc><pc width=\"34%\"><button text=\"Run Report\" action=\"ExecuteFunction\" componentLinkName=\"Generate_Report\" bgColor=\"#28a745\" color=\"#fff\" /><\/pc><\/pr><\/panel><\/zml>"
}
```

---

## DS Content Processing

| Processing Step | Result |
|-----------------|--------|
| String escaping | Quotes and special characters escaped for DS embedding |
| [Variable conversion](./pageVariables.md) | Variable references in params converted to portable link names |

---

## Related DS Structure Files

- [Panel](./panel.md) — Container (buttons live inside `<pc>` columns)
- [Text Element](./text.md) — Sibling element inside columns
- [Image / Icon](./image.md) — Sibling element inside columns
- [Page Parameters](./pageParameters.md) — Parameters passed via button params; dynamic button labels via `<button text='${param}'>` and popup dimensions via `popupWidth`/`popupHeight`; see [Parameter Usage in ZML Elements](./pageParameters.md#parameter-usage-in-zml-elements)
- [DS Output Structure](./dsOutputStructure.md) — Complete DS syntax reference
- [index.md — Feature Catalog](./index.md#supported-page-features) — All supported features
