# Style-based URLs for embedded forms and reports

URL query parameters to customize the appearance and behavior of embedded Zoho Creator forms and reports.

Color values accept CSS names, hex codes, or color keywords (e.g., `lime`, `_00FF00`, `rgb(0,255,0)`). Width/height accept pixels or percentages.

## Form — general

| Parameter | Purpose | Values |
|-----------|---------|--------|
| `zc_Header` | Show/hide form header | `true` (default), `false` |
| `zc_BgClr` | Form background color (use `transparent` for transparent background) | Color |
| `zc_BdrClr` | Form border color | Color |
| `zc_SuccMsg` | Custom success message | Text |

## Form — header

| Parameter | Purpose |
|-----------|---------|
| `zc_HdrClr` | Header background color |
| `zc_HdrHeight` | Header height |
| `zc_HdrFont` | Header font family |
| `zc_HdrFontClr` | Header font color |
| `zc_HdrFontSize` | Header font size |

## Form — footer

| Parameter | Purpose |
|-----------|---------|
| `zc_FtrClr` | Footer background color |
| `zc_FtrHeight` | Footer height |
| `zc_BtnBgClr` | Button background color |
| `zc_BtnClr` | Button text color |
| `zc_BtnFont` | Button font family |
| `zc_BtnFontSize` | Button font size |
| `zc_BtnMovrBgClr` | Button background color on hover |
| `zc_BtnMovrClr` | Button text color on hover |

## Form — field width / height

| Field type | Width | Height |
|------------|-------|--------|
| Single line / Email | `zc_InpFieldWidth` | `zc_InpFieldHeight` |
| Multi Line | `zc_TextAreaWidth` | `zc_TextAreaHeight` |
| Number / Decimal / Percent / Currency | `zc_NumberFieldWidth` | `zc_NumberFieldHeight` |
| Date | `zc_DateWidth` | `zc_DateHeight` |
| DateTime | `zc_DateTimeWidth` | `zc_DateTimeHeight` |
| Dropdown | `zc_DropDownWidth` | `zc_DropDownHeight` |
| Multi Select | `zc_MultiSelectWidth` | `zc_MultiSelectHeight` |
| Radio button | `zc_RadioWidth` | `zc_RadioHeight` |
| Checkbox | `zc_CheckBoxesWidth` | `zc_CheckBoxesHeight` |
| Decision box | `zc_DecisionCBWidth` | `zc_DecisionCBHeight` |

## Report

| Parameter | Purpose | Values |
|-----------|---------|--------|
| `zc_HdrClr` | Report header color | Color |
| `zc_BdrClr` | Report border color | Color |
| `zc_GrpHdrClr` | Group header color | Color |
| `zc_Header` | Show/hide report header | `true` / `false` |
| `zc_Footer` | Show/hide report footer | `true` / `false` |
| `zc_SecHeader` | Show/hide secondary header | `true` / `false` |
| `zc_ReportName` | Show/hide report name | `true` / `false` |
| `zc_Search` | Show/hide search | `true` / `false` |
| `zc_Filter` | Show/hide filters | `true` / `false` |
| `zc_ShowAs` | Show/hide ShowAs menu | `true` / `false` |
| `zc_Summary` | Show/hide record summary link | `true` / `false` |
| `zc_ColMenu` | Show/hide column drop-down menu | `true` / `false` |
| `zc_SumRow` | Show/hide summation row | `true` / `false` |
| `zc_AddRec` | Show/hide Add link | `true` / `false` |
| `zc_EditRec` | Show/hide Edit link | `true` / `false` |
| `zc_DelRec` | Show/hide Delete link | `true` / `false` |
| `zc_DuplRec` | Show/hide Duplicate option | `true` / `false` |
| `zc_SaveRec` | Show/hide Save option (grid reports only) | `true` / `false` |
| `zc_RecSelect` | Show/hide record selection checkbox | `true` / `false` |
| `zc_EditBulkRec` | Show/hide Bulk Edit link | `true` / `false` |
| `zc_BulkDelete` | Show/hide bulk delete link | `true` / `false` |
| `zc_BulkDuplicate` | Show/hide bulk duplicate link | `true` / `false` |
| `zc_Import` | Show/hide import option | `true` / `false` |
| `zc_Export` | Hide Export option | `true` (default `false`) |
| `zc_Print` | Hide Print option | `true` (default `false`) |
| `zc_RecPrint` | Hide record-level Print option | `false` (default `true`) |
| `zc_MoreAction` | Hide More Options menu | `false` (default `true`) |
| `zc_CalField` | Field used as the calendar field (calendar reports only) | Deluge field name |

## Embed examples

Form:

```html
<div elName='zc-component' formLinkName='Sales' params='zc_Header=true&zc_SuccMsg=Data Added Successfully!&zc_HdrFontClr=Blue&zc_HdrFontSize=20'>Loading Form..</div>
```

Report:

```html
<div elName='zc-component' reportLinkName='Sales_Report' params='zc_Summary=false&zc_Filter=false&zc_ColMenu=false'>Loading Report...</div>
```
