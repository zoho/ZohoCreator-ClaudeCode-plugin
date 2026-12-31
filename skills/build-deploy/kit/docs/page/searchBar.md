# Search Bar

## Overview

The Search Bar widget provides a **search interface** within a page that searches against a page or report using Deluge criteria with the `searchString` variable. It supports styling, target window control, and component targeting.

**ZML Element:** `<search>`

See also: [Feature Catalog in index.md](./index.md#supported-page-features)

---

## ZML Syntax

**File content**: A search bar `.ds` file contains the full `<search elementName='...'>...</search>` ZML block with target and styling.

```xml
<search elementName="Search"
        resultComponent="report"
        linkName="Employee_List"
        placeholder="Search employees..."
        shape="rounded"
        style="2"
        target="same-window"
        criteriaString="Email == input.searchString"
        fontFamily="lato"
        appLinkName="thisapp"
        title="Quick Search"
        titleColor="#222326"
        defaultValue="Search Task"
        paddingTop="40px"
        paddingLeft="80px"
        paddingRight="80px"
        paddingBottom="40px"
        bgtype="gallery"
        bgColor="#FFFFFF"
        bgImage="image.png"
        bgImageRepeat="no-repeat"
        bgImagePosition="fill"
        bgHorizontalAlign="right"
        bgVerticalAlign="top"
        overlayColor="#000000bc">
  <searchbar color="#000000" bgColor="#FFFFFF" fontSize="15px" />
  <searchbutton color="#FFFFFF" bgColor="#0072F4" fontSize="15px" />
</search>
```

---

## Attributes

### `<search>` Element Attributes

| Attribute            | Type     | Required | Possible Values                                          | Description                                                      |
|----------------------|----------|----------|----------------------------------------------------------|------------------------------------------------------------------|
| `elementName`        | String   | Yes      | Any string (e.g., `Search`, `Search 1`)                  | Unique name identifier for the search element                    |
| `resultComponent`    | String   | Yes      | `report`, `page`                                         | Target component type to display search results                  |
| `linkName`           | String   | Yes      | Report or page link name                                 | Link name of the target report or page                           |
| `target`             | String   | No       | `same-window`, `new-window`, `popup`                     | Where results open                                               |
| `placeholder`        | String   | No       | Any string                                               | Placeholder text shown in the search input                       |
| `defaultValue`       | String   | No       | Any string                                               | Default value pre-filled in the search bar                       |
| `shape`              | String   | No       | `flat`, `rounded`                                        | Input shape style                                                |
| `style`              | String   | No       | `1`, `2`, `3`, `4`                                       | Visual style variant of the search bar (see [Style Variants](#style-variants) below) |
| `criteriaString`     | String   | Conditional | Deluge criteria expression                            | Filter criteria applied to the target report using `input.searchString`. See [filters-sorting.md](../reports/filters-sorting.md). Required when `resultComponent` is `report` |
| `parameters`         | String   | Conditional | Key-value pairs (e.g., `var1=input.search.value&var2=input.search.value`) | Parameters passed to the target page; multiple params separated by `&`. Required when `resultComponent` is `page` |
| `fontFamily`         | String   | No       | `default`, `lato, arimo, sans-serif`                     | Font family for the search bar text                              |
| `appLinkName`        | String   | No       | App link name (e.g., `thisapp`)                          | Link name of the application containing the target component     |
| `title`              | String   | No       | Any string                                               | Title label displayed above the search bar                       |
| `titleColor`         | String   | No       | Hex color (e.g., `#222326`)                              | Color of the title text                                          |
| `titleSize`          | String   | No       | CSS size value (e.g., `16px`)                            | Font size of the title text                                      |
| `italicTitle`        | String   | No       | `"true"`, `"false"`                                      | Whether the title text is italicised                             |
| `boldTitle`          | String   | No       | `"true"`, `"false"`                                      | Whether the title text is bold                                   |
| `paddingTop`         | String   | No       | CSS size value (e.g., `40px`)                            | Top padding of the search element                                |
| `paddingBottom`      | String   | No       | CSS size value (e.g., `40px`)                            | Bottom padding of the search element                             |
| `paddingLeft`        | String   | No       | CSS size value (e.g., `80px`)                            | Left padding of the search element                               |
| `paddingRight`       | String   | No       | CSS size value (e.g., `80px`)                            | Right padding of the search element                              |
| `bgtype`             | String   | No       | `none`, `gallery`, `weburl`                              | Background type of the search element                            |
| `bgColor`            | String   | No       | Hex color (e.g., `#FFFFFF`)                              | Background color of the search element                           |
| `bgImage`            | String   | No       | Image filename (e.g., `image.png`) or a web URL          | Background image — either a filename from the image library (used when `bgtype` is `gallery`) or a web URL of an image (used when `bgtype` is `weburl`) |
| `bgImageRepeat`      | String   | No       | `no-repeat`, `repeat`, `repeat-x`, `repeat-y`            | Background image repeat behavior — defaults to `no-repeat` for `fill` and `fit`; for `tile`, supports `no-repeat`, `repeat`, `repeat-x`, `repeat-y`. Applies when `bgtype` is `gallery` or `weburl` |
| `bgImagePosition`    | String   | No       | `fill`, `fit`, `tile`                                    | Background image positioning. Applies when `bgtype` is `gallery` or `weburl`     |
| `bgHorizontalAlign`  | String   | No       | `left`, `center`, `right`                                | Horizontal alignment of the background image (only when `bgImagePosition` is `fill` or `fit`) |
| `bgVerticalAlign`    | String   | No       | `top`, `center`, `bottom`                                | Vertical alignment of the background image (only when `bgImagePosition` is `fill` or `fit`) |
| `overlayColor`       | String   | No       | 8-digit hex with alpha (e.g., `#000000bc`) or `#transparentff` for no overlay | Overlay color applied on top of the background image             |
| `popupWidth`         | String   | Conditional | CSS size value (e.g., `1000px`)                       | Width of the popup window. Required when `target` is `popup`     |
| `popupHeight`        | String   | Conditional | CSS size value (e.g., `1000px`)                       | Height of the popup window. Required when `target` is `popup`    |
| `allowPublicAccess`  | String   | No       | `true`, `false`                                          | Allows the search element to be accessible without authentication |

### `<searchbar>` Sub-element Attributes

| Attribute  | Type   | Required | Possible Values                | Description                        |
|------------|--------|----------|--------------------------------|------------------------------------|
| `color`    | String | No       | Hex color (e.g., `#000000`)    | Text color of the search input     |
| `bgColor`  | String | No       | Hex color (e.g., `#FFFFFF`)    | Background color of the search input |
| `fontSize` | String | No       | CSS size value (e.g., `15px`)  | Font size of the search input text |
| `italic`   | String | No       | `"true"`, `"false"`            | Whether input text is italicised   |
| `bold`     | String | No       | `"true"`, `"false"`            | Whether input text is bold         |

### `<searchbutton>` Sub-element Attributes

| Attribute  | Type   | Required | Possible Values                | Description                           |
|------------|--------|----------|--------------------------------|---------------------------------------|
| `color`    | String | No       | Hex color (e.g., `#FFFFFF`)    | Text color of the search button       |
| `bgColor`  | String | No       | Hex color (e.g., `#0072F4`)    | Background color of the search button |
| `fontSize` | String | No       | CSS size value (e.g., `15px`)  | Font size of the search button text   |
| `italic`   | String | No       | `"true"`, `"false"`            | Whether button text is italicised     |
| `bold`     | String | No       | `"true"`, `"false"`            | Whether button text is bold           |

---

## Search Mechanism

When a user types in the search bar, the `searchString` variable is set with the user's input and passed to the target component:

- **For reports:** The `searchString` is applied via the `criteriaString` attribute as filter criteria to the report (e.g., `criteriaString="Email == input.searchString"`)
- **For pages:** The page is navigated to with parameters passed via the `parameters` attribute (e.g., `parameters="var2Num=input.search.value"`)

### Target Behavior

| `target` Value  | Behavior                                                                 |
|-----------------|--------------------------------------------------------------------------|
| `same-window`   | Opens the result component in the current window                         |
| `new-window`    | Opens the result component in a new browser tab/window                   |
| `popup`         | Opens the result component in a popup dialog (sized by `popupWidth` / `popupHeight`) |

---

## Style Variants

The `style` attribute selects one of four visual layouts for the search bar:

| `style` | Visual Layout                                                                                          |
|---------|--------------------------------------------------------------------------------------------------------|
| `1`     | Pill-shaped input only, with a magnifying-glass icon inside on the right. **No separate search button** (any `<searchbutton>` styling is ignored). |
| `2`     | Pill-shaped input with a pill-shaped **Search** button attached flush to the right edge.               |
| `3`     | Rectangular (flat) input with a rectangular **Search** button attached flush to the right edge.        |
| `4`     | Pill-shaped input with a pill-shaped **Search** button inset on the right (button sits inside the input's rounded end). |

Note: `shape` and `style` interact — `style="1"` and `style="3"` have a fixed appearance regardless of `shape`, while styles `2` and `4` follow the rounded/pill look.

---

## DS Output

### Example — Search Bar Targeting a Report

```
page Directory_Page
{
    displayname = "Directory Page"
    Content="<zml><panel elementName=\"panel_1\" type=\"default\"><pr><pc width=\"100%\"><search elementName=\"Search\" resultComponent=\"report\" linkName=\"Employee_List\" placeholder=\"Search employees...\" shape=\"rounded\" target=\"same-window\" criteriaString=\"Email == input.searchString\" appLinkName=\"thisapp\" style=\"1\" bgtype=\"none\" bgColor=\"#FFFFFF\" paddingTop=\"40px\" paddingLeft=\"80px\" paddingRight=\"80px\" paddingBottom=\"40px\"><searchbar color=\"#000000\" bgColor=\"#FFFFFF\" fontSize=\"15px\" \/><\/search><\/pc><\/pr><\/panel><\/zml>"
}
```

### Example — Search Bar Targeting a Page

```
page Search_Portal
{
    displayname = "Search Portal"
    Content="<zml><panel elementName=\"panel_1\" type=\"default\"><pr><pc width=\"100%\"><search elementName=\"Search\" resultComponent=\"page\" linkName=\"Search_Results\" placeholder=\"Search records...\" shape=\"rounded\" target=\"same-window\" parameters=\"var1=input.search.value\" appLinkName=\"thisapp\" style=\"1\" bgtype=\"none\" bgColor=\"#FFFFFF\" paddingTop=\"40px\" paddingLeft=\"80px\" paddingRight=\"80px\" paddingBottom=\"40px\"><searchbar color=\"#000000\" bgColor=\"#FFFFFF\" fontSize=\"15px\" \/><\/search><\/pc><\/pr><\/panel><\/zml>"
}
```

---

## DS Content Processing

| Processing Step | Result |
|-----------------|--------|
| String escaping | Quotes and special characters escaped for DS embedding |
| [Variable conversion](./pageVariables.md) | Variable references converted to portable link names |

---

## Related DS Structure Files

- [Panel](./panel.md) — Container that holds search bar elements
- [Embedded Report](./embeddedReport.md) — Reports targeted by search
- [Page Parameters](./pageParameters.md) — Dynamic `defaultValue` and `placeholder` via `${param}` syntax; see [Parameter Usage in ZML Elements](./pageParameters.md#parameter-usage-in-zml-elements)
- [DS Output Structure](./dsOutputStructure.md) — Complete DS syntax reference
- [index.md — Feature Catalog](./index.md#supported-page-features) — All supported features

---

## Agent Generation Rules

- Targets a page or report using `resultComponent` (`page` or `report`) and `linkName`.
- For report targets, use `criteriaString` with the `input.searchString` variable for dynamic filtering — follows Deluge conditional operator syntax (see [filters-sorting.md](../reports/filters-sorting.md)).
- For page targets, pass values via `parameters` (e.g., `variableName=input.search.value`).
- Use `target` (`same-window`, `new-window`, `popup`) to control where results open; `popupWidth` / `popupHeight` apply only when `target="popup"`.
- Container styling: `shape` (`flat`, `rounded`), `style` (`1`–`4`), `bgtype` (`none`, `gallery`, `weburl`), `bgColor`, `bgImage` (image filename for `gallery` or web URL for `weburl`), `overlayColor`, and `paddingTop` / `paddingBottom` / `paddingLeft` / `paddingRight`.
- Title styling: `title`, `titleColor`, `titleSize`, `italicTitle`, `boldTitle`, `fontFamily`.
- Input/button styling: use `<searchbar>` and `<searchbutton>` sub-elements with `color`, `bgColor`, `fontSize`, `italic`, and `bold` (note: `style="1"` has no button, so `<searchbutton>` is ignored).
- Background image: for `fill` and `fit`, `bgImageRepeat` defaults to `no-repeat`; for `tile`, use `no-repeat`, `repeat`, `repeat-x`, or `repeat-y`. `bgHorizontalAlign` and `bgVerticalAlign` apply only for `fill` and `fit`.