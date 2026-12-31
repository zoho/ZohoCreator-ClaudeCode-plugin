# Report Configuration Examples -- Detail

> **Parent**: [devices.md](../devices.md)

Each device-specific report layout is a **separate file** co-located with its form at `components/<FormName>/reports/<ReportName>/devices/<device>.ds`. The file contains a bare `report <Name> { quickview (...) detailview (...) }` block -- NO outer `reports { }` or `<device> { }` wrapper. The wrapper is added automatically when the app is combined or committed.

**MANDATORY**: every report MUST have a `devices/web.ds` file in its report folder. `devices/tablet.ds` and `devices/phone.ds` are optional -- only emit them when the report is actually surfaced on those devices.

## Web Report Example

File: `components/Employee/reports/All_Employees/devices/web.ds`

```
report All_Employees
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
                    Employee_Name
                    Email
                    Department
                    Phone_Number as "Phone"
                    Status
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
            )
            record
            (
                Edit
                Duplicate
                Delete
            )
        )
        action
        (
            on click
            (
                View Record
            )
            on right click
            (
                Edit
                Delete
                Duplicate
                View Record
            )
        )
    )
    detailview
    (
        layout
        (
            type = 1
            datablock1
            (
                layout type = -2
                fields
                (
                    Employee_Name
                    Email
                    Department
                    Phone_Number as "Phone"
                    Status
                    Date_of_Joining as "Joined"
                    Salary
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
            )
        )
    )
}
```

## Phone Report Example

Same structure as web, but with gesture-based action contexts instead of click events.

File: `components/Employee/reports/All_Employees/devices/phone.ds`

```
report All_Employees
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
                    Employee_Name
                    Email
                    Department
                    Phone_Number as "Phone"
                    Status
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
            )
            record
            (
                Edit
                Duplicate
                Delete
            )
        )
        action
        (
            on tap
            (
                View Record
            )
            on long press
            (
                Edit
                Delete
                Duplicate
                View Record
            )
            on left swipe
            (
                Delete
            )
            on right swipe
            (
                Edit
            )
        )
    )
    detailview
    (
        layout
        (
            type = 1
            datablock1
            (
                layout type = -2
                fields
                (
                    Employee_Name
                    Email
                    Department
                    Phone_Number as "Phone"
                    Status
                    Date_of_Joining as "Joined"
                    Salary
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
            )
        )
    )
}
```

## Tablet Report Example

Tablet uses the same action contexts as phone (`on tap`, `on long press`, `on left swipe`, `on right swipe`). File name is `devices/tablet.ds` inside the report folder, e.g.:

```
components/Employee/reports/All_Employees/devices/tablet.ds
```

## Report with Visible Button Custom Actions

When the parent report has `custom action "Approve" ( show action for each record = true ... )` and `custom action "Reject" ( show action for each record = true ... )`, include each action by its **exact quoted display name** in `fields ( )` — one entry per action. Do NOT use the `column header` value.

File: `components/Tasks/reports/Task_Board/devices/web.ds`

```
report Task_Board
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
                    Task_Name
                    Status
                    Due_Date
                    "Approve"
                    "Reject"
                )
            )
        )
        menu
        (
            header ( Edit  Duplicate  Delete )
            record ( Edit  Duplicate  Delete )
        )
        action
        (
            on click ( View Record )
            on right click ( Edit  Delete  Duplicate  View Record )
        )
    )
    detailview
    (
        layout
        (
            type = 1
            datablock1
            (
                layout type = -2
                fields
                (
                    Task_Name
                    Status
                    Due_Date
                    Assigned_To
                    "Approve"
                    "Reject"
                )
            )
        )
        menu
        (
            header ( Edit  Duplicate  Delete )
        )
    )
}
```
