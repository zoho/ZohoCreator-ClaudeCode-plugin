# Device Reports

> Per-report `quickview` / `detailview` layouts for web, phone, and tablet.
> Files live at `components/<FormName>/reports/<ReportName>/devices/<device>.ds` -- one file per device per report. The bare block is `report <ReportName> { quickview (...) detailview (...) }` (NO outer `reports { }` or `<device> { }` wrapper). `<FormName>` is the link name of the form that the report's `show all rows from` references.

**MANDATORY**: every report MUST have a `devices/web.ds` file in its report folder. `devices/tablet.ds` and `devices/phone.ds` are optional -- emit them only when the report is actually surfaced on those devices.

Each report gets `quickview` and `detailview` blocks inside `report <report_link_name> { }`.

**CRITICAL -- Device report field rule**: Every field listed in a `quickview` or `detailview` `fields ( )` block **MUST** exist as an actual field in the parent report's `show all rows from` definition. Before writing any `components/<FormName>/reports/<ReportName>/devices/<device>.ds` file, cross-verify every field link name against the parent report (`components/<FormName>/reports/<ReportName>/<ReportName>.ds`). If a field is missing from the parent report definition, add it to the parent report first -- never reference non-existent fields in device layouts.

**CRITICAL -- Visible button custom actions in `fields()`**: If the parent report contains any `custom action "<name>"` with `show action for each record = true`, include that action by its **quoted display name** (e.g. `"Mark Complete"`) in the `fields ( )` block of **both** `quickview` and `detailview`. The quoted name must exactly match the display name used in the `custom action "<name>"` definition in the parent report.

## Quick View Structure

```
report <report_link_name>
{
    quickview
    (
        layout
        (
            type = <type>
            datablock1
            (
                layout type = <layout_type>
                display type = auto|list|card      -- phone/tablet only, non-list layouts
                fields
                (
                    <field_link_name1>
                    <field_link_name2> as "<display>"
                    "<action_display_name>"          -- one entry per visible button (show action for each record = true); use the exact quoted name from custom action "<name>", NOT the column header value
                )
            )
        )
        menu
        (
            header ( Edit  Duplicate  Delete  <custom_action> )
            record ( Edit  Duplicate  Delete  <custom_action> )
        )
        action
        (
            <action_contexts>
        )
    )
}
```

MANDATORY ORDER inside `quickview`: `layout` then `menu` then `action`. All three required.

## Detail View Structure

```
detailview
(
    layout
    (
        type = <type>
        datablock1
        (
            layout type = <layout_type>
            title = "<section_title>"                -- optional
            related field = <field_link_name>         -- for related data blocks; if it is a sub-form, `fields` is ONE entry <SubFormLinkName>.<FirstSubFormFieldLinkName> as "<SubFormDisplayName>" (see reports/views-formatting.md)
            fields
            (
                <field_link_name1>
                <field_link_name2> as "<display>"
                "<action_display_name>"          -- one entry per visible button; same quoted name as in quickview fields
            )
        )
    )
    menu
    (
        header ( Edit  Duplicate  Delete  <custom_action> )
    )
)
```

MANDATORY ORDER inside `detailview`: `layout` then `menu`. Both required.

## Action Contexts (per device)

| Context | Web | Phone/Tablet |
|---|---|---|
| `on click` | yes | NO |
| `on right click` | yes | NO |
| `on tap` | NO | yes |
| `on long press` | NO | yes |
| `on left swipe` | NO | yes |
| `on right swipe` | NO | yes |

Web example:
```
action ( on click ( View Record )  on right click ( Edit  Delete  Duplicate  View Record ) )
```

Phone/tablet example:
```
action ( on tap ( View Record )  on long press ( Edit  Delete  Duplicate  View Record )  on left swipe ( Delete )  on right swipe ( Edit ) )
```

## Quick View -- `type` Values

| `type` | Description | Web | Phone | Tablet |
|---|---|---|---|---|
| `-1` | List | yes | yes | yes |
| `-3` | Spreadsheet | yes | NO | yes |
| `0` | Custom layout | yes | yes | yes |
| `1`--`30+` | Card variants (incl. kanban/calendar/timeline/map) | yes | yes | yes |
| `Custom` | Custom template (uses `selectedlayout`) | yes | NO | NO |
| `Canvas` | Canvas layout | yes | NO | NO |

## Datablock `layout type` Values

| Value | Description |
|---|---|
| `-1` | List fields (quickview) |
| `-2` | Sectioned fields (detailview) |
| `-3` | Spreadsheet row |
| `1` | Fields block (canvas) |
| `2` | Related data block |

## Detail View -- `type` Values

| `type` | Description |
|---|---|
| `1` | Standard fields block |
| `2` | Related data block |
| `Canvas` | Canvas (web only, uses `source` for template) |

## Built-in Action Labels

| Label | Description | Contexts |
|---|---|---|
| `Edit` | Edit record | header, record, on right click / on long press / on right swipe |
| `Delete` | Delete record | header, record, on right click / on long press / on left swipe |
| `Duplicate` | Duplicate record | header, record, on right click / on long press |
| `View Record` | Open detail view | on click / on tap, on right click / on long press |

Custom actions use their workflow link name. Override display: `<link_name> as "<Display>"`.

## Special Report Types (web only)

```
report Pivot_Chart_Report  { legend = RIGHT|LEFT|TOPLEFT|TOPCENTER|TOPRIGHT|BOTTOMLEFT|BOTTOMCENTER|BOTTOMRIGHT|NONE }
report Pivot_Table_Report  { layout = 4 }
```

**MUST ReadDoc for report quickview/detailview examples**: [details/report_examples](details/report_examples.md)
