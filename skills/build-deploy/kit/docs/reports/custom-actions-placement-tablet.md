# Custom Actions — Tablet Placement

> **Parent**: [Custom Actions](./custom-actions.md)  
> **Applies To**: Tablet device block

---

## QuickView

### Report Button

Tablet QuickView **does** support inline report buttons inside the layout block, unlike phone.

```
tablet
{
    reports
    {
        report <report_link_name>
        {
            quickview
            (
                layout
                (
                    type = -1
                    datablock1
                    (
                        layout type = -1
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

### On Tap of a Record

```
tablet
{
    reports
    {
        report <report_link_name>
        {
            quickview
            (
                action
                (
                    on tap
                    (
                        View Record
                        "<action_name>"
                    )
                )
            )
        }
    }
}
```

### On Long Press

```
tablet
{
    reports
    {
        report <report_link_name>
        {
            quickview
            (
                action
                (
                    on long press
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

### On Left Swipe

```
tablet
{
    reports
    {
        report <report_link_name>
        {
            quickview
            (
                action
                (
                    on left swipe
                    (
                        "<action_name>"
                    )
                )
            )
        }
    }
}
```

### On Right Swipe

```
tablet
{
    reports
    {
        report <report_link_name>
        {
            quickview
            (
                action
                (
                    on right swipe
                    (
                        "<action_name>"
                    )
                )
            )
        }
    }
}
```

### For Single Record (Record Menu)

```
tablet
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

### For Multiple Records (Header Menu)

```
tablet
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

```
tablet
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

```
tablet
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

## Complete Tablet Example

All tablet placement contexts for a single report shown together. Include only the blocks relevant to the actions you have defined.

```
tablet
{
    reports
    {
        report <report_link_name>
        {
            quickview
            (
                layout
                (
                    type = -1
                    datablock1
                    (
                        layout type = -1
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
                    on tap
                    (
                        View Record
                        "<on_tap_action>"
                    )
                    on long press
                    (
                        Edit
                        Delete
                        Duplicate
                        View Record
                        "<on_long_press_action>"
                    )
                    on left swipe
                    (
                        "<on_left_swipe_action>"
                    )
                    on right swipe
                    (
                        "<on_right_swipe_action>"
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
- Unlike phone, tablet QuickView does accept report buttons inside the `layout` block.
- `layout` and `menu` are siblings inside `detailview (...)`.
