# Functionality-based URLs

URL patterns to pre-populate, filter, sort, group, print, export, or embed Zoho Creator forms, reports, and pages.

All patterns below are appended to:

`https://<base_url>/<account_owner_name>/<app_link_name>/`

- `<base_url>` — Creator domain (`creatorapp.zoho.com` for US, `creatorapp.zoho.eu` for EU, etc.).
- `<account_owner_name>` — username of the Creator account owner.
- `<app_link_name>` — link name of the application.

Example: `https://creatorapp.zoho.com/sampleapps/employee-manager/`

In the patterns below, `<FieldName>` is the Deluge script name of a field and `<export_format>` is one of `csv`, `tsv`, `json`, `xml`, `xlsx`. Other placeholders (`<form_link_name>`, `<report_link_name>`, `<page_link_name>`, `<view_link_name>`, `<record_ID>`) are self-explanatory.

## Forms

| Action | Pattern |
|--------|---------|
| Set default values | `#Form:<form_link_name>?<FieldName>=<value>` |
| Set defaults via permalink | `form-perma/<form_link_name>?<FieldName>=<value>` |
| Set defaults in embedded form | `form-embed/<form_link_name>?<FieldName>=<value>` |
| Disable auto-focus | `#Form:<form_link_name>?zc_Focus=false` |
| Edit record by ID | `#Form:<form_link_name>?recLinkID=<record_ID>&viewLinkName=<view_link_name>` |

- Multi-Select / Checkbox values are comma-separated (e.g., `?Roles=Manager,Programmer`).
- Date format must match application settings.
- `zc_Focus=true` (default) places cursor on the first field.

## Reports

| Action | Pattern |
|--------|---------|
| Record detail view | `record-summary/<view_link_name>/<record_ID>` |
| Filter (EQUALS) | `#Report:<report_link_name>?<FieldName>=<value>` |
| Filter (other operators) | `#Report:<report_link_name>?<FieldName>=<value>&<FieldName>_op=<constant>` |
| Filter (BETWEEN) | `#Report:<report_link_name>?<FieldName>=<Start>;<End>&<FieldName>_op=58` |
| Sort | `#Report:<report_link_name>?sortBy=<F1>:true;<F2>:false` |
| Group | `#Report:<report_link_name>?groupBy=<F1>:true;<F2>:false` |
| Print | `print/<report_link_name>` (append `?<filter>` for filtered print) |
| Import data | `report/<report_link_name>/import` |
| Export composite/subform — columns | `<export_format>/<report_link_name>?splitFields=column` |
| Export subforms — separate sheets | `<export_format>/<report_link_name>?splitFields=sheet` |
| Export — custom | `<export_format>/<report_link_name>?splitFields=custom&column=[f1,f2]&sheet=[s1,s2]` |

- Sort/Group: `true` = ascending, `false` = descending.
- Export formats — composite fields: CSV, TSV, JSON, XML, XLSX. Subform fields: XLSX only. Composite fields cannot be exported to sheets.
- Import requires the user to have import permission.

### Operator constants

| Constant | Operator | Constant | Operator | Constant | Operator |
|----------|----------|----------|----------|----------|----------|
| 18 | EQUAL | 36 | LAST_60_DAYS | 55 | NEXT_2_YEAR |
| 19 | NOT_EQUAL | 37 | LAST_90_DAYS | 56 | CURRENT_PREVIOUS_YEAR |
| 20 | LESS_THAN | 38 | LAST_120_DAYS | 57 | CURRENT_NEXT_YEAR |
| 21 | GREATER_THAN | 39 | NEXT_7_DAYS | 58 | BETWEEN |
| 22 | LESS_EQUAL | 40 | NEXT_30_DAYS | 59 | THIS_WEEK |
| 23 | GREATER_EQUAL | 41 | NEXT_60_DAYS | 60 | LAST_WEEK |
| 24 | STARTS_WITH | 42 | NEXT_90_DAYS | 61 | NEXT_WEEK |
| 25 | ENDS_WITH | 43 | NEXT_120_DAYS | 62 | CURRENT_PREVIOUS_WEEK |
| 26 | CONTAINS | 44 | LAST_MONTH | 63 | CURRENT_NEXT_WEEK |
| 27 | NOT_CONTAINS | 45 | THIS_MONTH | 64 | LAST_N_DAYS |
| 28 | LIKE | 46 | NEXT_MONTH | 65 | NEXT_N_DAYS |
| 29 | EMPTY | 47 | CURR_PREV_MONTH | 66 | LAST_N_WEEK |
| 30 | NOT_EMPTY | 48 | CURR_NEXT_MONTH | 67 | NEXT_N_WEEK |
| 31 | YESTERDAY | 49 | TRUE | 68 | LAST_N_MONTH |
| 32 | TODAY | 50 | FALSE | 69 | NEXT_N_MONTH |
| 33 | TOMORROW | 51 | LAST_YEAR | 70 | LAST_N_YEAR |
| 34 | LAST_7_DAYS | 52 | CURRENT_YEAR | 71 | NEXT_N_YEAR |
| 35 | LAST_30_DAYS | 53 | NEXT_YEAR | 72 | IN |
|  |  | 54 | PREVIOUS_2_YEAR |  |  |

For `LAST_N_*` / `NEXT_N_*` operators, supply `n` as the field value (e.g., `?Date_of_Joining=2&Date_of_Joining_op=70`).

## Pages

| Action | Pattern |
|--------|---------|
| Page with parameters | `#Page:<page_link_name>?<paramName>=<paramValue>` |
| Print page | `print/<page_link_name>?<paramName>=<paramValue>` |
| Export page to PDF | `export/<account_owner_name>/<app_link_name>/pdf/<page_link_name>?<p1>=<v1>` |
| Retain embed changes | `#Page:<page_link_name>?zc_RetainChanges=true` |

- PDF export URL starts with `https://<base_url>/export/...` (not the standard app path).
- `zc_RetainChanges` is supported only for web device layouts.

### PDF customization parameters

| Parameter | Values | Default |
|-----------|--------|---------|
| `zc_FileName` | Any text | Page display name |
| `zc_PdfOrientation` | `portrait`, `landscape` | `portrait` |
| `zc_PdfSize` | `Letter`, `A4`, `Legal`, `Executive` | `Letter` |
| `zc_PdfHeight` | 20 – 5600 | A4 height (297mm / 1122px) |
| `zc_PdfWidth` | 20 – 5600 | A4 width (210mm / 793px) |
| `zc_PageNumber` | `true`, `false` | `false` |

Do not specify `zc_PdfSize` together with `zc_PdfHeight` / `zc_PdfWidth`. If only one of height or width is provided, the other adapts to A4.

## Permalink and embed

| Component | Permalink | Embed |
|-----------|-----------|-------|
| Form | `form-perma/<form_link_name>` | `<iframe src='.../form-embed/<form_link_name>'>` |
| Report | `report-perma/<report_link_name>` | `<iframe src='.../report-embed/<report_link_name>'>` |
| Page | `page-perma/<page_link_name>` | `<iframe src='.../page-embed/<page_link_name>'>` |

Permalink access requires the user to be logged in.

## Limitations

- Div-embedded forms/reports inside pages are not supported for PDF conversion.
- Authenticated content (images, CSS) requiring current credentials is not supported.
- CSS, images, and links must use full paths (e.g., `/images/xyz.jpg`).
