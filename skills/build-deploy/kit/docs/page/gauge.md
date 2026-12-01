# Gauge — Data Metric Visualization

## Overview

Gauges provide **single-metric data visualization** directly inside pages. Five gauge types are supported, each rendering an aggregated value from a form's fields with customizable display modes, color theming, targets, ranges, and styling options.

**ZML Element:** `<gauge>`

See also: [Feature Catalog in index.md](./index.md#supported-page-features)

---

## ZML Syntax

**File content**: A gauge `.ds` file contains the full `<gauge elementName='...'>...</gauge>` ZML block with gauge type, value, target, and range configuration.

```xml
<gauge elementName='Revenue Meter'
       title='Revenue Meter'
       titleColor='#222326'
       color='#8A3DFB'
       size='24px'
       bold='true'
       italic='true'
       fontFamily='lato, arimo, sans-serif'
       bgColor='#FFFFFF'
       theme='#F37D16'
       displayType='actual'
       type='1'
       filledColor='#F37D16'
       nonFilledColor='#FFCDBC'
       needleColor='#2A70E7'
       targetColor='#2A70E7'
       value='thisapp.All_Fields_Form.Number.sum'
       criteria='Email is not null &amp;&amp; Number &lt; 10'>
  <target size="15px" color="#FF0048" fontFamily="lato, arimo, sans-serif" value="1000000" />
  <maximumvalue size="15px" color="#0ABB51" value="1000000" fontFamily="lato, arimo, sans-serif" />
</gauge>
```

---

## Supported Gauge Types

| `type` | `displayType`                                  | Description                                                                                       | Visual Style                           |
|--------|-------------------------------------------------|---------------------------------------------------------------------------------------------------|----------------------------------------|
| `1`    | `actual`                                        | Displays the actual aggregated value with a needle indicator, target marker, and maximum value     | Needle gauge with filled/non-filled arc |
| `2`    | `Percentage against total value`                | Displays the value as a percentage of the total (maximum value)                                   | Progress ring/arc                      |
| `3`    | `Percentage against a number`                   | Displays the value as a percentage against a specific `compareTo` number, with color ranges       | Bullet/range gauge                     |
| `4`    | `Fraction with total value in denominator`      | Displays the value as a fraction (value / maximum value)                                          | Progress ring with fraction label      |
| `5`    | `Percentage against a number`                   | Displays the value as a percentage against a specific `compareTo` number, with target and progress | Ring/progress gauge with target        |

### Color Attribute Support by Type

| Attribute        | `type='1'` | `type='2'` | `type='3'` | `type='4'` | `type='5'` |
|------------------|:----------:|:----------:|:----------:|:----------:|:----------:|
| `filledColor`    | ✓          | ✓          | ✗          | ✓          | ✓          |
| `nonFilledColor` | ✓          | ✓          | ✗          | ✓          | ✓          |
| `needleColor`    | ✓          | ✓          | ✗          | ✗          | ✗          |
| `targetColor`    | ✓          | ✓          | ✗          | ✗          | ✓          |

> `type='3'` uses `<ranges>` child elements to define colors instead of these attributes.

---

## Aggregate ↔ displayType Compatibility

The allowed `displayType` values depend on the aggregate function used in the `value` attribute:

| Aggregate              | `actual` | `Percentage against total value` | `Percentage against a number` | `Fraction with total value in denominator` |
|------------------------|:--------:|:--------------------------------:|:-----------------------------:|:------------------------------------------:|
| `sum`, `avg`, `distinctCount` | ✓ | ✗ | ✓ | ✗ |
| `count`                | ✓        | ✗                                | ✓                             | ✓                                          |
| `min`, `max`, `median` | ✓        | ✓                                | ✓                             | ✓                                          |

---

## Attributes

### Gauge Element Attributes

| Attribute        | Type    | Required | Description                                                                                                                                              |
|------------------|---------|----------|----------------------------------------------------------------------------------------------------------------------------------------------------------|
| `elementName`    | String  | Yes      | Unique identifier for the gauge element (e.g., `Revenue Meter`, `Low Score Ring`)                                                                        |
| `title`          | String  | No       | Title text displayed on the gauge element while representing it (e.g., `Revenue Meter`, `Sales KPI`)                                                     |
| `titleColor`     | String  | No       | Hex color for the title text (e.g., `#222326`)                                                                                                           |
| `titleSize`      | String  | No       | Font size for the title text (e.g., `16px`, `14px`)                                                                                                      |
| `boldTitle`      | String  | No       | Whether the title text is bold — `true` or `false`                                                                                                       |
| `italicTitle`    | String  | No       | Whether the title text is italic — `true` or `false`                                                                                                     |
| `type`           | String  | Yes      | Gauge type — `1`, `2`, `3`, `4`, or `5` (see **Supported Gauge Types** table above)                                                                     |
| `displayType`    | String  | Yes      | Display mode label — `actual`, `Percentage against total value`, `Percentage against a number`, `Fraction with total value in denominator`. Allowed values depend on the aggregate used in `value` — see **Aggregate ↔ displayType Compatibility** table above |
| `value`          | String  | Yes      | Data source value — format: `appLinkName.FormLinkName.FieldLinkName.aggregate` (e.g., `thisapp.All_Fields_Form.Number.sum`). Supported aggregates: `sum`, `min`, `max`, `median`, `avg`, `count`, `distinctCount` |
| `color`          | String  | No       | Hex color for the gauge value text (e.g., `#8A3DFB`, `#000000`)                                                                                         |
| `size`           | String  | No       | Font size for the gauge value text (e.g., `24px`, `20px`)                                                                                                |
| `bold`           | String  | No       | Whether the value text is bold — `true` or `false`                                                                                                       |
| `italic`         | String  | No       | Whether the value text is italic — `true` or `false`                                                                                                     |
| `fontFamily`     | String  | No       | Font family for the value text (e.g., `lato, arimo, sans-serif`, `default`)                                                                              |
| `bgColor`        | String  | No       | Background color of the gauge area — hex color (e.g., `#FFFFFF`) or `theme` to use the gauge theme color                                                 |
| `theme`          | String  | No       | Color theme — hex color (e.g., `#F37D16`, `#0BD6B1`) or named theme (e.g., `theme1`)                                                                    |
| `filledColor`    | String  | No       | Color of the filled/progress portion of the gauge arc (hex, e.g., `#F37D16`, `#FF7B19`) — supported in `type='1'`, `type='2'`, `type='4'`, `type='5'`; **not supported** in `type='3'` |
| `nonFilledColor` | String  | No       | Color of the unfilled/remaining portion of the gauge arc (hex, e.g., `#FFCDBC`, `#F5F5F5`) — supported in `type='1'`, `type='2'`, `type='4'`, `type='5'`; **not supported** in `type='3'` |
| `needleColor`    | String  | No       | Color of the needle indicator (hex, e.g., `#2A70E7`) — supported in `type='1'` and `type='2'` only                                                       |
| `targetColor`    | String  | No       | Color of the target marker on the gauge (hex, e.g., `#2A70E7`, `#E5E5E5`) — supported in `type='1'`, `type='2'`, and `type='5'` only                    |
| `compareTo`      | String  | No       | Reference number to compare against — **required** for any gauge type when `displayType='Percentage against a number'`                                    |
| `criteria`       | String  | No       | Deluge filter criteria for data selection (e.g., `Email is not null &amp;&amp; Number &lt; 10`). String values must be enclosed in double quotes (`"`), number/boolean values are direct, and date values must be enclosed in single quotes (`'`). XML special characters must be escaped |

### `<target>` Sub-element Attributes

The `<target>` sub-element defines a target/goal marker on the gauge. Supported in `type='1'`, `type='2'`, `type='3'`, and `type='5'`.

| Attribute    | Type   | Required | Description                                                                 |
|--------------|--------|----------|-----------------------------------------------------------------------------|
| `value`      | String | Yes      | Target value (e.g., `1000000`, `100`, `10`)                                 |
| `size`       | String | No       | Font size for the target label (e.g., `15px`)                               |
| `color`      | String | No       | Hex color for the target label text (e.g., `#FF0048`, `#7F7F7F`)           |
| `bold`       | String | No       | Whether the target label text is bold — `true` or `false`                   |
| `italic`     | String | No       | Whether the target label text is italic — `true` or `false`                 |
| `fontFamily` | String | No       | Font family for the target label (e.g., `lato, arimo, sans-serif`, `default`) |

### `<maximumvalue>` Sub-element Attributes

The `<maximumvalue>` sub-element defines the maximum/total value for the gauge scale. Supported in all gauge types.

| Attribute    | Type   | Required | Description                                                                       |
|--------------|--------|----------|-----------------------------------------------------------------------------------|
| `value`      | String | Yes      | Maximum value for the gauge scale (e.g., `1000000`, `100`, `10`)                  |
| `size`       | String | No       | Font size for the maximum value label (e.g., `15px`)                              |
| `color`      | String | No       | Hex color for the maximum value label text (e.g., `#0ABB51`, `#7F7F7F`)          |
| `bold`       | String | No       | Whether the maximum value label text is bold — `true` or `false`                  |
| `italic`     | String | No       | Whether the maximum value label text is italic — `true` or `false`                |
| `fontFamily` | String | No       | Font family for the maximum value label (e.g., `lato, arimo, sans-serif`, `default`) |

### `<ranges>` Sub-element

The `<ranges>` container holds one or more `<range>` elements to define color segments on the gauge. Supported in `type='3'`. A maximum of **4** `<range>` elements is allowed.

#### `<range>` Attributes

| Attribute | Type   | Required | Description                                                      |
|-----------|--------|----------|------------------------------------------------------------------|
| `color`   | String | Yes      | Hex color for this range segment (e.g., `#2D72FF`, `#FF6C2D`)   |
| `width`   | String | Yes      | Width/proportion of this range segment (e.g., `25`)              |

---

## Possible Gauge Type Scripts

Below is the complete reference of all 5 supported gauge types with their ZML syntax. Each gauge type requires different attributes and sub-elements, so a dedicated example is provided for each.

### Type 1 — Actual Value (Needle Gauge)

Displays the actual aggregated value with a needle indicator, target marker, and maximum value. Supports `criteria` for data filtering.

```xml
<row>
  <column width='100%'>
    <gauge elementName='Revenue Meter' title='Revenue Meter' titleColor='#222326' color='#8A3DFB' size='24px' bold='true' italic='true' fontFamily='lato, arimo, sans-serif' bgColor='#FFFFFF' theme='#F37D16' displayType='actual' type='1' filledColor='#F37D16' nonFilledColor='#FFCDBC' needleColor='#2A70E7' targetColor='#2A70E7' value='thisapp.All_Fields_Form.Number.sum' criteria='Email is not null &amp;&amp; Number &lt; 10'>
      <target size="15px" color="#FF0048" fontFamily="lato, arimo, sans-serif" value="1000000" />
      <maximumvalue size="15px" color="#0ABB51" value="1000000" fontFamily="lato, arimo, sans-serif" /> </gauge>
  </column>
</row>
```

### Type 2 — Percentage Against Total Value

Displays the value as a percentage of the total/maximum value. Uses `min` aggregation in this example.

```xml
<row>
  <column width='100%'>
    <gauge elementName='Low Score Ring' title='Low Score Ring' color='#000000' size='20px' fontFamily='default' bgColor='#FFFFFF' theme='#FF7B19' displayType='Percentage against total value' type='2' filledColor='#FF7B19' nonFilledColor='#F5F5F5' needleColor='#000000' targetColor='#D8D8D8' value='thisapp.All_Fields_Form.Number.min'>
      <target size="15px" color="#7F7F7F" fontFamily="default" value="100" />
      <maximumvalue size="15px" color="#7F7F7F" value="100" /> </gauge>
  </column>
</row>
```

### Type 3 — Percentage Against a Number (with Ranges)

Displays the value as a percentage of a specific `compareTo` number. Supports `<ranges>` with color-coded segments for visual thresholds.

**Supported attributes for type 3:** `elementName`, `color`, `size`, `fontFamily`, `bgColor`, `theme`, `displayType`, `type`, `value`, `compareTo`, `criteria`. Attributes like `title`, `titleColor`, `titleSize`, `boldTitle`, `italicTitle`, `bold`, `italic`, `filledColor`, `nonFilledColor`, `needleColor`, `targetColor` are **not supported** for this type.

```xml
<row>
  <column width='100%'>
    <gauge elementName='Peak-O-Meter' color='#000000' size='20px' fontFamily='default' bgColor='#FFFFFF' theme='theme1' displayType='Percentage against a number' type='3' value='thisapp.All_Fields_Form.Number.max' compareTo='10'>
      <target size="15px" color="#7F7F7F" fontFamily="default" value="10" />
      <ranges>
        <range color="#2D72FF" width="25" />
        <range color="#FF6C2D" width="25" />
        <range color="#FF9862" width="25" />
        <range color="#FF7730" width="25" /> </ranges>
      <maximumvalue size="15px" color="#7F7F7F" value="10" /> </gauge>
  </column>
</row>
```

### Type 4 — Fraction with Total Value in Denominator

Displays the value as a fraction (value / maximum value). Uses `median` aggregation in this example.

```xml
<row>
  <column width='100%'>
    <gauge elementName='Median Tracker' title='Median Tracker' color='#000000' size='20px' fontFamily='default' bgColor='#FFFFFF' theme='#FF7B19' displayType='Fraction with total value in denominator' type='4' filledColor='#FF7B19' nonFilledColor='#F5F5F5' value='thisapp.All_Fields_Form.Number.median'>
      <maximumvalue size="15px" color="#7F7F7F" value="100" /> </gauge>
  </column>
</row>
```

### Type 5 — Percentage Against a Number (Ring/Progress with Target)

Displays the value as a percentage of a `compareTo` number, with a target marker and progress indicator. Uses `avg` aggregation in this example.

```xml
<row>
  <column width='100%'>
    <gauge elementName='Average Pulse' title='Average Pulse' color='#000000' size='20px' fontFamily='default' bgColor='#FFFFFF' theme='#0BD6B1' displayType='Percentage against a number' type='5' filledColor='#0BD6B1' nonFilledColor='#F5F5F5' targetColor='#E5E5E5' value='thisapp.All_Fields_Form.Number.avg' compareTo='10'>
      <target size="15px" color="#7F7F7F" fontFamily="default" value="100" />
      <maximumvalue size="15px" color="#7F7F7F" value="100" /> </gauge>
  </column>
</row>
```

---

## DS Output

### Example — Gauge in Panel

```
page KPI_Dashboard
{
    displayname = "KPI Dashboard"
    Content="<zml><panel elementName=\"panel_1\" type=\"default\"><pr><pc width=\"100%\"><gauge elementName=\"Revenue Meter\" color=\"#8A3DFB\" size=\"24px\" bold=\"true\" italic=\"true\" fontFamily=\"lato, arimo, sans-serif\" bgColor=\"#FFFFFF\" theme=\"#F37D16\" displayType=\"actual\" type=\"1\" filledColor=\"#F37D16\" nonFilledColor=\"#FFCDBC\" needleColor=\"#2A70E7\" targetColor=\"#2A70E7\" value=\"thisapp.All_Fields_Form.Number.sum\" criteria=\"Email is not null &amp;&amp; Number &lt; 10\"><target size=\"15px\" color=\"#FF0048\" fontFamily=\"lato, arimo, sans-serif\" value=\"1000000\" /><maximumvalue size=\"15px\" color=\"#0ABB51\" value=\"1000000\" fontFamily=\"lato, arimo, sans-serif\" /></gauge><\/pc><\/pr><\/panel><\/zml>"
}
```

### Example — Multi-Gauge Layout

```
page Performance_Metrics
{
    displayname = "Performance Metrics"
    Content="<zml><panel elementName=\"panel_1\" type=\"default\"><pr><pc width=\"50%\"><gauge elementName=\"Revenue Meter\" displayType=\"actual\" type=\"1\" value=\"thisapp.Sales.Revenue.sum\" theme=\"#F37D16\"><target value=\"1000000\" /><maximumvalue value=\"2000000\" /></gauge><\/pc><pc width=\"50%\"><gauge elementName=\"Low Score Ring\" displayType=\"Percentage against total value\" type=\"2\" value=\"thisapp.Sales.Revenue.min\"><target value=\"500000\" /><maximumvalue value=\"1000000\" /></gauge><\/pc><\/pr><\/panel><\/zml>"
}
```

---

## DS Content Processing

| Processing Step | Result |
|-----------------|--------|
| String escaping | Quotes and special characters escaped for DS embedding |
| [Variable conversion](./pageVariables.md) | Variable references in criteria converted to portable link names |

---

## Related DS Structure Files

- [Panel](./panel.md) — Container that holds gauge elements
- [Chart](./chart.md) — Data visualization charts (similar data-driven component)
- [Page Parameters](./pageParameters.md) — Parameters used in gauge criteria and dynamic `<maximumvalue>`/`<target>` values; see [Parameter Usage in ZML Elements](./pageParameters.md#parameter-usage-in-zml-elements)
- [Page Variables](./pageVariables.md) — Variables used in gauge data binding via `${var}` syntax
- [DS Output Structure](./dsOutputStructure.md) — Complete DS syntax reference
- [index.md — Feature Catalog](./index.md#supported-page-features) — All supported features

---

## Agent Generation Rules

- MUST have `elementName` (unique ID), `type` (numeric: `1`–`5`), `displayType`, and `value` (dot-notation: `thisapp.FormName.FieldName.aggregate`).
- `displayType` must be compatible with the aggregate in `value`: `sum`/`avg`/`distinctCount` → only `actual` or `Percentage against a number`; `count` → only `actual`, `Percentage against a number`, or `Fraction with total value in denominator`; `min`/`max`/`median` → all four displayTypes supported.
- Styling: `color`, `size`, `bold`, `italic`, `fontFamily`, `bgColor`, `theme` (hex or named like `theme1`), `title`, `titleColor`, `titleSize`, `boldTitle`, `italicTitle`. Color arc attributes are type-dependent: `filledColor`/`nonFilledColor` supported in types 1, 2, 4, 5; `needleColor` in types 1 and 2 only; `targetColor` in types 1, 2, and 5 only. Type 3 uses `<ranges>` for colors — none of these four attributes apply.
- `compareTo` is required for any gauge type when `displayType='Percentage against a number'`. Use `criteria` for data filtering (XML-escaped Deluge expression).
- Supports `<target>` (value/size/color/bold/italic/fontFamily), `<maximumvalue>` (value/size/color/bold/italic/fontFamily) sub-elements, and `<ranges>` with `<range color="..." width="..."/>` segments (type 3 only; maximum 4 `<range>` elements).
