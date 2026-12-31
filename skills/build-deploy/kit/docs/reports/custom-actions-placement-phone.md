# Custom Actions — Phone Placement

> **Parent**: [Custom Actions](./custom-actions.md)  
> **Applies To**: Phone device block

---

## QuickView

> Report buttons (inline buttons) cannot be added to phone QuickView.

### On Tap of a Record

```
phone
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
phone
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
phone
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
phone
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
phone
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
phone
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
phone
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
phone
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

## Complete Phone Example

All phone placement contexts for a single report shown together. Include only the blocks relevant to the actions you have defined.

```
phone
{
    reports
    {
        report <report_link_name>
        {
            quickview
            (
                layout
                (
                    type = 9
                    datablock1
                    (
                        display type = auto
                        layout type = 31
                        fields
                        (
                            <Field_1>
                            <Field_2>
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
- The QuickView `layout` block does not accept report buttons on phone; it is for display configuration only.
- `layout` and `menu` are siblings inside `detailview (...)`.
