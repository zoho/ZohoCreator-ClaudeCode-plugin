# Custom Actions — Web Placement

> **Parent**: [Custom Actions](./custom-actions.md)  
> **Applies To**: Web device block

---

## QuickView

### Report Button

Inline buttons (declared with `custom action "..."` inside `show all rows`) surface inside the `layout` block, listed alongside regular fields.

```
web
{
    reports
    {
        report <report_link_name>
        {
            quickview
            (
                layout
                (
                    datablock1
                    (
                        fields
                        (
                            <Field_1>
                            <Field_2>
                            "<action_name>"
                        )
                    )
                )
            )
        }
    }
}
```

### On Click of a Record

Executes when the user clicks a record row. **Only one action can be mapped** to this context.

```
web
{
    reports
    {
        report <report_link_name>
        {
            quickview
            (
                action
                (
                    on click
                    (
                        "<action_name>"
                    )
                )
            )
        }
    }
}
```

### On Right Click of a Record

Executes when the user right-clicks a record row.

```
web
{
    reports
    {
        report <report_link_name>
        {
            quickview
            (
                action
                (
                    on right click
                    (
                        Edit
                        Delete
                        Duplicate
                        View Record
                        "<action_name>"
                    )
                )
            )
        }
    }
}
```

### For Single Record (Three-Dot Menu)

Executes when the user clicks the three-dot (⋮) menu on a record row.

```
web
{
    reports
    {
        report <report_link_name>
        {
            quickview
            (
                menu
                (
                    record
                    (
                        Edit
                        Duplicate
                        Delete
                        "<action_name>"
                    )
                )
            )
        }
    }
}
```

### For Multiple Records (Header Menu — Each Record)

The action runs individually for each selected record.

```
web
{
    reports
    {
        report <report_link_name>
        {
            quickview
            (
                menu
                (
                    header
                    (
                        Edit
                        Duplicate
                        Delete
                        "<action_name>"
                    )
                )
            )
        }
    }
}
```

### For Multiple Records (Header Menu — Entire Selection)

The action runs once across all selected records (bulk execution). Requires `execute action for collection of records` in the Part 1 definition.

```
web
{
    reports
    {
        report <report_link_name>
        {
            quickview
            (
                menu
                (
                    header
                    (
                        Edit
                        Duplicate
                        Delete
                        "<action_name>"
                    )
                )
            )
        }
    }
}
```

---

## DetailView

### Report Button

Inline buttons (declared with `custom action "..."` inside `show all rows`) surface inside the `layout` block in detailview, listed alongside regular fields.

```
web
{
    reports
    {
        report <report_link_name>
        {
            detailview
            (
                layout
                (
                    datablock1
                    (
                        fields
                        (
                            <Field_1>
                            <Field_2>
                            "<action_name>"
                        )
                    )
                )
            )
        }
    }
}
```

### Detail View Header

Surfaces the action in the header area of the detail view for the currently open record.

```
web
{
    reports
    {
        report <report_link_name>
        {
            detailview
            (
                menu
                (
                    header
                    (
                        Edit
                        Duplicate
                        Delete
                        "<action_name>"
                    )
                )
            )
        }
    }
}
```

---

## Complete Web Example

All web placement contexts for a single report shown together. Include only the blocks relevant to the actions you have defined.

```
web
{
    reports
    {
        report <report_link_name>
        {
            quickview
            (
                layout
                (
                    datablock1
                    (
                        fields
                        (
                            <Field_1>
                            <Field_2>
                            "<qv_report_button_action>"
                        )
                    )
                )
                menu
                (
                    header
                    (
                        Edit
                        Duplicate
                        Delete
                        "<for_multiple_records_action>"
                        "<for_multiple_records_bulk_action>"
                    )
                    record
                    (
                        Edit
                        Duplicate
                        Delete
                        "<for_single_record_action>"
                    )
                )
                action
                (
                    on click
                    (
                        "<on_click_action>"
                    )
                    on right click
                    (
                        Edit
                        Delete
                        Duplicate
                        View Record
                        "<on_right_click_action>"
                    )
                )
            )

            detailview
            (
                layout
                (
                    datablock1
                    (
                        fields
                        (
                            <Field_1>
                            <Field_2>
                            "<dv_report_button_action>"
                        )
                    )
                )
                menu
                (
                    header
                    (
                        Edit
                        Duplicate
                        Delete
                        "<dv_header_action>"
                    )
                )
            )
        }
    }
}
```

Notes:
- `layout`, `menu`, and `action` are siblings inside `quickview (...)` — include only the blocks needed.
- `layout` and `menu` are siblings inside `detailview (...)`.
- Inline button action names (`<qv_report_button_action>`, `<dv_report_button_action>`) are declared using `custom action "..."` inside `show all rows` (Part 1 — Inline Button); all other action names are declared in the `custom actions (...)` block (Part 1 — Gesture / Menu Action).
