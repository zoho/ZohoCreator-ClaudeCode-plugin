# Panel — Layout Container

## Overview

Panels are the **primary layout containers** in NewPage DS structure. Every visual element on a page lives inside a panel. Panels use a grid system of panel rows (`<pr>`) and panel columns (`<pc>`) to arrange child elements like text, images, buttons, charts, and embedded components.

**ZML Element:** `<panel>`

See also: [Feature Catalog in index.md](./index.md#supported-page-features)

---

## ZML Syntax

**File content**: A panel `.ds` file contains the full `<panel elementName='...'>...</panel>` ZML block (including the panel tag itself) with proper indentation.

```xml
<panel elementName="panel_1">
  <pr>
    <pc width="50%">
      <text ... />
      <button ... />
    </pc>
    <pc width="50%">
      <image ... />
    </pc>
  </pr>
</panel>
```

---

## Panel Attributes

| Attribute       | Type     | Required | Description                                                     |
|-----------------|----------|----------|-----------------------------------------------------------------|
| `elementName`   | String   | Yes      | Unique identifier for the panel (e.g., `panel_1`, `Panel`, `Panel 1`) |
| `type`          | String   | No       | Panel type: `default`, `collapsible`, `tabbed`                  |
| `displayname`   | String   | No       | Human-readable title shown as panel header                      |
| `preset`        | String   | No       | Layout preset reference (see [Panel Presets](#panel-presets))    |
| `bgImage`       | String   | No       | Background image URL or uploaded image reference                |
| `bgOverlay`     | String   | No       | Background overlay color/opacity                                |
| `bgColor`       | String   | No       | Background color (hex code, e.g., `#FFFFFF`)                    |
| `isCollapsed`   | Boolean  | No       | Whether the panel starts collapsed (for `collapsible` type)     |

---

## Grid Structure

### Panel Rows (`<pr>`)

Each `<pr>` defines a horizontal row within the panel.

#### `<pr>` Attributes

| Attribute | Type   | Required | Possible Values        | Description                        |
|-----------|--------|----------|------------------------|------------------------------------|
| `width`   | String | No       | `fill`, `auto`         | Row width mode — `fill` stretches to parent width, `auto` sizes to content |
| `height`  | String | No       | `fill`, `auto`         | Row height mode — `fill` stretches to parent height, `auto` sizes to content |

```xml
<!-- Full-width, full-height row -->
<pr width="fill" height="fill">
  <pc width="100%">...</pc>
</pr>

<!-- Content-sized row -->
<pr width="auto" height="auto">
  <pc>...</pc>
</pr>
```

### Panel Columns (`<pc>`)

Each `<pc>` defines a column within a row. Columns use percentage widths that should sum to 100% per row.

#### `<pc>` Attributes

| Attribute       | Type   | Required | Possible Values                     | Description                                  |
|-----------------|--------|----------|-------------------------------------|----------------------------------------------|
| `width`         | String | No       | Percentage (`50%`, `33%`, `100%`)   | Column width as percentage of the row        |
| `hAlign`        | String | No       | `left`, `center`, `right`           | Horizontal alignment of child content        |
| `vAlign`        | String | No       | `middle`, `top`, `bottom`           | Vertical alignment of child content          |
| `padding`       | String | No       | CSS value (e.g., `20px`, `10px`)    | Uniform padding on all sides                 |
| `paddingTop`    | String | No       | CSS value (e.g., `14px`)            | Top padding only                             |
| `paddingRight`  | String | No       | CSS value (e.g., `15px`)            | Right padding only                           |
| `paddingBottom` | String | No       | CSS value (e.g., `14px`)            | Bottom padding only                          |
| `paddingLeft`   | String | No       | CSS value (e.g., `15px`)            | Left padding only                            |
| `bgColor`       | String | No       | Hex color (e.g., `#FFFFFF`)         | Background color of the column               |
| `cornerRadius`  | String | No       | CSS value (e.g., `12px`)            | Border corner radius                         |
| `borderColor`   | String | No       | Hex color (e.g., `#F2F2F2`)        | Border color                                 |
| `borderWidth`   | String | No       | CSS value (e.g., `1px`)             | Border width                                 |
| `criteria`      | String | No       | Deluge boolean expression           | Conditional visibility — string values must be enclosed in double quotes (`"`), number/boolean values are direct, date values must be enclosed in single quotes (`'`). Logical operators (`&&`) and comparison operators (`<`, `>`) must be HTML-escaped (`&amp;&amp;`, `&lt;`, `&gt;`) since criteria is embedded inside XML attributes |

```xml
<!-- Centered column with padding and background -->
<pc padding="20px" bgColor="#FFFFFF" width="100%" hAlign="center" vAlign="middle">
  ...
</pc>

<!-- Left-aligned column with individual padding -->
<pc paddingTop="14px" paddingLeft="15px" paddingRight="15px" paddingBottom="14px"
    width="100%" hAlign="left" vAlign="middle">
  ...
</pc>

<!-- Column with border styling -->
<pc padding="10px" borderColor="#F2F2F2" borderWidth="1px"
    width="100%" hAlign="left" vAlign="middle" cornerRadius="12px">
  ...
</pc>

<!-- Column with conditional visibility -->
<pc width="50%" criteria="Status == &quot;Active&quot; &amp;&amp; Amount &gt; 1000">
  ...
</pc>
```

---

## Panel Types

| Type          | Description                                               |
|---------------|-----------------------------------------------------------|
| `default`     | Standard panel — always visible                           |
| `collapsible` | Can be collapsed/expanded by the user                     |
| `tabbed`      | Tabbed container — child panels shown as tabs             |

---

## Panel Value Types (Text Element)

The `<text>` element inside panels supports multiple **value types** via the `type` attribute. Each type determines how the displayed value is sourced and what additional attributes are required.

### Text Type Reference

| `type` Value     | Description                                              | Value Format                                                    | Required Extra Attributes |
|------------------|----------------------------------------------------------|-----------------------------------------------------------------|---------------------------|
| `Text`           | Static/literal text string                               | Plain text (e.g., `Open tickets today`, `943`)                  | None |
| `Form Data`      | Aggregate value from a Creator form field                 | `thisapp.<FormLinkName>.<FieldLinkName>.<aggregate>`            | None (criteria optional) |
| `preset`         | Value from a saved preset configuration                   | `thisapp.<FormLinkName>.<PresetName>`                           | None |
| `variable`       | Page variable reference                                   | `${variableName}` (e.g., `${var2Num}`)                          | None |
| `projectsData`   | Count/metric from Zoho Projects                          | Display text (e.g., `Ct ()`)                                    | `portalId`, `projectId`, `countFor`, `projectType`, `connectionLinkName` |

### Form Data Aggregates

When `type="Form Data"`, the `value` attribute uses the format: `thisapp.<FormLinkName>.<FieldLinkName>.<aggregate>`

| Aggregate | Description              | Example Value                                    |
|-----------|--------------------------|--------------------------------------------------|
| `sum`     | Sum of field values       | `thisapp.All_Fields_Form.Number.sum`             |
| `min`     | Minimum field value       | `thisapp.All_Fields_Form.Number.min`             |
| `max`     | Maximum field value       | `thisapp.All_Fields_Form.Number.max`             |
| `avg`     | Average of field values   | `thisapp.All_Fields_Form.Number.avg`             |
| `median`  | Median of field values    | `thisapp.All_Fields_Form.Number.median`          |

### Projects Data Attributes (for `type="projectsData"`)

| Attribute             | Type   | Possible Values              | Description                                          |
|-----------------------|--------|------------------------------|------------------------------------------------------|
| `portalId`            | String | Numeric portal ID            | Zoho Projects portal identifier                      |
| `projectId`           | String | Numeric project ID           | Specific project identifier                          |
| `countFor`            | String | `all`                        | Scope of the count                                   |
| `projectType`         | String | `Tasks`, `Milestones`        | Type of project entity to count                      |
| `connectionLinkName`  | String | Connection link name         | Zoho Projects connection (e.g., `zoho_projects_connection1`) |

### Preset Value

When `type="preset"`, the `value` attribute references a saved preset: `thisapp.<FormLinkName>.<PresetName>`

> **Validation Rule:** The preset name referenced in the `value` attribute must exist in the `Presets` block defined in the application definition. If the preset does not exist, the reference will be invalid and may cause runtime errors.

```xml
<text type="preset" value="thisapp.All_Fields_Form.Preset_For_Sum" />
```

### Variable Value

When `type="variable"`, the `value` attribute uses page variable syntax: `${variableName}`

> **Validation Rule:** The variable name used in the `value` attribute (e.g., `var2Num` in `${var2Num}`) must match a variable declared in the page signature. Only variables defined in the page's parameter list are accessible within the page content.

```xml
<text type="variable" value="${var2Num}" />
```

---

## Text Display Formatting

When text displays numeric values (especially `Form Data`, `preset`, `variable`), additional formatting attributes control how the number is rendered.

### Display Type

| `displayType` Value                            | Description                                                         | Extra Attributes |
|------------------------------------------------|---------------------------------------------------------------------|------------------|
| `actual`                                       | Shows the raw numeric value as-is                                   | None |
| `Fraction with total value in denominator`     | Shows value as a fraction (e.g., `5/20`)                            | None |
| `Percentage against a number`                  | Shows value as a percentage relative to a reference number           | `compareTo` |

### Number Formatting Attributes

| Attribute             | Type   | Possible Values                          | Description                                              |
|-----------------------|--------|------------------------------------------|----------------------------------------------------------|
| `displayType`         | String | `actual`, `Fraction with total value in denominator`, `Percentage against a number` | How the number is displayed |
| `thousandsSeperator`  | String | `LOCALE`, `COMMA`                        | Thousands separator style — `LOCALE` uses user's locale, `COMMA` always uses commas |
| `decimalSeperator`    | String | `DOT`                                    | Decimal separator character                              |
| `numberScale`         | String | `none`, `M`, `B`                         | Scale abbreviation — `none` (full number), `M` (millions), `B` (billions) |
| `decimalPlaces`       | String | Numeric string (e.g., `1`, `2`)          | Number of decimal places to display                      |
| `compareTo`           | String | Numeric string (e.g., `100`)             | Reference number for `Percentage against a number` display type |

```xml
<!-- Actual value with locale thousands separator -->
<text type="Form Data" displayType="actual"
      thousandsSeperator="LOCALE" decimalSeperator="DOT" numberScale="none"
      value="thisapp.All_Fields_Form.Number.sum" />

<!-- Percentage against a compareTo number, scaled to millions -->
<text type="Form Data" displayType="Percentage against a number"
      decimalPlaces="1" thousandsSeperator="COMMA" decimalSeperator="DOT"
      numberScale="M" compareTo="100"
      value="thisapp.All_Fields_Form.Number.avg" />

<!-- Fraction display -->
<text type="Form Data" displayType="Fraction with total value in denominator"
      thousandsSeperator="LOCALE" decimalSeperator="DOT" numberScale="none"
      value="thisapp.All_Fields_Form.Number.max" />

<!-- Billions scale with 2 decimal places -->
<text type="Form Data" displayType="actual"
      decimalPlaces="2" thousandsSeperator="LOCALE" decimalSeperator="DOT"
      numberScale="B"
      value="thisapp.All_Fields_Form.Number.avg" />
```

---

## Text Styling Attributes

| Attribute       | Type    | Possible Values                                      | Description                                |
|-----------------|---------|------------------------------------------------------|--------------------------------------------|
| `color`         | String  | Hex color (e.g., `#333333`, `#0ABB51`)               | Text color                                 |
| `size`          | String  | CSS size (e.g., `16px`, `36px`, `40px`)              | Font size                                  |
| `bold`          | String  | `true`, `false`                                      | Bold text                                  |
| `italic`        | String  | `true`, `false`                                      | Italic text                                |
| `uppercase`     | String  | `true`, `false`                                      | Transform text to uppercase                |
| `underline`     | String  | `true`, `false`                                      | Underline text                             |
| `fontFamily`    | String  | CSS font stack (e.g., `heuristica, tinos, times, serif`) | Font family                            |
| `lineHeight`    | String  | Numeric value (e.g., `22`, `26`)                     | Line height                                |
| `numOfLines`    | String  | Numeric string (e.g., `1`)                           | Maximum number of visible lines (truncation) |
| `margin`        | String  | CSS value (e.g., `0px`, `2px`)                       | Uniform margin on all sides                |
| `marginTop`     | String  | CSS value (e.g., `5px`, `3px`)                       | Top margin                                 |
| `marginRight`   | String  | CSS value (e.g., `5px`, `7px`)                       | Right margin                               |
| `marginBottom`  | String  | CSS value (e.g., `0px`)                              | Bottom margin                              |
| `marginLeft`    | String  | CSS value (e.g., `5px`, `0px`)                       | Left margin                                |
| `padding`       | String  | CSS value (e.g., `0px`, `10px`)                      | Padding around text                        |
| `bgColor`       | String  | Hex color or `transparent`                           | Text element background color              |
| `bgColorType`   | String  | `noFill`, `solid`                                    | Background color mode                      |
| `cornerRadius`  | String  | CSS value (e.g., `0px`, `3px`)                       | Border corner radius of text element       |
| `borderColor`   | String  | Hex color (e.g., `#FF4C2F`, `#7CE1C4`)              | Border color of text element               |
| `borderWidth`   | String  | CSS value (e.g., `0px`, `10px`)                      | Border width of text element               |

```xml
<!-- Fully styled text with all decorations -->
<text color="#A0E7D1" size="40px" uppercase="true" underline="true"
      bold="true" italic="true" fontFamily="heuristica, tinos, times, serif"
      type="Text" bgColor="transparent" bgColorType="noFill"
      cornerRadius="3px" borderColor="#7CE1C4" borderWidth="10px"
      margin="2px" padding="10px" value="943" />

<!-- Simple styled text -->
<text color="#333333" size="16px" type="Text" value="Open tickets today" />

<!-- Bold large colored text -->
<text marginTop="2px" color="#0ABB51" size="36px" bold="true"
      type="Text" value="120" />
```

---

## Text Click Actions

Text elements can trigger navigation actions when clicked. The `action` attribute determines the action type, and additional attributes provide the target details.

| `action` Value      | Description                            | Required Attributes                                   |
|---------------------|----------------------------------------|-------------------------------------------------------|
| `OpenForm`          | Opens a Creator form                   | `componentLinkName` (form link name), `target`        |
| `OpenReport`        | Opens a Creator report/view            | `componentLinkName` (report link name), `target`, optional `parameters` |
| `OpenPage`          | Opens a Creator page                   | `componentLinkName` (page link name), `target`        |
| `OpenURL`           | Opens an external URL                  | `url`, `target`                                       |
| `ExecuteFunction`   | Executes a Deluge function             | `functionName`, optional `successMsg`, optional `executeWorkflow`, `confirmationMsg`, `confirmButtonText`, `cancelButtonText` |

> **Validation Rule:** For `OpenForm`, `OpenReport`, `OpenPage`, and `ExecuteFunction` actions, the `componentLinkName` or `functionName` must reference a valid component link name that exists in the application. Ensure that:
> - For `OpenForm`: The form link name exists in the application's forms
> - For `OpenReport`: The report link name exists in the application's reports/views
> - For `OpenPage`: The page link name exists in the application's pages
> - For `ExecuteFunction`: The function name exists in the application's Deluge functions

### Action Attributes

| Attribute           | Type   | Possible Values                             | Description                                              |
|---------------------|--------|---------------------------------------------|----------------------------------------------------------|
| `action`            | String | `OpenForm`, `OpenReport`, `OpenPage`, `OpenURL`, `ExecuteFunction` | Click action type |
| `componentLinkName` | String | Form/Report/Page link name                  | Target component link name (for `OpenForm`, `OpenReport`, `OpenPage`) |
| `target`            | String | `new-window`, `same-window`, `popup`        | Where to open the target                                 |
| `url`               | String | Full URL string                             | Target URL (for `OpenURL`)                               |
| `functionName`      | String | Deluge function name                        | Function to execute (for `ExecuteFunction`)              |
| `parameters`        | String | `FieldName==${expression}` format           | URL parameters for pre-filling (for `OpenReport`)        |
| `successMsg`        | String | Plain text message                          | Success message after function execution                 |
| `executeWorkflow`   | String | `afterConfirmation`                         | Execution workflow — when set to `afterConfirmation`, shows a confirmation dialog before executing the function (for `ExecuteFunction`) |
| `confirmationMsg`   | String | Plain text message                          | Message displayed in the confirmation dialog (for `ExecuteFunction` with `executeWorkflow="afterConfirmation"`) |
| `confirmButtonText` | String | Button label text (e.g., `Proceed`, `Yes`) | Label for the confirm button in the confirmation dialog (for `ExecuteFunction` with `executeWorkflow="afterConfirmation"`) |
| `cancelButtonText`  | String | Button label text (e.g., `Cancel`, `No`)   | Label for the cancel button in the confirmation dialog (for `ExecuteFunction` with `executeWorkflow="afterConfirmation"`) |

```xml
<!-- Open a form in new window -->
<text action="OpenForm" componentLinkName="All_Fields_Form" target="new-window"
      type="Text" value="New employees this month" />

<!-- Open a report with parameters -->
<text action="OpenReport" parameters="Email==${zoho.loginuserid}"
      componentLinkName="All_Fields_Form_Report" target="new-window"
      type="Form Data" value="thisapp.All_Fields_Form.Number.sum" />

<!-- Open a page -->
<text action="OpenPage" componentLinkName="Board_Layouts" target="new-window"
      type="Form Data" value="thisapp.All_Fields_Form.Number.avg" />

<!-- Open external URL -->
<text action="OpenURL" url="https://google.com" target="new-window"
      type="Text" value="943" />

<!-- Execute function with success message -->
<text action="ExecuteFunction" functionName="connectionTest"
      successMsg="Successful Submission"
      type="Form Data" value="thisapp.All_Fields_Form.Number.min" />

<!-- Execute function with confirmation dialog -->
<text action="ExecuteFunction" executeWorkflow="afterConfirmation"
      confirmationMsg="Are you sure?" confirmButtonText="Proceed" cancelButtonText="Cancel"
      functionName="SampleFunction" successMsg="Processed after confirmation"
      marginLeft="0px" marginRight="5px" marginBottom="0px" marginTop="5px"
      padding="0px" color="#FF0048" size="36px" bold="true"
      type="Text" bgColor="transparent" bgColorType="noFill"
      cornerRadius="0px" borderColor="#FF0048" borderWidth="0px"
      value="10" />
```

### ExecuteFunction with Confirmation Dialog

When `action="ExecuteFunction"`, you can optionally show a **confirmation dialog** before the function is executed. This is useful for destructive or important actions where the user should explicitly confirm before proceeding.

Set `executeWorkflow="afterConfirmation"` to enable this behavior. When the user clicks the text element, a confirmation dialog appears with a customizable message, confirm button, and cancel button. The function executes only if the user clicks the confirm button.

#### Confirmation Attributes

| Attribute           | Type   | Required | Description                                                                 |
|---------------------|--------|----------|-----------------------------------------------------------------------------|
| `executeWorkflow`   | String | Yes      | Set to `afterConfirmation` to enable the confirmation dialog                |
| `confirmationMsg`   | String | Yes      | The message displayed in the confirmation dialog (e.g., `Are you sure?`)    |
| `confirmButtonText` | String | Yes      | Label for the confirm/proceed button (e.g., `Proceed`, `Yes`, `Confirm`)    |
| `cancelButtonText`  | String | Yes      | Label for the cancel/dismiss button (e.g., `Cancel`, `No`, `Dismiss`)       |
| `functionName`      | String | Yes      | The Deluge function to execute after confirmation                           |
| `successMsg`        | String | No       | Success message displayed after the function executes successfully           |

#### Example

```xml
<!-- Text that shows a confirmation dialog before executing a function -->
<text action="ExecuteFunction" executeWorkflow="afterConfirmation"
      confirmationMsg="Are you sure?" confirmButtonText="Proceed" cancelButtonText="Cancel"
      functionName="SampleFunction" successMsg="Processed after confirmation"
      marginLeft="0px" marginRight="5px" marginBottom="0px" marginTop="5px"
      padding="0px" color="#FF0048" size="36px" bold="true"
      type="Text" bgColor="transparent" bgColorType="noFill"
      cornerRadius="0px" borderColor="#FF0048" borderWidth="0px"
      value="10" />
```

> **Note:** All standard [text styling attributes](#text-styling-attributes) (`color`, `size`, `bold`, `margin*`, `padding`, `bgColor`, `bgColorType`, `cornerRadius`, `borderColor`, `borderWidth`, etc.) and [text value types](#text-type-reference) (`type`, `value`) are fully supported alongside the confirmation workflow attributes.

---

## Criteria Value Quoting Rules

When specifying values in `criteria` or `criteriaString` attributes, follow these quoting rules:

| Value Type   | Quoting Rule                          | Example (in ZML attribute)                            |
|-------------|---------------------------------------|-------------------------------------------------------|
| **String**  | Enclosed in double quotes (`"`)       | `Status == &quot;Active&quot;`                         |
| **Number**  | Direct value (no quotes)              | `Amount &gt; 1000`                                     |
| **Boolean** | Direct value (no quotes)              | `Active == true`                                       |
| **Date**    | Enclosed in single quotes (`'`)       | `Created_Date == &apos;01-Jan-2024&apos;`                        |

> **Note:** Inside XML attributes, double quotes must be XML-escaped as `&quot;` and single quotes must be XML-escaped as `&apos;`. In DS Content strings, the escaping is further doubled — see [Criteria Escaping in DS Content](#ds-output) below.

---

## Text with Criteria Filtering

`Form Data` text elements support a `criteria` attribute to filter the aggregate calculation. Criteria uses Deluge boolean expressions with XML-escaped operators.

```xml
<text type="Form Data" displayType="Fraction with total value in denominator"
      criteria="Number &lt;= 10 &amp;&amp; Email is not null"
      value="thisapp.All_Fields_Form.Number.max" />
```

---

## Image Attributes in Panels

The `<image>` element inside panels supports icon rendering with background shapes.

| Attribute      | Type   | Possible Values                          | Description                                 |
|----------------|--------|------------------------------------------|---------------------------------------------|
| `type`         | String | `icon`                                   | Image type                                  |
| `value`        | String | Icon name from the [Icons Library](../icons/index.md) (e.g., `media-1-ticket-76`, `business-gold`, `business-chart-bar-33`) | Icon identifier — must be a valid icon from the icons documentation |
| `iconType`     | String | `solid`, `outline`                       | Icon fill style                             |
| `size`         | String | CSS value (e.g., `22px`, `24px`, `32px`) | Icon size                                   |
| `color`        | String | Hex color (e.g., `#FFFFFF`)              | Icon color                                  |
| `bgColor`      | String | Hex color (e.g., `#0ABB51`, `#2A70E7`)  | Background color behind the icon            |
| `width`        | String | CSS value (e.g., `40px`, `52px`)         | Container width                             |
| `height`       | String | CSS value (e.g., `40px`, `52px`)         | Container height                            |
| `cornerRadius` | String | CSS value (e.g., `20px`, `26px`)         | Border radius (use half of width/height for circle) |
| `marginTop`    | String | CSS value (e.g., `5px`)                  | Top margin                                  |
| `marginRight`  | String | CSS value (e.g., `7px`)                  | Right margin                                |
| `marginLeft`   | String | CSS value (e.g., `7px`)                  | Left margin                                 |

> **Icon Values:** The `value` attribute must use an icon identifier from the [Icons Documentation](../icons/index.md). Read only the icon categories relevant to your app's domain.

```xml
<!-- Circular icon with green background -->
<image color="#FFFFFF" bgColor="#0ABB51" width="52px" height="52px"
       type="icon" value="media-1-ticket-76" size="32px"
       cornerRadius="26px" iconType="solid" />

<!-- Smaller circular icon with blue background -->
<image color="#FFFFFF" bgColor="#2A70E7" width="52px" height="52px"
       type="icon" value="business-gold" size="24px"
       cornerRadius="26px" iconType="solid" />

<!-- Icon with margin spacing -->
<image marginRight="7px" color="#FFFFFF" bgColor="#2A70E7"
       width="52px" height="52px" type="icon" value="business-gold"
       size="24px" cornerRadius="26px" iconType="solid" />
```

## Panel Layout Patterns

Common layout patterns extracted from real-world panel configurations:

### Pattern 1 — Centered Stat Card (Icon Top)

Icon on top, value below, label at bottom. All centered.

```xml
<panel elementName="Panel">
  <pr width="fill" height="fill">
    <pc padding="20px" bgColor="#FFFFFF" width="100%" hAlign="center" vAlign="middle">
      <pr width="auto" height="auto">
        <pc>
          <pr><pc>
            <image color="#FFFFFF" bgColor="#0ABB51" width="52px" height="52px"
                   type="icon" value="media-1-ticket-76" size="32px"
                   cornerRadius="26px" iconType="solid" />
          </pc></pr>
          <pr><pc>
            <text marginTop="5px" color="#333333" size="16px"
                  type="Text" value="Open tickets today" />
          </pc></pr>
          <pr><pc>
            <text marginTop="2px" color="#0ABB51" size="36px" bold="true"
                  type="Text" value="120" />
          </pc></pr>
        </pc>
      </pr>
    </pc>
  </pr>
</panel>
```

### Pattern 2 — Icon Left, Content Right

Icon on the left side, label and value stacked on the right.

```xml
<panel elementName="Panel 4">
  <pr width="fill" height="fill">
    <pc padding="20px" bgColor="#FFFFFF" width="100%" hAlign="center" vAlign="middle">
      <pr width="auto" height="auto">
        <pc>
          <image marginRight="7px" color="#FFFFFF" bgColor="#2A70E7"
                 width="52px" height="52px" type="icon" value="business-gold"
                 size="24px" cornerRadius="26px" iconType="solid" />
        </pc>
        <pc padding="5px" hAlign="left">
          <pr><pc hAlign="left">
            <text color="#333333" size="16px" type="Text" value="Deals won" />
          </pc></pr>
          <pr><pc hAlign="left">
            <text marginTop="2px" color="#2A70E7" size="36px" bold="true"
                  type="Text" value="943" />
          </pc></pr>
        </pc>
      </pr>
    </pc>
  </pr>
</panel>
```

### Pattern 3 — Content Left, Icon Right

Value and label on the left, icon on the right. Uses `hAlign="right"` on the content column.

```xml
<panel elementName="Panel 6">
  <pr width="fill" height="fill">
    <pc padding="20px" bgColor="#FFFFFF" width="100%" hAlign="center" vAlign="middle">
      <pr width="auto" height="auto">
        <pc padding="5px" hAlign="right">
          <pr><pc>
            <text color="#333333" size="16px" type="Text" value="All requests" />
          </pc></pr>
          <pr><pc>
            <text marginTop="3px" color="#00D9B1" size="36px" bold="true"
                  type="Form Data" displayType="Fraction with total value in denominator"
                  thousandsSeperator="LOCALE" decimalSeperator="DOT" numberScale="none"
                  criteria="Number &lt;= 10 &amp;&amp; Email is not null"
                  value="thisapp.All_Fields_Form.Number.max" />
          </pc></pr>
        </pc>
        <pc>
          <image marginLeft="7px" color="#FFFFFF" bgColor="#00D9B1"
                 width="52px" height="52px" type="icon" value="ui-1-email-85"
                 size="32px" cornerRadius="26px" iconType="solid" />
        </pc>
      </pr>
    </pc>
  </pr>
</panel>
```

### Pattern 4 — Inline Icon + Value Row

Icon and value side by side in the same row, label below.

```xml
<panel elementName="Panel 8">
  <pr width="fill" height="fill">
    <pc padding="20px" bgColor="#FFFFFF" width="100%" hAlign="center" vAlign="middle">
      <pr width="auto" height="auto">
        <pc padding="5px">
          <pr><pc>
            <text color="#333333" size="16px" type="Text"
                  value="Region performance in this quarter" />
          </pc></pr>
          <pr>
            <pc>
              <image marginTop="5px" color="#FFFFFF" bgColor="#FF8318"
                     width="40px" height="40px" type="icon"
                     value="business-chart-bar-33" size="22px"
                     cornerRadius="20px" iconType="solid" />
            </pc>
            <pc>
              <text marginLeft="5px" marginTop="5px" color="#FF8318"
                    size="36px" bold="true" type="Form Data"
                    displayType="Percentage against a number"
                    decimalPlaces="1" thousandsSeperator="COMMA"
                    decimalSeperator="DOT" numberScale="M" compareTo="100"
                    value="thisapp.All_Fields_Form.Number.avg" />
            </pc>
          </pr>
        </pc>
      </pr>
    </pc>
  </pr>
</panel>
```

---

## DS Output

During DS export, panels are preserved as-is in the `Content` property. No ID resolution is needed for panel elements themselves — they use stable element names.

### Example — Panel in DS Content

```
page My_Dashboard
{
    displayname = "My Dashboard"
    Content="<zml><panel elementName=\"panel_1\" ><pr><pc width=\"50%\"><text type=\"Static\" value=\"Hello World\" /><\/pc><pc width=\"50%\"><image type=\"icon\" value=\"business-chart\" /><\/pc><\/pr><\/panel><\/zml>"
}
```


### Example — Panel with Conditional Column

```
page Status_Page
{
    displayname = "Status Page"
    Content="<zml><panel elementName=\"panel_1\" ><pr><pc width=\"50%\"><text type=\"Static\" value=\"Always visible\" /><\/pc><pc width=\"50%\" criteria=\"Status == &amp;quot;Active&amp;quot; &amp;amp;&amp;amp; Amount &amp;gt; 1000\"><text type=\"Static\" value=\"High-value active items\" /><\/pc><\/pr><\/panel><\/zml>"
}
```

> **Criteria Escaping in DS Content:**
> Inside the DS `Content` string, the criteria attribute value is **double-escaped** because it passes through two layers:
> 1. **XML attribute layer** — `&&` → `&amp;&amp;`, `>` → `&gt;`, `"` → `&quot;`
> 2. **DS string escaping layer** — `&` → `&amp;`, `"` → `&quot;`
>
> | Raw Criteria Expression | XML-Escaped (in ZML) | DS-Escaped (in Content string) |
> |------------------------|----------------------|-------------------------------|
> | `Status == "Active" && Amount > 1000` | `Status == &quot;Active&quot; &amp;&amp; Amount &gt; 1000` | `Status == &amp;quot;Active&amp;quot; &amp;amp;&amp;amp; Amount &amp;gt; 1000` |

---

## Supported Element Names

Panels contain rows (`<pr>`) and columns (`<pc>`), and columns contain the actual visual elements. The content displayed inside a panel is differentiated based on the **element name** (ZML tag). Each element name maps to a specific component type with its own attributes and behavior.

### Element Name Reference

| Element Name | ZML Tag       | Description                                                        | Placement         | Reference                                        |
|--------------|---------------|--------------------------------------------------------------------|--------------------|--------------------------------------------------|
| `text`       | `<text>`      | Static text, form-data aggregates, or field references             | Inside `<pc>`      | [Text Element](./text.md)                        |
| `image`      | `<image>`     | Icons (outline/filled), web images, or uploaded images             | Inside `<pc>`      | [Image / Icon](./image.md)                       |
| `button`     | `<button>`    | Clickable action triggers (open form/report/page, execute function)| Inside `<pc>`      | [Button](./button.md)                            |
| `chart`      | `<chart>`     | Data visualization (Pie, Donut, Column, Bar, Line, Area, Funnel, Scatter, Web) | Inside `<pc>` | [Chart](./chart.md)               |
| `report`     | `<report>`    | Embedded report/view (list, calendar, timeline, map, gallery)         | Inside `<pc>`   | [Embedded Report](./embeddedReport.md)                       |
| `board`      | `<board>`     | Multi-layout data view (`grid`, `carousel`) with mandatory `<boardHeader>` and `<boardLayout>` sub-elements containing `<pr>`/`<pc>` layout children. Attributes: `layoutType`, `appLinkName`, `formLinkName`, `items`, `bgColor`, `bgColorType`, `padding`, `elementName`, `groupBy`, `rankBy`, `rankOrder`, `rankAggregate`, `limit`, `criteriaString`. Does not support report/embed attributes. | Inside `<pc>` | [Board](./board.md) |
| `form`       | `<form>`      | Embedded form with pre-fill parameters and URL mode control        | Inside `<pc>`      | [Embedded Form](./embeddedForm.md)               |
| `search`     | `<search>`    | Search bar widget targeting a page or report                       | Inside `<pc>`      | [Search Bar](./searchBar.md)                     |
| `widget`     | `<widget>`    | Custom-built or third-party embedded widgets                       | Inside `<pc>`      | [Widgets](../library/widgets.md)                 |
| `dspZml`     | `<dspZml>`    | ZML markup with embedded server-side Deluge logic (CDATA)          | Inside `<pc>`      | [ZML Snippet](./zmlSnippet.md)                   |
| `dsp`        | `<dsp>`       | Raw HTML/CSS/JS with inline Deluge scripting (CDATA)               | Inside `<pc>`      | [HTML Snippet with Deluge](./htmlSnippet.md)     |

### Layout Elements (Structural)

These element names are structural and define the panel's grid layout — they are **not** visual content themselves:

| Element Name | ZML Tag    | Description                                                  |
|--------------|------------|--------------------------------------------------------------|
| `panel`      | `<panel>`  | The panel container itself (identified by `elementName` attribute) |
| `pr`         | `<pr>`     | Panel row — defines a horizontal row within the panel        |
| `pc`         | `<pc>`     | Panel column — defines a column within a row, holds child elements |

### Element Name Usage in ZML

Each element inside a `<pc>` is identified by its ZML tag name. Multiple elements of the same or different types can coexist within a single column:

```xml
<panel elementName="panel_1">
  <pr>
    <pc width="50%">
      <!-- Multiple element types in one column -->
      <image type="icon" value="business-chart-growth" style="outline" size="40" color="#28a745" />
      <text type="Form Data" value="sum:Revenue" formLinkName="Sales" prefix="$" fontSize="24" fontWeight="bold" />
      <text type="Static" value="Total Revenue" fontSize="12" fontColor="#999" />
      <button text="View Details" action="Page" target="Revenue_Page" targetWindow="same window" />
    </pc>
    <pc width="50%">
      <!-- Embedded components -->
      <chart type="Pie" formLinkName="Sales" xfield="Region" yfields="Amount" yAggregate="sum" />
    </pc>
  </pr>
  <pr>
    <pc width="60%">
      <report linkName="Recent_Sales" showHeader="true" showFooter="true" height="400px" />
    </pc>
    <pc width="40%">
      <form linkName="Quick_Add_Sale" urlMode="add" showHeader="true" height="auto" />
    </pc>
  </pr>
  <pr>
    <pc width="100%">
      <!-- Board element with mandatory sub-elements -->
      <board bgColor="#FFFFFF" bgColorType="solid" padding="0px"
             elementName="Board 5" layoutType="grid" items="1"
             appLinkName="thisapp" formLinkName="Tasks"
             groupBy="Status" rankBy="Priority" rankOrder="highestToLowest"
             rankAggregate="count" limit="20">
        <boardHeader>
          <pr width="fill" height="fill">
            <pc paddingTop="14px" paddingLeft="15px" paddingRight="15px"
                paddingBottom="14px" width="100%" hAlign="left" vAlign="middle">
              <pr width="auto" height="auto">
                <pc>
                  <text color="#000000" size="17px" bold="true"
                        type="Text" value="Sprint Board" />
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
              </pr>
            </pc>
          </pr>
        </boardLayout>
      </board>
    </pc>
  </pr>
  <pr>
    <pc width="100%">
      <search resultComponent="report" linkName="Recent_Sales" placeholder="Search sales..." shape="rounded" />
    </pc>
  </pr>
  <pr>
    <pc width="50%">
      <dspZml id="snippet_1"><![CDATA[htmlpage{<text type="Static" value="<%= total %>" />}<%total = Sales.sum(Amount);%>]]></dspZml>
    </pc>
    <pc width="50%">
      <dsp id="html_1"><![CDATA[htmlpage{<div><h3>Custom HTML</h3></div>}]]></dsp>
    </pc>
  </pr>
  <pr>
    <pc width="100%">
      <widget linkname="Custom_Dashboard_Widget" config="{}" height="300px" />
    </pc>
  </pr>
</panel>
```

---

## DS Content Processing

| Processing Step | Result |
|-----------------|--------|
| String escaping | Quotes and special characters escaped for DS embedding |
| [Variable conversion](./pageVariables.md) | Variable references inside panel content converted to portable link names |

---

## Related DS Structure Files

- [Panel Presets](./panelPresets.md) — Reusable panel configuration sets
- [Multi-Device Layouts](./multiDeviceLayouts.md) — Device-specific panel arrangements
- [Page Parameters](./pageParameters.md) — Parameters in panel actions (`OpenPage`, `OpenURL`) and text/image values via `${param}`; see [Parameter Usage in ZML Elements](./pageParameters.md#parameter-usage-in-zml-elements)
- [Page Variables](./pageVariables.md) — Variable values displayed in panel text elements via `${var}` syntax
- [DS Output Structure](./dsOutputStructure.md) — Complete DS syntax reference
- [index.md — Feature Catalog](./index.md#supported-page-features) — All supported features

---

## Agent Generation Rules

- `<text>` elements MUST have a space before the closing tag: `<text ...> </text>`, NOT `></text>`.
- For `type='Form Data'`, use dot-notation in `value`: `value='thisapp.<FormLinkName>.<FieldLinkName>.<aggregate>'` (e.g. `thisapp.Orders.Order_ID.count`). Do NOT use separate `formLinkName`/`appLinkName` attributes on `<text>` inside panels.
- Include ALL default styling attributes on `<text type='Form Data'>`: `margin='0px' padding='0px' bgColor='transparent' bgColorType='noFill' cornerRadius='0px' displayType='actual' thousandsSeperator='LOCALE' decimalSeperator='DOT' numberScale='none'`.
- Inner `<pr>` rows that wrap individual `<text>` elements should be bare `<pr>` tags (no `width`/`height` attributes).
- Do NOT add `title`, `titleSize`, `boldTitle`, `titleColor` on `<panel>` unless the user explicitly requests a panel title.
- The inner content `<pc>` that wraps the text rows should include `padding='5px'`.
