# Board — Multi-Layout Data View

## Overview

Boards are **versatile data views** embedded within a page using a dedicated `<board>` ZML element. The `<board>` tag is a standalone element distinct from `<report>` — it does **not** inherit or support report/embed-related attributes.

Boards support **2 layout types** (`grid` and `carousel`) and are structured with mandatory attributes and sub-elements for controlling data grouping, ranking, and presentation.

The `<board>` element is **not** self-closing. It requires mandatory attributes (`layoutType`, `appLinkName`, `formLinkName`) and mandatory sub-elements (`<boardHeader>` and `<boardLayout>`).

**ZML Element:** `<board>` (with mandatory child elements `<boardHeader>` and `<boardLayout>`)

See also: [Feature Catalog in index.md](./index.md#supported-page-features)

---

## ZML Syntax

**File content**: A board `.ds` file contains the full `<board elementName='...'>...</board>` ZML block with `<boardHeader>` and `<boardLayout>` sub-elements.

```xml
<board bgColor="#FFFFFF" bgColorType="solid" padding="0px"
       elementName="Board 5" layoutType="grid" items="1"
       appLinkName="thisapp" formLinkName="Tasks"
       groupBy="Status" rankBy="Priority"
       rankOrder="highestToLowest" rankAggregate="count"
       limit="10"
       criteriaString="Single_Line is not null &amp;&amp; Number &gt;= 1000">
  <boardHeader>
    <pr width="fill" height="fill">
      <pc paddingTop="14px" paddingLeft="15px" paddingRight="15px"
          paddingBottom="14px" width="100%" hAlign="left" vAlign="middle">
        <pr width="auto" height="auto">
          <pc>
            <text color="#000000" size="17px" bold="true"
                  type="Text" value="Board Title" />
          </pc>
        </pr>
      </pc>
    </pr>
  </boardHeader>
  <boardLayout paddingRight="15px" paddingBottom="14px"
               paddingLeft="15px" paddingTop="2px" itemGap="10px">
    <pr width="fill" height="fill">
      <pc padding="10px" borderColor="#F2F2F2" borderWidth="1px"
          width="100%" hAlign="left" vAlign="middle" cornerRadius="12px">
        <pr width="auto" height="auto">
          <pc>
            <text color="#000000" size="19px" bold="true"
                  type="boardData" lineHeight="26" numOfLines="1"
                  value="rank" />
          </pc>
          <pc>
            <text color="#000000" size="16px"
                  type="boardData" lineHeight="22" numOfLines="1"
                  value="groupedField" />
          </pc>
          <pc>
            <text color="theme" size="17px" bold="true"
                  type="boardData" lineHeight="23" numOfLines="1"
                  value="rankAggregate" />
          </pc>
        </pr>
      </pc>
    </pr>
  </boardLayout>
</board>
```

---

## Supported Layout Types

The `layoutType` attribute determines how board data is visually rendered. There are **2 supported layout types**:

| Layout Type | `layoutType` Value | Description                                                                   | Best For                                         |
|-------------|--------------------|---------------------------------------------------------------------------    |--------------------------------------------------|
| Grid        | `grid`             | Records arranged in a structured grid layout with grouping and ranking. Supports `items` attribute to control number of items per row. | Dashboards, grouped data overviews, KPI views, leaderboards |
| Carousel    | `carousel`         | Records displayed in a horizontally scrollable carousel with navigation       | Featured items, highlights, rotating showcases   |

---

## Attributes

### Board Element — `<board>`

The `<board>` element accepts styling attributes, data source attributes, and data control attributes. Report/embed attributes (`showAdd`, `showEdit`, `showDelete`, `showSearch`, `showDuplicate`, `showPrint`, `showExport`, `showHeader`, `showFooter`, `height`, `linkName`) are **not** supported on `<board>`.

#### Styling Attributes

| Attribute         | Type     | Required | Description                                                          |
|-------------------|----------|----------|----------------------------------------------------------------------|
| `bgtype`          | String   | No       | Background type of the board. Possible values: `none` (default), `gallery`, `weburl` |
| `bgImage`         | String   | No       | Background image source. Provide an absolute URL when `bgtype='weburl'` (e.g., `https://example.com/bg.jpg`); provide a filename when `bgtype='gallery'` (e.g., `image.png`). Not required when `bgtype='none'`. |
| `bgImagePosition`   | String | No       | How the background image is positioned. Possible values: `fill`, `fit`, `tile`. Not required when `bgtype='none'`. |
| `bgImageRepeat`     | String | No       | Background image repeat behavior. Possible values: `repeat`, `repeat-x`, `repeat-y`, `no-repeat`. Applicable only when `bgImagePosition='tile'`. |
| `bgHorizontalAlign` | String | No       | Horizontal alignment of the background image. Possible values: `left`, `center`, `right`. Not applicable when `bgImagePosition='tile'`. |
| `bgVerticalAlign`   | String | No       | Vertical alignment of the background image. Possible values: `top`, `center`, `bottom`. Not applicable when `bgImagePosition='tile'`. |
| `overlayColor`      | String | No       | Overlay color applied on top of the background image, in RGBA format (e.g., `rgba(31, 88, 184, 0.5)`). Not applicable when `bgtype='none'`. |
| `bgColor`         | String   | No       | Background color of the board (e.g., `#FFFFFF`, `#F7F7F7`)           |
| `bgColorType`     | String   | No       | Background color type (e.g., `solid`)                                |
| `padding`         | String   | No       | Overall padding for the board (e.g., `0px`)                          |
| `paddingTop`      | String   | No       | Top padding. Default: `0px`. Use for more specific padding control.  |
| `paddingLeft`     | String   | No       | Left padding. Default: `0px`. Use for more specific padding control. |
| `paddingRight`    | String   | No       | Right padding. Default: `0px`. Use for more specific padding control. |
| `paddingBottom`   | String   | No       | Bottom padding. Default: `0px`. Use for more specific padding control. |
| `elementName`     | String   | No       | Unique identifier/name for the board element (e.g., `Board 5`)       |

#### Data Source Attributes

| Attribute         | Type     | Required | Description                                                          |
|-------------------|----------|----------|----------------------------------------------------------------------|
| `layoutType`      | String   | **Yes**  | Board layout type. Possible values: `grid`, `carousel`               |
| `items`           | String   | No       | Number of items (columns) per row in grid layout. Maximum value is `3` (e.g., `1`, `2`, `3`). Applicable only when `layoutType` is `grid`. Not used for `carousel`. |
| `appLinkName`     | String   | **Yes**  | Link name of the application containing the data source form (e.g., `thisapp` for current app) |
| `formLinkName`    | String   | **Yes**  | Link name of the form whose records are displayed on the board       |

#### Data Control Attributes

| Attribute         | Type     | Required | Description                                                          |
|-------------------|----------|----------|----------------------------------------------------------------------|
| `groupBy`         | String   | No       | Field link name used to group records into sections. Supported fields: radio, dropdown, single-select lookup, single-select lookup's child components (radio & dropdown), checkbox, and decision box. Also supports sub-field notation for address fields (e.g., `Address.country`). |
| `rankBy`          | String   | No       | Field link name used to rank/order records within groups. Only required when ranking is needed — if records can be shown in any order, omit both `rankBy` and `rankAggregate`. Supported fields depend on `rankAggregate`: **sum / avg** → Number components (Number, Percentage, Currency, Formula(value as Number), and lookup fields of Number components); **min / max** → Number components and Time components (Date, DateTime, Formula(value as Time), and lookup fields of Date/DateTime components); **count** → must be `ID`; **distinctCount** → all fields except composite, single-select, multi-select, and subform components (for single-select lookup fields, all lookup-related fields except composite, single-select, multi-select, and subform are supported). Must always be specified together with `rankAggregate` — never include one without the other. |
| `rankOrder`       | String   | No       | Rank direction. Possible values: `highestToLowest`, `lowestToHighest` |
| `rankAggregate`   | String   | No       | Aggregate function applied to the rank field. Only required when ranking is needed — omit together with `rankBy` if ranking is not required. Possible values: `count`, `sum`, `avg`, `min`, `max`, `distinctCount`. Must always be specified together with `rankBy` — never include one without the other. |
| `limit`           | Integer  | No       | Maximum number of records/groups displayed on the board. Maximum value is `15`. |
| `criteriaString`  | String   | No       | Filter criteria for the source records. See [`filters-sorting.md`](../reports/filters-sorting.md) for syntax and supported operators. |

### Board Header Sub-Element — `<boardHeader>` (Mandatory)

The `<boardHeader>` element is a **required child** of `<board>`. It defines the board's header section and contains a **layout structure** using the same `<pr>`/`<pc>` grid system as panels. The header is **not** self-closing — it contains child layout elements for rendering the title and any other header content.

```xml
<boardHeader>
  <pr width="fill" height="fill">
    <pc paddingTop="14px" paddingLeft="15px" paddingRight="15px"
        paddingBottom="14px" width="100%" hAlign="left" vAlign="middle">
      <pr width="auto" height="auto">
        <pc>
          <text color="#000000" size="17px" bold="true"
                type="Text" value="Board Title" />
        </pc>
      </pr>
    </pc>
  </pr>
</boardHeader>
```

The `<boardHeader>` uses nested `<pr>` (panel row) and `<pc>` (panel column) elements to lay out its content. Inside these containers, `<text>` and `<image>` elements display the board title, icons, and any additional header content.

**Header `<pc>` layout attributes:**

| Attribute         | Type     | Description                                                          |
|-------------------|----------|----------------------------------------------------------------------|
| `paddingTop`      | String   | Top padding (e.g., `14px`, `10px`)                                   |
| `paddingBottom`   | String   | Bottom padding                                                       |
| `paddingLeft`     | String   | Left padding                                                         |
| `paddingRight`    | String   | Right padding                                                        |
| `padding`         | String   | Shorthand for uniform padding on all sides                           |
| `width`           | String   | Column width (e.g., `100%`, `40%`, `60%`)                            |
| `hAlign`          | String   | Horizontal alignment. Possible values: `left`, `center`, `right`     |
| `vAlign`          | String   | Vertical alignment. Possible values: `top`, `middle`, `bottom`       |
| `bgColor`         | String   | Background color for the header section                              |

**Header `<pr>` layout attributes:**

| Attribute         | Type     | Description                                                          |
|-------------------|----------|----------------------------------------------------------------------|
| `width`           | String   | Row width. Possible values: `fill`, `auto`                           |
| `height`          | String   | Row height. Possible values: `fill`, `auto`                          |

**Header `<text>` attributes:**

| Attribute         | Type     | Description                                                          |
|-------------------|----------|----------------------------------------------------------------------|
| `color`           | String   | Text color (e.g., `#000000`, `#555555`)                              |
| `size`            | String   | Font size (e.g., `15px`, `17px`)                                     |
| `bold`            | String   | Whether text is bold. Possible values: `true`, `false`               |
| `type`            | String   | Text data source type. Possible values: `Text` (static text)         |
| `value`           | String   | The text content to display                                          |
| `marginLeft`      | String   | Left margin                                                          |
| `marginRight`     | String   | Right margin                                                         |

### Board Layout Sub-Element — `<boardLayout>` (Mandatory)

The `<boardLayout>` element is a **required child** of `<board>`. It defines the layout template for each board item/card and controls spacing between items. Like `<boardHeader>`, it contains a **layout structure** using `<pr>`/`<pc>` and board-specific data elements (`<text>` with `type="boardData"`, `<image>`).

**`<boardLayout>` attributes:**

| Attribute         | Type     | Required | Description                                                          |
|-------------------|----------|----------|----------------------------------------------------------------------|
| `paddingTop`      | String   | No       | Top padding of the layout area (e.g., `2px`)                         |
| `paddingBottom`   | String   | No       | Bottom padding (e.g., `14px`)                                        |
| `paddingLeft`     | String   | No       | Left padding (e.g., `15px`)                                          |
| `paddingRight`    | String   | No       | Right padding (e.g., `15px`)                                         |
| `itemGap`         | String   | No       | Gap/spacing between board items (e.g., `10px`, `2px`)                |
| `bgtype`            | String | No       | Background type. Possible values: `none` (default), `gallery`, `weburl` |
| `bgImage`           | String | No       | Background image source. Provide an absolute URL when `bgtype='weburl'`; provide a filename when `bgtype='gallery'`. Not required when `bgtype='none'`. |
| `bgImagePosition`   | String | No       | How the background image is positioned. Possible values: `fill`, `fit`, `tile`. Not required when `bgtype='none'`. |
| `bgImageRepeat`     | String | No       | Background image repeat behavior. Possible values: `repeat`, `repeat-x`, `repeat-y`, `no-repeat`. Applicable only when `bgImagePosition='tile'`. |
| `bgHorizontalAlign` | String | No       | Horizontal alignment of the background image. Possible values: `left`, `center`, `right`. Not applicable when `bgImagePosition='tile'`. |
| `bgVerticalAlign`   | String | No       | Vertical alignment of the background image. Possible values: `top`, `center`, `bottom`. Not applicable when `bgImagePosition='tile'`. |
| `overlayColor`      | String | No       | Overlay color applied on top of the background image, in RGBA format (e.g., `rgba(31, 88, 184, 0.5)`). Not applicable when `bgtype='none'`. |
| `bgColor`           | String | No       | Background color of the layout area (e.g., `#FFFFFF`, `transparent`) |
| `bgColorType`       | String | No       | Background color type. Possible values: `solid`, `noFill`            |

```xml
<boardLayout paddingRight="15px" paddingBottom="14px"
             paddingLeft="15px" paddingTop="2px" itemGap="10px">
  <pr width="fill" height="fill">
    <pc padding="10px" borderColor="#F2F2F2" borderWidth="1px"
        width="100%" hAlign="left" vAlign="middle" cornerRadius="12px">
      <!-- Board item content using <pr>/<pc>/<text>/<image> -->
    </pc>
  </pr>
</boardLayout>
```

**Background image example** — a `<boardLayout>` using a web-URL background image with positioning and alignment:

```xml
<boardLayout bgVerticalAlign="center" bgImagePosition="fill"
             paddingRight="15px" bgImage="https://google.com"
             paddingBottom="14px" paddingLeft="15px" bgColor="transparent"
             paddingTop="2px" bgHorizontalAlign="center" itemGap="10px"
             bgtype="weburl" bgColorType="noFill" bgImageRepeat="no-repeat">
  <pr width="fill" height="fill">
    <pc padding="10px" width="100%" hAlign="left" vAlign="middle"
        cornerRadius="12px">
      <!-- Board item content using <pr>/<pc>/<text>/<image> -->
    </pc>
  </pr>
</boardLayout>
```

**Layout `<pc>` attributes (inside `<boardLayout>`):**

| Attribute         | Type     | Description                                                          |
|-------------------|----------|----------------------------------------------------------------------|
| `padding`         | String   | Shorthand padding (e.g., `10px`, `5px`)                              |
| `paddingTop`      | String   | Top padding                                                          |
| `paddingBottom`   | String   | Bottom padding                                                       |
| `paddingLeft`     | String   | Left padding                                                         |
| `paddingRight`    | String   | Right padding                                                        |
| `width`           | String   | Column width (e.g., `100%`, `70%`, `30%`, `33%`, `34%`, `6%`)       |
| `hAlign`          | String   | Horizontal alignment. Possible values: `left`, `center`, `right`     |
| `vAlign`          | String   | Vertical alignment. Possible values: `top`, `middle`, `bottom`       |
| `borderColor`     | String   | Border color (e.g., `#F2F2F2`)                                       |
| `borderWidth`     | String   | Border width (e.g., `1px`, `0px`)                                    |
| `cornerRadius`    | String   | Border corner radius (e.g., `12px`, `0px`)                           |
| `bgColor`         | String   | Background color                                                     |

---

## Board Data Elements

Inside `<boardLayout>`, `<text>` elements with `type="boardData"` display dynamic data sourced from the board's data configuration. These elements reference computed board values rather than static text.

### Board Data `<text>` — `type="boardData"`

| Attribute         | Type     | Description                                                          |
|-------------------|----------|----------------------------------------------------------------------|
| `type`            | String   | Must be `boardData` to reference dynamic board data                  |
| `value`           | String   | The board data field to display. Possible values: `rank`, `groupedField`, `rankAggregate` |
| `color`           | String   | Text color (e.g., `#000000`, `theme` for theme color)                |
| `size`            | String   | Font size (e.g., `16px`, `19px`, `21px`)                             |
| `bold`            | String   | Whether text is bold. Possible values: `true`, `false`               |
| `lineHeight`      | String   | Line height in pixels (e.g., `22`, `26`, `28`)                       |
| `numOfLines`      | String   | Maximum number of visible text lines (e.g., `1`)                     |
| `marginLeft`      | String   | Left margin                                                          |
| `marginBottom`    | String   | Bottom margin                                                        |
| `marginRight`     | String   | Right margin                                                         |

**Board data `value` reference:**

| `value`            | Description                                                                     |
|--------------------|---------------------------------------------------------------------------------|
| `rank`             | The rank/position number of the item based on `rankBy` and `rankOrder`           |
| `groupedField`     | The display value of the field specified in the `groupBy` attribute               |
| `rankAggregate`    | The computed aggregate value from the `rankAggregate` function applied to `rankBy` |

### Static `<text>` — `type="Text"`

Static text elements inside `<boardLayout>` use `type="Text"` and display fixed content (labels, units, descriptions).

```xml
<text color="#555555" size="15px" type="Text" value="Total Bugs Resolved: " />
<text marginLeft="10px" color="theme" size="15px" bold="true" type="Text" value="390" />
```

### `<image>` — Icons in Board Layout

Icons can be placed inside `<boardLayout>` items for visual decoration.

| Attribute         | Type     | Description                                                          |
|-------------------|----------|----------------------------------------------------------------------|
| `type`            | String   | Image type. Possible values: `icon`                                  |
| `value`           | String   | Icon identifier (e.g., `education-books-46`, `shopping-mobile-cart`, `media-1-ticket-76`, `users-single-03`, `ui-1-calendar-grid-58`) |
| `iconType`        | String   | Icon style. Possible values: `outline`                               |
| `width`           | String   | Icon container width (e.g., `36px`, `40px`, `45px`, `48px`)          |
| `height`          | String   | Icon container height (e.g., `36px`, `40px`, `45px`, `48px`)         |
| `size`            | String   | Icon size within the container (e.g., `18px`, `20px`, `22px`)        |
| `color`           | String   | Icon color (e.g., `#000000`)                                         |
| `bgColor`         | String   | Icon background color (e.g., `#F7F7FB`)                              |
| `cornerRadius`    | String   | Makes the icon container circular (e.g., `17px`, `18px`, `20px`, `23px`, `24px`) |
| `borderWidth`     | String   | Border width (e.g., `0px`, `1px`)                                    |
| `marginLeft`      | String   | Left margin                                                          |
| `marginRight`     | String   | Right margin                                                         |
| `marginBottom`    | String   | Bottom margin                                                        |

```xml
<image color="#000000" bgColor="#F7F7FB" width="40px" height="40px"
       type="icon" value="shopping-mobile-cart" size="22px"
       cornerRadius="20px" iconType="outline" />
```

---

## Layout Type Examples

### Example 1 — Grid Board (Single Column with Horizontal Item Layout)

Course completion leaderboard with rank, icon, grouped field, and static label in a horizontal row per item:

```xml
<board bgColor="#FFFFFF" bgColorType="solid" padding="0px"
       elementName="Board 5" layoutType="grid" items="1"
       appLinkName="thisapp" formLinkName="All_Fields_Form"
       rankBy="Number" rankOrder="highestToLowest" rankAggregate="avg"
       limit="5" groupBy="Address.country"
       criteriaString="Single_Line is not null &amp;&amp; Number &gt;= 1000">
  <boardHeader>
    <pr width="fill" height="fill">
      <pc paddingTop="14px" paddingLeft="15px" paddingRight="15px"
          paddingBottom="14px" width="100%" hAlign="left" vAlign="middle">
        <pr width="auto" height="auto">
          <pc>
            <text color="#000000" size="17px" bold="true"
                  type="Text" value="Course Completion by Department" />
          </pc>
        </pr>
      </pc>
    </pr>
  </boardHeader>
  <boardLayout paddingRight="15px" paddingBottom="14px"
               paddingLeft="15px" paddingTop="2px" itemGap="10px">
    <pr width="fill" height="fill">
      <pc paddingLeft="20px" paddingRight="20px" borderColor="#F2F2F2"
          borderWidth="1px" width="100%" hAlign="center" vAlign="middle"
          cornerRadius="12px">
        <pr width="fill" height="fill">
          <pc paddingTop="10px" paddingBottom="10px" width="70%"
              hAlign="left" vAlign="middle">
            <pr width="auto" height="auto">
              <pc>
                <text color="#000000" size="19px" bold="true"
                      type="boardData" lineHeight="26" numOfLines="1"
                      value="rank" />
              </pc>
              <pc>
                <image marginLeft="20px" color="#000000" bgColor="#F7F7FB"
                       width="36px" height="36px" type="icon"
                       value="education-books-46" size="20px"
                       cornerRadius="18px" iconType="outline" />
              </pc>
              <pc>
                <text marginLeft="15px" color="#000000" size="16px"
                      type="boardData" lineHeight="22" numOfLines="1"
                      value="groupedField" />
              </pc>
            </pr>
          </pc>
          <pc paddingTop="10px" paddingBottom="10px" width="30%"
              hAlign="right" vAlign="middle">
            <pr width="auto" height="auto">
              <pc>
                <text color="theme" size="17px" bold="true"
                      type="Text" value="Text" />
              </pc>
            </pr>
          </pc>
        </pr>
      </pc>
    </pr>
  </boardLayout>
</board>
```

### Example 2 — Grid Board (Two-Column Card Layout)

Order status cards in a 2-column grid with icon, grouped field name, and aggregate value stacked vertically:

```xml
<board bgColor="#FFFFFF" bgColorType="solid" padding="0px"
       elementName="Board 5" layoutType="grid" items="2"
       appLinkName="thisapp" formLinkName="All_Fields_Form"
       rankBy="ID" rankOrder="highestToLowest" rankAggregate="count"
       limit="3" groupBy="Dropdown">
  <boardHeader>
    <pr width="fill" height="fill">
      <pc paddingTop="14px" paddingLeft="15px" paddingRight="15px"
          paddingBottom="14px" width="100%" hAlign="left" vAlign="middle">
        <pr width="auto" height="auto">
          <pc>
            <text color="#000000" size="16px" bold="true"
                  type="Text" value="Order Status" />
          </pc>
        </pr>
      </pc>
    </pr>
  </boardHeader>
  <boardLayout paddingRight="15px" paddingBottom="14px"
               paddingLeft="15px" paddingTop="2px" itemGap="10px">
    <pr width="fill" height="fill">
      <pc padding="10px" borderColor="#F2F2F2" borderWidth="1px"
          width="100%" hAlign="left" vAlign="middle" cornerRadius="12px">
        <pr width="auto" height="auto">
          <pc padding="5px">
            <pr>
              <pc>
                <image marginBottom="10px" borderWidth="0px" color="#000000"
                       bgColor="#F7F7FB" width="40px" height="40px"
                       type="icon" value="shopping-mobile-cart" size="22px"
                       cornerRadius="20px" iconType="outline" />
              </pc>
            </pr>
            <pr>
              <pc>
                <text marginBottom="10px" color="#000000" size="16px"
                      type="boardData" lineHeight="22" numOfLines="1"
                      value="groupedField" />
              </pc>
            </pr>
            <pr>
              <pc>
                <text color="theme" size="21px" bold="true"
                      type="boardData" lineHeight="28" numOfLines="1"
                      value="rankAggregate" />
              </pc>
            </pr>
          </pc>
        </pr>
      </pc>
    </pr>
  </boardLayout>
</board>
```

### Example 3 — Carousel Board

Tickets sold by region in a carousel with icon, rank, grouped field, and aggregate stacked vertically:

```xml
<board bgColor="#FFFFFF" bgColorType="solid" padding="0px"
       elementName="Board 5" layoutType="carousel"
       appLinkName="thisapp" formLinkName="All_Fields_Form"
       rankBy="Number" rankOrder="highestToLowest" rankAggregate="sum"
       limit="10" groupBy="Radio">
  <boardHeader>
    <pr width="fill" height="fill">
      <pc paddingTop="14px" paddingLeft="15px" paddingRight="15px"
          paddingBottom="14px" width="100%" hAlign="center" vAlign="middle">
        <pr width="auto" height="auto">
          <pc>
            <text color="#000000" size="15px" bold="true"
                  type="Text" value="Tickets Sold by Region" />
          </pc>
        </pr>
      </pc>
    </pr>
  </boardHeader>
  <boardLayout paddingRight="15px" paddingBottom="14px"
               paddingLeft="15px" paddingTop="2px" itemGap="10px">
    <pr width="fill" height="fill">
      <pc padding="10px" borderColor="#F2F2F2" borderWidth="1px"
          width="100%" vAlign="middle" cornerRadius="12px">
        <pr width="auto" height="auto">
          <pc padding="5px">
            <pr>
              <pc>
                <image marginBottom="15px" color="#000000" bgColor="#F7F7FB"
                       width="48px" height="48px" type="icon"
                       value="media-1-ticket-76" size="20px"
                       cornerRadius="24px" iconType="outline" />
              </pc>
            </pr>
            <pr>
              <pc>
                <text marginLeft="0px" marginBottom="15px" color="#000000"
                      size="19px" bold="true" type="boardData"
                      lineHeight="26" numOfLines="1" value="rank" />
              </pc>
            </pr>
            <pr>
              <pc>
                <text marginBottom="15px" color="#000000" size="16px"
                      type="boardData" lineHeight="22" numOfLines="1"
                      value="groupedField" />
              </pc>
            </pr>
            <pr>
              <pc>
                <text color="theme" size="17px" bold="true"
                      type="boardData" lineHeight="23" numOfLines="1"
                      value="rankAggregate" />
              </pc>
            </pr>
          </pc>
        </pr>
      </pc>
    </pr>
  </boardLayout>
</board>
```

### Example 4 — Grid Board (Leaderboard Style with Custom Background)

Project leaderboard with grouped field and aggregate on the left, large rank number on the right, using a custom background color and no item gap borders:

```xml
<board bgColor="#F7F7F7" bgColorType="solid" padding="0px"
       elementName="Board 5" layoutType="grid" items="1"
       appLinkName="thisapp" formLinkName="All_Fields_Form"
       rankBy="Number" rankOrder="highestToLowest" rankAggregate="max"
       limit="3" groupBy="Radio">
  <boardHeader>
    <pr width="fill" height="fill">
      <pc bgColor="#FFFFFF" width="100%" hAlign="left" vAlign="middle">
        <pr width="fill" height="fill">
          <pc padding="10px" width="100%">
            <pr width="auto" height="auto">
              <pc>
                <text color="#000000" size="15px" bold="true"
                      type="Text" value="Project Leaderboard" />
              </pc>
            </pr>
          </pc>
        </pr>
      </pc>
    </pr>
  </boardHeader>
  <boardLayout paddingTop="2px" itemGap="2px">
    <pr width="fill" height="fill">
      <pc paddingLeft="10px" paddingRight="10px" bgColor="#FFFFFF"
          width="100%" hAlign="center" cornerRadius="0px">
        <pr width="fill" height="fill">
          <pc padding="10px" width="70%" hAlign="left">
            <pr width="auto" height="auto">
              <pc padding="5px">
                <pr>
                  <pc>
                    <text marginBottom="10px" color="#000000" size="17px"
                          bold="true" type="boardData" lineHeight="23"
                          numOfLines="1" value="groupedField" />
                  </pc>
                </pr>
                <pr>
                  <pc>
                    <text marginBottom="0px" color="theme" size="15px"
                          type="boardData" lineHeight="20" numOfLines="1"
                          value="rankAggregate" />
                  </pc>
                </pr>
              </pc>
            </pr>
          </pc>
          <pc padding="10px" width="30%" hAlign="right">
            <pr width="auto" height="auto">
              <pc>
                <text color="#000000" size="32px" bold="true"
                      type="boardData" lineHeight="43" numOfLines="1"
                      value="rank" />
              </pc>
            </pr>
          </pc>
        </pr>
      </pc>
    </pr>
  </boardLayout>
</board>
```

### Example 5 — Grid Board (Table-Style without `rankBy`)

Bug report table-style layout with rank, icon, grouped field, and multiple static text columns. Demonstrates usage **without** `rankBy` or `rankAggregate` — only `rankOrder` and `limit` are specified. Also demonstrates a multi-column header with title and summary text:

```xml
<board bgColor="#F7F7F7" bgColorType="solid" padding="0px"
       elementName="Board 5" layoutType="grid" items="1"
       appLinkName="thisapp" formLinkName="All_Fields_Form"
       rankOrder="lowestToHighest" limit="15"
       groupBy="Address.country">
  <boardHeader>
    <pr width="fill" height="fill">
      <pc paddingLeft="10px" paddingRight="10px" bgColor="#F7F7F7"
          width="100%" hAlign="left" cornerRadius="0px">
        <pr width="fill" height="fill">
          <pc padding="10px" width="40%" hAlign="left" vAlign="middle">
            <pr width="auto" height="auto">
              <pc>
                <text color="#000000" size="15px" bold="true"
                      type="Text" value="Bug Report" />
              </pc>
            </pr>
          </pc>
          <pc paddingRight="10px" width="60%" hAlign="right" vAlign="middle">
            <pr width="auto" height="auto">
              <pc>
                <text color="#555555" size="15px"
                      type="Text" value="Total Bugs Resolved: " />
              </pc>
              <pc>
                <text marginLeft="10px" color="theme" size="15px"
                      bold="true" type="Text" value="390" />
              </pc>
            </pr>
          </pc>
        </pr>
      </pc>
    </pr>
  </boardHeader>
  <boardLayout paddingTop="2px" itemGap="2px">
    <pr width="fill" height="fill">
      <pc paddingLeft="10px" paddingRight="10px" bgColor="#FFFFFF"
          width="100%" hAlign="center" vAlign="middle" cornerRadius="0px">
        <pr width="fill" height="fill">
          <pc width="6%" hAlign="center" vAlign="middle">
            <pr width="auto" height="auto">
              <pc>
                <text color="theme" size="19px" bold="true"
                      type="boardData" lineHeight="26" numOfLines="1"
                      value="rank" />
              </pc>
            </pr>
          </pc>
          <pc padding="10px" width="38%" hAlign="left" vAlign="middle">
            <pr width="auto" height="auto">
              <pc>
                <image marginLeft="15px" marginRight="20px" color="#000000"
                       bgColor="#F7F7FB" width="34px" height="34px"
                       type="icon" value="ui-1-calendar-grid-58" size="18px"
                       cornerRadius="17px" iconType="outline" />
              </pc>
              <pc>
                <text color="#000000" size="14px" type="boardData"
                      lineHeight="19" numOfLines="1" value="groupedField" />
              </pc>
            </pr>
          </pc>
          <pc padding="10px" width="30%" hAlign="center" vAlign="middle">
            <pr width="auto" height="auto">
              <pc>
                <text marginRight="10px" color="#000000" size="15px"
                      bold="true" type="Text" value="Text" />
              </pc>
              <pc>
                <text marginRight="10px" color="#555555" size="15px"
                      type="Text" value="bugs" />
              </pc>
            </pr>
          </pc>
          <pc padding="10px" width="26%" hAlign="center" vAlign="middle">
            <pr width="auto" height="auto">
              <pc>
                <text marginRight="10px" color="#000000" size="15px"
                      bold="true" type="Text" value="170" />
              </pc>
              <pc>
                <text color="#555555" size="15px"
                      type="Text" value="resolved" />
              </pc>
            </pr>
          </pc>
        </pr>
      </pc>
    </pr>
  </boardLayout>
</board>
```

### Example 6 — Grid Board (Three-Column Card with Rank, Profile, and Aggregate)

Fitness tracker board with three equal columns showing rank, user profile icon with grouped field, and aggregate value with labels:

```xml
<board bgColor="#FFFFFF" bgColorType="solid" padding="0px"
       elementName="Board 5" layoutType="grid" items="1"
       appLinkName="thisapp" formLinkName="All_Fields_Form"
       rankBy="Added_Time" rankOrder="highestToLowest" rankAggregate="min"
       limit="3" groupBy="Dropdown">
  <boardHeader>
    <pr width="fill" height="fill">
      <pc paddingTop="10px" paddingRight="15px" paddingBottom="14px"
          width="100%" hAlign="left" vAlign="middle">
        <pr width="auto" height="auto">
          <pc>
            <text marginLeft="20px" marginRight="20px" color="#000000"
                  size="17px" bold="true" type="Text"
                  value="Fitness Tracker" />
          </pc>
        </pr>
      </pc>
    </pr>
  </boardHeader>
  <boardLayout paddingRight="15px" paddingBottom="14px"
               paddingLeft="15px" paddingTop="2px" itemGap="10px">
    <pr width="fill" height="fill">
      <pc borderColor="#F2F2F2" borderWidth="1px" width="100%"
          hAlign="center" vAlign="middle" cornerRadius="12px">
        <pr width="fill" height="fill">
          <pc padding="10px" width="33%" hAlign="center" vAlign="middle">
            <pr width="auto" height="auto">
              <pc padding="5px">
                <pr>
                  <pc>
                    <text marginBottom="10px" color="#555555" size="15px"
                          type="Text" value="Rank" />
                  </pc>
                </pr>
                <pr>
                  <pc>
                    <text color="theme" size="19px" bold="true"
                          type="boardData" lineHeight="26" numOfLines="1"
                          value="rank" />
                  </pc>
                </pr>
              </pc>
            </pr>
          </pc>
          <pc padding="10px" width="34%" hAlign="center" vAlign="middle">
            <pr width="auto" height="auto">
              <pc padding="5px">
                <pr>
                  <pc>
                    <image marginBottom="10px" color="#000000" bgColor="#F7F7FB"
                           width="45px" height="45px" type="icon"
                           value="users-single-03" size="20px"
                           cornerRadius="23px" iconType="outline" />
                  </pc>
                </pr>
                <pr>
                  <pc>
                    <text color="#000000" size="16px" type="boardData"
                          lineHeight="22" numOfLines="1"
                          value="groupedField" />
                  </pc>
                </pr>
              </pc>
            </pr>
          </pc>
          <pc padding="10px" width="33%" hAlign="center" vAlign="middle">
            <pr width="auto" height="auto">
              <pc padding="5px">
                <pr>
                  <pc>
                    <text marginBottom="10px" color="#555555" size="15px"
                          type="Text" value="KMS" />
                  </pc>
                </pr>
                <pr>
                  <pc>
                    <text color="theme" size="19px" bold="true"
                          type="boardData" lineHeight="26" numOfLines="1"
                          value="rankAggregate" />
                  </pc>
                </pr>
              </pc>
            </pr>
          </pc>
        </pr>
      </pc>
    </pr>
  </boardLayout>
</board>
```

---

## How Boards Differ from Reports

Boards and embedded reports use **separate ZML elements** with different capabilities:

| Aspect              | `<board>`                                     | `<report>`                                            |
|---------------------|-----------------------------------------------|-------------------------------------------------------|
| **ZML Tag**         | `<board>`                                     | `<report>`                                            |
| **Layout Types**    | 2 types: `grid`, `carousel`                   | Determined by the linked view type                    |
| **Structure**       | Requires `<boardHeader>` and `<boardLayout>` sub-elements with `<pr>`/`<pc>` layout children | Self-closing element                                  |
| **Mandatory Attrs** | `layoutType`, `appLinkName`, `formLinkName`   | `linkName` only                                       |
| **Data Source**     | Specified via `appLinkName` + `formLinkName`  | Specified via `linkName` (linked to existing view)    |
| **Data Control**    | `groupBy`, `rankBy`, `rankOrder`, `rankAggregate`, `limit`, `criteriaString` on `<board>` | `criteriaString` for filtering                       |
| **Visibility Toggles** | Not supported                              | `showAdd`, `showEdit`, `showDelete`, `showSearch`, `showPrint`, `showExport`, `showDuplicate`, `showHeader`, `showFooter` |
| **Sizing**          | Not supported                                 | `height` attribute                                    |
| **View Types**      | Board-specific layouts (grid, carousel)        | List, Calendar, Timeline, Map, Gallery               |
| **Item Template**   | Defined in `<boardLayout>` using `<pr>`/`<pc>` with `<text type="boardData">` and `<image>` | No item template — renders linked view as-is          |

> **Important:** Report/embed attributes such as `showAdd`, `showEdit`, `showDelete`, `showSearch`, `showDuplicate`, `showPrint`, `showExport`, `height`, and `linkName` are **not** supported on `<board>`. These belong exclusively to the `<report>` element.

---

## DS Output

### Example — Grid Board in DS Content

```
page Project_Board
{
    displayname = "Project Board"
    Content="<zml><panel elementName=\"panel_1\" type=\"default\"><pr><pc width=\"100%\"><board bgColor=\"#FFFFFF\" bgColorType=\"solid\" padding=\"0px\" elementName=\"Board 5\" layoutType=\"grid\" items=\"1\" appLinkName=\"thisapp\" formLinkName=\"Tasks\" groupBy=\"Status\" rankBy=\"Priority\" rankOrder=\"highestToLowest\" rankAggregate=\"count\" limit=\"20\"><boardHeader><pr width=\"fill\" height=\"fill\"><pc paddingTop=\"14px\" paddingLeft=\"15px\" paddingRight=\"15px\" paddingBottom=\"14px\" width=\"100%\" hAlign=\"left\" vAlign=\"middle\"><pr width=\"auto\" height=\"auto\"><pc><text color=\"#000000\" size=\"17px\" bold=\"true\" type=\"Text\" value=\"Sprint Board\" \/><\/pc><\/pr><\/pc><\/pr><\/boardHeader><boardLayout paddingRight=\"15px\" paddingBottom=\"14px\" paddingLeft=\"15px\" paddingTop=\"2px\" itemGap=\"10px\"><pr width=\"fill\" height=\"fill\"><pc padding=\"10px\" borderColor=\"#F2F2F2\" borderWidth=\"1px\" width=\"100%\" hAlign=\"left\" vAlign=\"middle\" cornerRadius=\"12px\"><pr width=\"auto\" height=\"auto\"><pc><text color=\"#000000\" size=\"19px\" bold=\"true\" type=\"boardData\" lineHeight=\"26\" numOfLines=\"1\" value=\"rank\" \/><\/pc><pc><text color=\"#000000\" size=\"16px\" type=\"boardData\" lineHeight=\"22\" numOfLines=\"1\" value=\"groupedField\" \/><\/pc><\/pr><\/pc><\/pr><\/boardLayout><\/board><\/pc><\/pr><\/panel><\/zml>"
}
```

### Example — Carousel Board via Page Parameters

```
page Product_Showcase(string Category)
{
    displayname = "Product Showcase"
    Content="<zml><panel elementName=\"panel_1\" type=\"default\"><pr><pc width=\"100%\"><board bgColor=\"#FFFFFF\" bgColorType=\"solid\" padding=\"0px\" elementName=\"Board 5\" layoutType=\"carousel\" appLinkName=\"thisapp\" formLinkName=\"Products\" rankBy=\"Rating\" rankOrder=\"highestToLowest\" rankAggregate=\"avg\" limit=\"10\" groupBy=\"Category\"><boardHeader><pr width=\"fill\" height=\"fill\"><pc paddingTop=\"14px\" paddingLeft=\"15px\" paddingRight=\"15px\" paddingBottom=\"14px\" width=\"100%\" hAlign=\"center\" vAlign=\"middle\"><pr width=\"auto\" height=\"auto\"><pc><text color=\"#000000\" size=\"15px\" bold=\"true\" type=\"Text\" value=\"Products\" \/><\/pc><\/pr><\/pc><\/pr><\/boardHeader><boardLayout paddingRight=\"15px\" paddingBottom=\"14px\" paddingLeft=\"15px\" paddingTop=\"2px\" itemGap=\"10px\"><pr width=\"fill\" height=\"fill\"><pc padding=\"10px\" borderColor=\"#F2F2F2\" borderWidth=\"1px\" width=\"100%\" vAlign=\"middle\" cornerRadius=\"12px\"><pr width=\"auto\" height=\"auto\"><pc><text color=\"theme\" size=\"17px\" bold=\"true\" type=\"boardData\" lineHeight=\"23\" numOfLines=\"1\" value=\"rankAggregate\" \/><\/pc><\/pr><\/pc><\/pr><\/boardLayout><\/board><\/pc><\/pr><\/panel><\/zml>"
    script
    {
        categoryInfo = Categories[Name == input.Category];
    }
}
```

### Example — Board with Criteria String in DS Content

```
page Filtered_Board
{
    displayname = "Filtered Board"
    Content="<zml><panel elementName=\"panel_1\" type=\"default\"><pr><pc width=\"100%\"><board bgColor=\"#FFFFFF\" bgColorType=\"solid\" padding=\"0px\" elementName=\"Board 5\" layoutType=\"grid\" items=\"1\" appLinkName=\"thisapp\" formLinkName=\"All_Fields_Form\" rankBy=\"Number\" rankOrder=\"highestToLowest\" rankAggregate=\"avg\" limit=\"5\" groupBy=\"Address.country\" criteriaString=\"Single_Line is not null &amp;amp;&amp;amp; Number &amp;gt;= 1000\"><boardHeader><pr width=\"fill\" height=\"fill\"><pc paddingTop=\"14px\" paddingLeft=\"15px\" paddingRight=\"15px\" paddingBottom=\"14px\" width=\"100%\" hAlign=\"left\" vAlign=\"middle\"><pr width=\"auto\" height=\"auto\"><pc><text color=\"#000000\" size=\"17px\" bold=\"true\" type=\"Text\" value=\"Filtered Data\" \/><\/pc><\/pr><\/pc><\/pr><\/boardHeader><boardLayout paddingRight=\"15px\" paddingBottom=\"14px\" paddingLeft=\"15px\" paddingTop=\"2px\" itemGap=\"10px\"><pr width=\"fill\" height=\"fill\"><pc padding=\"10px\" width=\"100%\" cornerRadius=\"12px\"><pr width=\"auto\" height=\"auto\"><pc><text type=\"boardData\" value=\"rank\" \/><\/pc><pc><text type=\"boardData\" value=\"groupedField\" \/><\/pc><\/pr><\/pc><\/pr><\/boardLayout><\/board><\/pc><\/pr><\/panel><\/zml>"
}
```

> **Criteria Escaping in DS Content:**
> The `criteriaString` attribute follows the same double-escaping rules as criteria in `<pc>`:
> 1. **XML attribute layer** — `&&` → `&amp;&amp;`, `>=` → `&gt;=`
> 2. **DS string escaping layer** — `&` → `&amp;`
>
> | Raw Criteria Expression | XML-Escaped (in ZML) | DS-Escaped (in Content string) |
> |------------------------|----------------------|-------------------------------|
> | `Single_Line is not null && Number >= 1000` | `Single_Line is not null &amp;&amp; Number &gt;= 1000` | `Single_Line is not null &amp;amp;&amp;amp; Number &amp;gt;= 1000` |

---

## DS Content Processing

| Processing Step | Result |
|-----------------|--------|
| String escaping | Quotes and special characters escaped for DS embedding |
| [Variable conversion](./pageVariables.md) | Variable references in criteria converted to portable link names |

## Related DS Structure Files

- [Embedded Report](./embeddedReport.md) — `<report>` element for report/view embedding (list, calendar, timeline, map, gallery) — separate element, no shared attributes with `<board>`
- [Panel](./panel.md) — Container that holds the board element
- [Image / Icon](./image.md) — `<image>` elements used inside `<boardHeader>` and `<boardLayout>`
- [Text Element](./text.md) — `<text>` elements used inside `<boardHeader>` and `<boardLayout>`
- [Page Parameters](./pageParameters.md) — Parameters used in board criteria
- [DS Output Structure](./dsOutputStructure.md) — Complete DS syntax reference
- [index.md — Feature Catalog](./index.md#supported-page-features) — All supported features

---

## Agent Generation Rules

- MUST have `layoutType` (`grid` or `carousel`), `appLinkName`, and `formLinkName` attributes on `<board>`.
- MUST contain `<boardHeader>` and `<boardLayout>` sub-elements, each with `<pr>`/`<pc>` layout children.
- Use `<text type='boardData'>` inside board layouts for `rank`, `groupedField`, and `rankAggregate` values.
- Supports `groupBy`, `rankBy`, `rankOrder` (`highestToLowest`/`lowestToHighest`), `rankAggregate` (`count`/`sum`/`avg`/`min`/`max`/`distinctCount`), `limit` (maximum `15`), `criteriaString`, and `items` (grid only, maximum `3`).
- `groupBy` supports: radio, dropdown, single-select lookup, single-select lookup's child components (radio & dropdown), checkbox, and decision box. Address sub-fields (e.g., `Address.country`) are also supported.
- `rankBy` and `rankAggregate` are both optional but must always be specified together — never include one without the other.
- `rankBy` supported fields vary by `rankAggregate`: sum/avg → Number components and their lookup fields; min/max → Number and Time components (Date, DateTime, Formula(Time)) and their lookup fields; count → `ID` only; distinctCount → all fields except composite, single-select, multi-select, subform (same exclusion applies to single-select lookup related fields).
