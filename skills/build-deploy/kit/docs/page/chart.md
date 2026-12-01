# Chart — Data Visualization

## Overview

Charts provide **data visualization** directly inside pages. Sixteen chart types are supported, each rendering data from a form's fields with aggregation, grouping, filtering, and theming options.

**ZML Element:** `<chart>`

See also: [Feature Catalog in index.md](./index.md#supported-page-features)

---

## ZML Syntax

**File content**: A chart `.ds` file contains the full `<chart elementName='...'>...</chart>` ZML block with chart type, axes, and data configuration.

```xml
<chart elementName='Sales_Growth'
       title='Sales Growth Overview'
       titleColor='#222326'
       type='Column'
       xtitle='Email'
       ytitle='Number Sum'
       bgColor='#FFFFFF'
       theme='theme1'
       legendPos='center.top'
       heightType='auto'
       heightValue='300px'
       appLinkName='thisapp'
       formLinkName='All_Fields_Form'
       xfield='Email'
       yfields='sum:Number'
       yAxisInterval='10'
       quickFilters='Dropdown'
       showDataLabel='true'
       underlyingReport='All_Fields_Form_Report' />
```

---

## Supported Chart Types

| Type                         | Description                                               | Best For                                     |
|------------------------------|-----------------------------------------------------------|----------------------------------------------|
| `Column`                     | Vertical bars                                             | Comparison across categories                 |
| `Stacked Column`            | Vertically stacked bars grouped by a field                | Composition comparison across categories     |
| `Stacked Percentage Column` | Vertically stacked bars normalized to 100%                | Proportional comparison across categories    |
| `Bar`                        | Horizontal bars                                           | Comparison with long category labels         |
| `Stacked Bar`               | Horizontally stacked bars grouped by a field              | Composition comparison with long labels      |
| `Stacked Percentage Bar`    | Horizontally stacked bars normalized to 100%              | Proportional comparison with long labels     |
| `Line`                       | Connected data points                                     | Trends over time                             |
| `Scatter`                    | X-Y data point plotting                                   | Correlation analysis                         |
| `Area`                       | Line chart with filled area below                         | Volume/magnitude trends                      |
| `Stacked Area`              | Overlapping filled areas grouped by a field               | Cumulative volume trends                     |
| `Web`                        | Radar/spider chart                                        | Multi-variable comparison                    |
| `Stacked Web`               | Radar/spider chart grouped by a field                     | Multi-variable grouped comparison            |
| `Pie`                        | Circular chart with proportional slices                   | Distribution/composition                     |
| `Donut`                      | Pie chart with center cutout                              | Distribution with summary metric             |
| `Semi Donut`                | Half-donut chart                                          | Distribution with a semicircular layout      |
| `Funnel`                     | Progressively narrowing stages                            | Sales/conversion funnels                     |

---

## Attributes

| Attribute          | Type     | Required | Description                                                                                                          |
|--------------------|----------|----------|----------------------------------------------------------------------------------------------------------------------|
| `elementName`      | String   | Yes      | Unique identifier for the chart element (e.g., `Chart`, `Chart 1`)                                                  |
| `type`             | String   | Yes      | Chart type — see **Supported Chart Types** table above                                                               |
| `title`            | String   | No       | Display title shown above the chart                                                                                  |
| `titleColor`       | String   | No       | Hex color for the chart title (e.g., `#222326`)                                                                     |
| `titleSize`        | String   | No       | Font size for the chart title (e.g., `16px`, `14px`)                                                                |
| `boldTitle`        | String   | No       | Whether the chart title is bold — `true` or `false`                                                                 |
| `italicTitle`      | String   | No       | Whether the chart title is italic — `true` or `false`                                                               |
| `appLinkName`      | String   | Yes      | Application link name — use `thisapp` for the current application                                                    |
| `formLinkName`     | String   | Yes      | Data source form link name                                                                                           |
| `xfield`           | String   | Yes      | X-axis field link name. Supports all fields except: Add Notes, AR, QR/Barcode, Auto Number, Signature, Video, Audio, Rich Text, Checkbox, Multi Select. For lookup fields, use dot notation: `LookupFieldName.LookedUpFormFieldName` (e.g., `Gift_Allocation.Assigned_Office`) |
| `yfields`          | String   | Yes      | Y-axis field(s) with aggregation prefix — format: `aggregate:FieldName`. Multiple values can be specified as comma-separated (e.g., `sum:Number,count:Email`). For lookup fields, use dot notation: `aggregate:LookupFieldName.LookedUpFormFieldName` (e.g., `count:Gift_Allocation.Allocation_ID`). Supported aggregates: `sum` (Currency, Decimal, Formula, Number, Percent, OCR, Prediction, Integration), `count` (all fields except Name, Address, Multi Select, Checkbox, Audio, Video, QR/Barcode, Add Notes), `value` — actual data (Currency, Date, Date-Time, Decimal, Number, Percent, Integration). **Note:** For stacked chart types, only `sum` and `count` are supported — `value` is not applicable |
| `groupBy`          | String   | No       | Field link name to group data by — **required** for all stacked/grouped chart types (`Stacked Column`, `Stacked Percentage Column`, `Stacked Bar`, `Stacked Percentage Bar`, `Stacked Area`, `Stacked Web`) |
| `dateGrouping`     | String   | No       | Date grouping granularity — applicable only when `xfield` is a user-defined Date field. Possible values: `actual` (default — no grouping), `month_year`, `quarter_year`, `year` |
| `xtitle`           | String   | No       | Label for the X-axis                                                                                                 |
| `ytitle`           | String   | No       | Label for the Y-axis                                                                                                 |
| `yAxisInterval`    | String   | No       | Interval value for Y-axis ticks (e.g., `10`, `2`)                                                                   |
| `bgColor`          | String   | No       | Background color of the chart area (hex, e.g., `#FFFFFF`)                                                            |
| `theme`            | String   | No       | Chart color theme (e.g., `theme1`)                                                                                   |
| `legendPos`        | String   | No       | Legend position — format: `horizontal.vertical`. Possible values: `none`, `center.top`, `center.bottom`, `left.center`, `right.center` |
| `heightType`       | String   | No       | Height mode: `auto` or `custom`                                                                                      |
| `heightValue`      | String   | No       | Chart height value (e.g., `300px`) — **required** when `heightType` is `custom`                                      |
| `quickFilters`     | String   | No       | Field link name to enable a filter dropdown in the live mode of the chart — the dropdown lists the field's values for dynamic filtering. **Note:** Only single-select fields are supported: Radio, Dropdown, and Lookup |
| `showDataLabel`    | String   | No       | Whether to display data labels on the chart — `true` or `false`; defaults to `false`                                 |
| `underlyingReport` | String   | No       | Link name of a list report from the chosen form, displayed when a chart section is clicked in live mode. Only applicable when Underlying Data is enabled (disabled by default). **Note:** By default, the report generated during form creation is selected |
| `allowPublicAccess` | Boolean | No       | Allows non-Zoho users to view the underlying report from the live mode of the chart on a published page. Defaults to `false`. **Note:** Regardless of this setting, the report must first be published to appear on the published page. Only applicable when `underlyingReport` is set |
| `DelugeCriteria`   | String   | No       | Deluge filter criteria for data selection — see [filters-sorting.md](../reports/filters-sorting.md)                  |

---

## Lookup Field References

When `xfield`, `yfields`, or `groupBy` reference a field from a **looked-up form**, use **dot notation**: `LookupFieldName.FieldFromLookedUpForm`.

- `LookupFieldName` is the lookup (picklist) field in the chart's data source form (`formLinkName`).
- `FieldFromLookedUpForm` is the target field in the form that the lookup points to.

**Example:** A form `Collection_Verifications` has a lookup field `Gift_Allocation` pointing to the `Gift_Allocations` form. To chart by `Assigned_Office` (a field in `Gift_Allocations`) and count by `Allocation_ID` (also in `Gift_Allocations`):

```xml
<chart elementName='Office_Collections_Chart'
       title='Office-wise Collections'
       type='Bar'
       appLinkName='thisapp'
       formLinkName='Collection_Verifications'
       xfield='Gift_Allocation.Assigned_Office'
       yfields='count:Gift_Allocation.Allocation_ID' />
```

This applies equally to `groupBy` for stacked chart types (e.g., `groupBy='Gift_Allocation.Region'`).

---

## Possible Chart Type Scripts

Below is the complete reference of all 16 supported chart types with their ZML syntax. Since each chart type may require different attributes (e.g., `groupBy` for stacked types), a dedicated example is provided for each.

### Column

```xml
<row>
  <column width='100%'>
    <chart elementName='Sales_Growth' title='Sales Growth Overview' titleColor='#222326' type='Column' xtitle='Email' ytitle='Number Sum' bgColor='#FFFFFF' theme='theme1' legendPos='center.top' heightType='auto' heightValue='300px' appLinkName='thisapp' formLinkName='All_Fields_Form' xfield='Email' yfields='sum:Number' yAxisInterval='10' quickFilters='Dropdown' showDataLabel='true' underlyingReport='All_Fields_Form_Report' />
  </column>
</row>
```

### Stacked Column

```xml
<row>
  <column width='100%'>
    <chart elementName='Revenue_Breakdown' title='Revenue Breakdown by Category' titleColor='#222326' type='Stacked Column' xtitle='Single Line' ytitle='Phone' bgColor='#FFFFFF' theme='theme1' legendPos='right.center' heightType='auto' heightValue='300px' appLinkName='thisapp' formLinkName='All_Fields_Form' xfield='Single_Line' yfields='count:Email' groupBy='Phone_Number' yAxisInterval='10' quickFilters='Dropdown' DelugeCriteria='Number &lt; 10 &amp;&amp; Email is not null' />
  </column>
</row>
```

### Stacked Percentage Column

```xml
<row>
  <column width='100%'>
    <chart elementName='Market_Share' type='Stacked Percentage Column' xtitle='Email' ytitle='Count' bgColor='#FFFFFF' theme='theme1' legendPos='left.center' heightType='auto' heightValue='300px' appLinkName='thisapp' formLinkName='All_Fields_Form' xfield='Email' yfields='count:Date_field' groupBy='Email' yAxisInterval='10' />
  </column>
</row>
```

### Column (Value Aggregation)

```xml
<row>
  <column width='100%'>
    <chart elementName='Timeline_Overview' type='Column' xtitle='Email' ytitle='Date' bgColor='#FFFFFF' theme='theme1' legendPos='center.bottom' heightType='auto' heightValue='300px' appLinkName='thisapp' formLinkName='All_Fields_Form' xfield='Email' yfields='value:Date_field' yAxisInterval='2' />
  </column>
</row>
```

### Bar

```xml
<row>
  <column width='100%'>
    <chart elementName='Department_Performance' type='Bar' xtitle='Email' ytitle='Number' bgColor='#FFFFFF' theme='theme1' legendPos='center.top' heightType='auto' heightValue='300px' appLinkName='thisapp' formLinkName='All_Fields_Form' xfield='Email' yfields='sum:Number' />
  </column>
</row>
```

### Bar (Lookup Field References)

```xml
<row>
  <column width='100%'>
    <chart elementName='Office_Collections_Chart' title='Office-wise Collections' titleColor='#222326' type='Bar' xtitle='Office' ytitle='Successful Collections' bgColor='#FFFFFF' theme='theme1' legendPos='center.bottom' heightType='auto' heightValue='300px' appLinkName='thisapp' formLinkName='Collection_Verifications' xfield='Gift_Allocation.Assigned_Office' yfields='count:Gift_Allocation.Allocation_ID' showDataLabel='true' underlyingReport='Successful_Collections' DelugeCriteria='Verification_Result == &quot;Success&quot; &amp;&amp; Collection_Confirmed == true' />
  </column>
</row>
```

### Stacked Bar

```xml
<row>
  <column width='100%'>
    <chart elementName='Project_Hours' type='Stacked Bar' xtitle='Email' bgColor='#FFFFFF' theme='theme1' legendPos='center.top' heightType='auto' heightValue='300px' appLinkName='thisapp' formLinkName='All_Fields_Form' xfield='Email' yfields='sum:Number' groupBy='Number' />
  </column>
</row>
```

### Stacked Percentage Bar

```xml
<row>
  <column width='100%'>
    <chart elementName='Budget_Allocation' type='Stacked Percentage Bar' xtitle='Email' bgColor='#FFFFFF' theme='theme1' legendPos='center.top' heightType='auto' heightValue='300px' appLinkName='thisapp' formLinkName='All_Fields_Form' xfield='Email' yfields='sum:Number' groupBy='Number' />
  </column>
</row>
```

### Line

```xml
<row>
  <column width='100%'>
    <chart elementName='Revenue_Trend' type='Line' xtitle='Email' ytitle='Number' bgColor='#FFFFFF' theme='theme1' legendPos='center.top' heightType='auto' heightValue='300px' appLinkName='thisapp' formLinkName='All_Fields_Form' xfield='Email' yfields='sum:Number' />
  </column>
</row>
```

### Scatter

```xml
<row>
  <column width='100%'>
    <chart elementName='Cost_vs_Profit' type='Scatter' xtitle='Email' ytitle='Number' bgColor='#FFFFFF' theme='theme1' legendPos='center.top' heightType='auto' heightValue='300px' appLinkName='thisapp' formLinkName='All_Fields_Form' xfield='Email' yfields='sum:Number' />
  </column>
</row>
```

### Area

```xml
<row>
  <column width='100%'>
    <chart elementName='Monthly_Sales' type='Area' xtitle='Email' ytitle='Number' bgColor='#FFFFFF' theme='theme1' legendPos='center.top' heightType='auto' heightValue='300px' appLinkName='thisapp' formLinkName='All_Fields_Form' xfield='Email' yfields='sum:Number' />
  </column>
</row>
```

### Stacked Area

```xml
<row>
  <column width='100%'>
    <chart elementName='Quarterly_Revenue' type='Stacked Area' xtitle='Email' ytitle='Number' bgColor='#FFFFFF' theme='theme1' legendPos='center.top' heightType='auto' heightValue='300px' appLinkName='thisapp' formLinkName='All_Fields_Form' xfield='Email' yfields='sum:Number' groupBy='Number' />
  </column>
</row>
```

### Web

```xml
<row>
  <column width='100%'>
    <chart elementName='Employee_Skills' type='Web' xtitle='Email' bgColor='#FFFFFF' theme='theme1' legendPos='center.top' heightType='auto' heightValue='300px' appLinkName='thisapp' formLinkName='All_Fields_Form' xfield='Email' yfields='sum:Number' />
  </column>
</row>
```

### Stacked Web

```xml
<row>
  <column width='100%'>
    <chart elementName='Team_Comparison' type='Stacked Web' bgColor='#FFFFFF' theme='theme1' legendPos='center.top' heightType='auto' heightValue='300px' appLinkName='thisapp' formLinkName='All_Fields_Form' xfield='Email' yfields='sum:Number' groupBy='Number' />
  </column>
</row>
```

### Pie

```xml
<row>
  <column width='100%'>
    <chart elementName='Expense_Distribution' type='Pie' xtitle='Email' bgColor='#FFFFFF' theme='theme1' legendPos='center.top' heightType='auto' heightValue='300px' appLinkName='thisapp' formLinkName='All_Fields_Form' xfield='Email' yfields='sum:Number' />
  </column>
</row>
```

### Donut

```xml
<row>
  <column width='100%'>
    <chart elementName='Customer_Segments' type='Donut' xtitle='Email' bgColor='#FFFFFF' theme='theme1' legendPos='center.top' heightType='auto' heightValue='300px' appLinkName='thisapp' formLinkName='All_Fields_Form' xfield='Email' yfields='sum:Number' />
  </column>
</row>
```

### Semi Donut

```xml
<row>
  <column width='100%'>
    <chart elementName='Task_Completion' type='Semi Donut' bgColor='#FFFFFF' theme='theme1' legendPos='center.top' heightType='auto' heightValue='300px' appLinkName='thisapp' formLinkName='All_Fields_Form' xfield='Email' yfields='sum:Number' />
  </column>
</row>
```

### Funnel

```xml
<row>
  <column width='100%'>
    <chart elementName='Sales_Pipeline' type='Funnel' bgColor='#FFFFFF' theme='theme1' legendPos='center.top' heightType='auto' heightValue='300px' appLinkName='thisapp' formLinkName='All_Fields_Form' xfield='Email' yfields='sum:Number' />
  </column>
</row>
```

---

## DS Output

### Example — Pie Chart

```
page Revenue_Dashboard
{
    displayname = "Revenue Dashboard"
    Content="<zml><panel elementName=\"panel_1\" type=\"default\"><pr><pc width=\"100%\"><chart elementName=\"Revenue_By_Region\" type=\"Pie\" bgColor=\"#FFFFFF\" theme=\"theme1\" legendPos=\"center.bottom\" heightType=\"auto\" heightValue=\"300px\" appLinkName=\"thisapp\" formLinkName=\"Sales\" xfield=\"Region\" yfields=\"sum:Amount\" /><\/pc><\/pr><\/panel><\/zml>"
}
```

### Example — Line Chart with Criteria

```
page Trend_Analysis
{
    displayname = "Trend Analysis"
    Content="<zml><panel elementName=\"panel_1\" type=\"default\"><pr><pc width=\"100%\"><chart elementName=\"Annual_Trend\" type=\"Line\" bgColor=\"#FFFFFF\" theme=\"theme1\" legendPos=\"center.top\" heightType=\"auto\" heightValue=\"300px\" appLinkName=\"thisapp\" formLinkName=\"Revenue\" xfield=\"Date\" yfields=\"sum:Amount\" showDataLabel=\"true\" DelugeCriteria=\"Year == 2024\" /><\/pc><\/pr><\/panel><\/zml>"
}
```

### Example — Bar Chart with Lookup Fields

```
page Collection_Dashboard
{
    displayname = "Collection Dashboard"
    Content="<zml><panel elementName=\"panel_1\" type=\"default\"><pr><pc width=\"100%\"><chart elementName=\"Office_Collections_Chart\" title=\"Office-wise Collections\" titleColor=\"#222326\" type=\"Bar\" xtitle=\"Office\" ytitle=\"Successful Collections\" bgColor=\"#FFFFFF\" theme=\"theme1\" legendPos=\"center.bottom\" heightType=\"auto\" heightValue=\"300px\" appLinkName=\"thisapp\" formLinkName=\"Collection_Verifications\" xfield=\"Gift_Allocation.Assigned_Office\" yfields=\"count:Gift_Allocation.Allocation_ID\" showDataLabel=\"true\" underlyingReport=\"Successful_Collections\" DelugeCriteria=\"Verification_Result == &quot;Success&quot; &amp;&amp; Collection_Confirmed == true\" /><\/pc><\/pr><\/panel><\/zml>"
}
```

### Example — Multi-Chart Layout with Parameters

```
page Sales_Analytics(string Region, int Year)
{
    displayname = "Sales Analytics"
    Content="<zml><panel elementName=\"panel_1\" type=\"default\"><pr><pc width=\"50%\"><chart elementName=\"Category_Split\" type=\"Donut\" bgColor=\"#FFFFFF\" theme=\"theme1\" legendPos=\"center.top\" heightType=\"auto\" heightValue=\"300px\" appLinkName=\"thisapp\" formLinkName=\"Sales\" xfield=\"Category\" yfields=\"sum:Amount\" DelugeCriteria=\"Region == &quot;${input.Region}&quot;\" /><\/pc><pc width=\"50%\"><chart elementName=\"Monthly_Sales\" type=\"Column\" bgColor=\"#FFFFFF\" theme=\"theme1\" legendPos=\"center.top\" heightType=\"auto\" heightValue=\"300px\" appLinkName=\"thisapp\" formLinkName=\"Sales\" xfield=\"Month\" yfields=\"sum:Amount\" DelugeCriteria=\"Year == ${input.Year}\" /><\/pc><\/pr><\/panel><\/zml>"
    script
    {
        totalSales = Sales[Region == input.Region && Year == input.Year].sum(Amount);
    }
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

- [Panel](./panel.md) — Container that holds chart elements
- [Page Parameters](./pageParameters.md) — Parameters used in chart criteria and dynamic axis labels (`xtitle`/`ytitle`); see [Parameter Usage in ZML Elements](./pageParameters.md#parameter-usage-in-zml-elements)
- [Page Variables](./pageVariables.md) — Variables used in chart data binding via `${var}` syntax
- [DS Output Structure](./dsOutputStructure.md) — Complete DS syntax reference
- [index.md — Feature Catalog](./index.md#supported-page-features) — All supported features

---

## Agent Generation Rules

- MUST have `type` (Column, Stacked Column, Stacked Percentage Column, Bar, Stacked Bar, Stacked Percentage Bar, Line, Scatter, Area, Stacked Area, Web, Stacked Web, Pie, Donut, Semi Donut, Funnel), `appLinkName`, and `formLinkName`.
- Configure axes with `xfield` and `yfields` — `yfields` uses an aggregate prefix format: `sum:FieldName`, `count:FieldName`, or `value:FieldName`. For stacked chart types, only `sum` and `count` are supported. `xfield` supports all fields except: Add Notes, AR, QR/Barcode, Auto Number, Signature, Video, Audio, Rich Text, Checkbox, Multi Select.
- `groupBy` is REQUIRED for all stacked/grouped types (Stacked Column, Stacked Percentage Column, Stacked Bar, Stacked Percentage Bar, Stacked Area, Stacked Web).
- `dateGrouping` applies only when `xfield` is a user-defined Date field — values: `actual` (default), `month_year`, `quarter_year`, `year`.
- Optional title styling: `title`, `titleColor`, `titleSize`, `boldTitle` (`true`/`false`), `italicTitle` (`true`/`false`).
- Supports `DelugeCriteria`, `legendPos`, `showDataLabel` (default `false`), `quickFilters` (Radio, Dropdown, Lookup only), `bgColor`, `theme`, `heightType`, `heightValue`, `xtitle`, `ytitle`, `yAxisInterval`, `underlyingReport`, and `allowPublicAccess` (only when `underlyingReport` is set and page/report are published).
