# Report Button Workflow

Execute when a user clicks a **custom action** (button)
defined on a report — either in the report header toolbar or on an individual
record row.

## 0  Workflow File Skeleton

Named workflow block for that single button.
```
<Workflow_Link_Name> as "<Display Name>"
{
    type = functions
    form = <Form_Link_Name>
    ...
}
```

## 1  Syntax

```
<Workflow_Link_Name> as "<Display Name>"
{
    type = functions
    form = <Base_Form_Link_Name>[<optional criteria>]
    execution type = for each record | collection of records
    status = inactive                       ← only when disabled
    description = "Workflow description"    ← optional

    on start
    {
        actions ( <criteria> )
        {
            ← Possibility 1: Direct function call
            thisapp.Function_Name(args);

            ← Possibility 2: Direct Deluge script in on click block
            on click
            (
                …deluge statements…
            )

            ← Standard tasks (sendmail, set, insert, etc.)
            …tasks…               ← see tasks.md
        }
    }
}
```

> **Syntax Rules**
>
> 1. `type` must be **`functions`**.
>
> 2. `form` is **mandatory**.  Its value is the **link name of the base form**
>    behind the report on which the custom action is defined.  It is **not** the
>    report link name.
>
> 3. `execution type` is **mandatory**.  It specifies how the workflow runs
>    over records (see §2.1).
>
> 4. Report button workflows support **only** the `on start` event block.
>    No other event (`on success`, `on load`, `on validate`, etc.)
>    is valid for this workflow type.
>
> 5. Inside `actions`, Deluge code can appear in **two ways** (see §3.1):
>    - **Direct function call** — call an existing function directly
>      (e.g., `thisapp.Fn(args)`), no wrapper block needed.
>    - **Direct Deluge script** — inline Deluge statements must be enclosed
>      in an `on click ( … )` block within `actions`.
>
> 6. For standard task types (sendmail, set field value, insert/update/delete,
>    etc.), see [`tasks.md`](tasks.md).
>
> 7. The workflow must be referenced by its **link name** in a custom action
>    definition on the report (via `workflow = <Workflow_Link_Name>`) for it to
>    be triggered.  See [custom-actions.md](../reports/custom-actions.md) for
>    the full custom action DS reference.

---

## 2  Header Properties

| Property | Type | Required | Description |
|----------|------|----------|-------------|
| `type` | `string` | Yes | Always **`functions`** |
| `form` | `string` | Yes | Base form link name of the report, optionally followed by `[<criteria>]`. |
| `execution type` | `string` | **Yes** | How the workflow runs over records (see §2.1). |
| `status` | `string` | No | `inactive` — only emitted when the workflow is disabled. |
| `description` | `string` | No | Workflow description (quoted).|


### 2.1  `execution type` — Record Scope

| DS Output (`execution type =`) | Description |
|--------------------------------|-------------|
| `for each record` | Workflow executes once per individual record (row-level actions). |
| `collection of records` | Workflow executes once for a bulk selection of records (header-level actions with `execute action for collection of records`). |


### Attributes NOT Supported

| Property | Reason |
|----------|--------|
| `button` | Not applicable. Report button workflows are triggered via custom actions, not form buttons. For form button workflows, see [`formButtonWorkflows.md`](formButtonWorkflows.md). |
| `record event` | Not applicable. The trigger is the custom action click, not a record event. |

---

## 3  Event Block

Report button workflows support **only** the `on start` event.

| Event | Description |
|-------|-------------|
| `on start` | Triggered when the user clicks the custom action button on the report. |

No other sub-event types (e.g., `on success`, `on load`, `on validate`,
`on user input of <field>`, `on update of <field>`) are valid
for report button workflows.

### 3.1  Actions Inside `on start`

The `on start` block contains an `actions` block where the workflow's logic is
defined.  Actions can include **tasks** (see [`tasks.md`](tasks.md) for the
full task / action macro reference) and **Deluge code**.

For Deluge code within report button workflow actions, there are **two
possibilities**:

#### Possibility 1 — Call an Existing Function (Direct Function Call)

When you want to invoke an **already-defined function**, you write a direct
function call statement inside `actions`.  This does **not** require a
`custom deluge script` block or an `on click` wrapper — the function call is
written directly:

```
on start
{
    actions
    {
        thisapp.Calculate_GST(input.Amount, input.Rate);
    }
}
```

Cross-application function calls follow the same pattern:

```
on start
{
    actions
    {
        OtherApp.Utility_Function(input.Param1)
    }
}
```

| Condition | Prefix |
|-----------|--------|
| Function belongs to the current application | `thisapp.` |
| Function has a namespace | `thisapp.<nameSpace>.` |

#### Possibility 2 — Direct Deluge Script (Enclosed in `on click`)

When you want to write **custom Deluge statements** directly (rather than
calling an existing function), the Deluge code must be enclosed within an
**`on click`** block inside `actions`:

```
on start
{
    actions
    {
        on click
        (
            input.Status = "Approved";
            input.Approved_By = zoho.loginuser;
            input.Approved_On = zoho.currentdate;

            sendmail
            (
                from : hr@example.com
                to : input.Assigned_To_Email
                subject : "Task Approved: " + input.Task_Name
                message : "Your task has been approved."
            )
        )
    }
}
```

> **⚠️ Important:** The `on click` block here is a **script container** for
> direct Deluge statements within report button workflow actions.  It is **not**
> the same as the `on click` event used in form button workflows (which is a
> top-level event block triggered by a form button).  In report button
> workflows, `on click` appears **inside** `actions` to wrap inline Deluge code.

#### Summary — Deluge in Report Button Workflow Actions

| Approach | Syntax | When to Use |
|----------|--------|-------------|
| **Direct function call** | `thisapp.Function_Name(args)` directly inside `actions { }` | Calling an existing reusable function |
| **Direct Deluge script** | Deluge statements inside `actions { on click ( … ) }` | Writing custom inline Deluge logic |

> **📘 Task reference:** For all other action types (sendmail, set field value,
> insert/update/delete records, etc.), see [`tasks.md`](tasks.md).

---

## 4  Custom Action Workflow Definition

A report button workflow does **not** execute in isolation — it must be
**connected to a custom action** defined on a report.  The custom action's
`workflow` attribute references the report button workflow by its link name.

### 4.1  How the Connection Works

```
┌─────────────────────────────────────────────────────────────┐
│  REPORT (e.g., list Task_Board)                             │
│                                                             │
│  custom action "Approve Task"                               │
│  (                                                          │
│      workflow = WF_Approve_Task        ◄── references the   │
│      show action for each record = true    workflow below   │
│      ...                                                    │
│  )                                                          │
└────────────────────────┬────────────────────────────────────┘
                         │
                         ▼
┌─────────────────────────────────────────────────────────────┐
│  WORKFLOW  →  functions { }                                  │
│                                                             │
│  WF_Approve_Task as "Approve Task"                          │
│  {                                                          │
│      type = functions                                       │
│      form = Tasks                                           │
│      execution type = for each record                       │
│                                                             │
│      on start                                               │
│      {                                                      │
│          actions {                                          │
│              thisapp.Fn(args)     ← function call           │
│              on click ( …deluge… ) ← inline script         │
│              …tasks…              ← see tasks.md           │
│          }                                                  │
│      }                                                      │
│  }                                                          │
└─────────────────────────────────────────────────────────────┘
```

### 4.2  Custom Action Definition Reference

The custom action is defined **inside the report** (see
[`custom-actions.md`](../reports/custom-actions.md) for full syntax).  The
relevant attributes that connect it to this workflow are:

| Custom Action Attribute | Description |
|-------------------------|-------------|
| `workflow = <link_name>` | **Mandatory.** References the report button workflow's link name.|
| `show action for each record` | When `true`, renders the action as a visible button per record row. |
| `show action in view header` | When `true`, renders the action in the report header toolbar. |
| `show action in edit record menu` | When `true`, makes the action available in the record's context menu (⋮ / right-click). |
| `execute action for collection of records` | Enables bulk execution. The connected workflow must have `execution type = collection of records`. |
| `condition` | Optional criteria to conditionally show/hide the action per record. |
| `success message` | Optional feedback message after execution. |
| `confirmation before execution` | Optional confirmation dialog block. |

> **📘 Full custom action reference:** [`custom-actions.md`](../reports/custom-actions.md)
> covers all placement levels (header-level, row-level visible button,
> row-level menu item), attribute applicability, confirmation dialogs,
> and complete examples.

### 4.3  Custom Action DS Structure (Inline Summary)

**Row-level visible button** — defined inside `show all rows from <form> ( … )`:

```
custom action "<Display Name>"
(
    workflow = <Workflow_Link_Name>
    show action for each record = true
    column header = "<Column Label>"
    success message = "<message>"
    condition = (<criteria>)
    confirmation before execution
    (
        message for individual record = "<message>"
        confirm button text = "<text>"
        cancel button text = "<text>"
    )
)
```

**Header-level action** — defined inside the `custom actions ( … )` block:

```
custom actions
(
    "<Display Name>"
    (
        workflow = <Workflow_Link_Name>
        show action in view header = true
        execute action for collection of records
        success message = "<message>"
        confirmation before execution
        (
            message for multiple records = "<message>"
            confirm button text = "<text>"
            cancel button text = "<text>"
        )
    )
)
```

---

## 5  DS Placement — Where Report Button Workflows Appear

Report button workflows are emitted inside the
`workflow { functions { … } }` section:

```
workflow
{
    functions
    {
        ← Report button workflows appear here

        WF_Approve_Task as "Approve Task"
        {
            type = functions
            form = Tasks
            execution type = for each record

            on start
            {
                actions
                {
                    …
                }
            }
        }
    }
}
```

> **Note:** Report button workflows are placed inside `workflow { functions { } }`,
> separate from form-event workflows and stateless button workflows
> which appear inside `workflow { form { } }`. 

---

## 6  Example — Row-Level Custom Action (Single Record)

### 6.1  The Workflow (Direct Deluge Script — Possibility 2)

```
WF_Approve_Task as "Approve Task"
{
    type = functions
    form = Tasks
    execution type = for each record

    on start
    {
        actions
        {
            on click
            (
                input.Status = "Approved";
                input.Approved_By = zoho.loginuser;
                input.Approved_On = zoho.currentdate;

                sendmail
                (
                    from : hr@example.com
                    to : input.Assigned_To_Email
                    subject : "Task Approved: " + input.Task_Name
                    message : "Your task has been approved."
                )
            )
        }
    }
}
```

### 6.2  Alternative — Calling an Existing Function (Possibility 1)

If the approval logic is already defined in a reusable function:

```
WF_Approve_Task as "Approve Task"
{
    type = functions
    form = Tasks
    execution type = for each record

    on start
    {
        actions
        {
            thisapp.Approve_Task_Handler(input.ID, input.Assigned_To_Email);
        }
    }
}
```

### 6.3  The Custom Action (on the Report)

```
show all rows from Tasks
(
    Task_Name
    Status
    Assigned_To

    custom action "Approve Task"
    (
        workflow = WF_Approve_Task
        show action for each record = true
        column header = "Approve Task"
        success message = "Task approved successfully"
        condition = (Status == "Pending")
        confirmation before execution
        (
            message for individual record = "Approve this task?"
            confirm button text = "Approve"
            cancel button text = "Cancel"
        )
    )
)
```

---

## 7  Example — Header-Level Bulk Action (Collection of Records)

### 7.1  The Workflow (Direct Deluge Script — Possibility 2)

```
WF_Bulk_Close_Tasks as "Bulk Close Tasks"
{
    type = functions
    form = Tasks
    execution type = collection of records

    on start
    {
        actions
        {
            on click
            (
                for each rec in input.records
                {
                    rec.Status = "Closed";
                    rec.Closed_On = zoho.currentdate;
                }
            )
        }
    }
}
```

### 7.2  The Custom Action (on the Report)

```
custom actions
(
    "Bulk Close"
    (
        workflow = WF_Bulk_Close_Tasks
        show action in view header = true
        execute action for collection of records
        success message = "Selected tasks closed"
        confirmation before execution
        (
            message for multiple records = "Close all selected tasks?"
            confirm button text = "Close All"
            cancel button text = "Cancel"
        )
    )
)
```

---

## 8  Example — Open Stateless Form for Quick Edit

A common pattern is using a report button workflow to **open a stateless form**
for lightweight inline editing.

### 8.1  The Workflow (Opens the Stateless Form — Direct Deluge Script)

```
WF_Open_Change_Status as "Open Change Status Form"
{
    type = functions
    form = Tasks
    execution type = for each record

    on start
    {
        actions
        {
            on click
            (
                openUrl("#Form:Update_Task_Status?Task_Record_ID=" + input.ID, "same window");
            )
        }
    }
}
```

### 8.2  The Custom Action (Row-Level Visible Button)

```
custom action "Change Status"
(
    workflow = WF_Open_Change_Status
    show action for each record = true
    column header = "Quick Actions"
    success message = "Opening status form..."
    condition = (Status != "Done")
)
```

### 8.3  The Stateless Button Workflow (Processes the Update)

After the user fills in the stateless form and clicks a button, a separate
**stateless form button workflow** handles the actual data update:

```
WF_Update_Task_Status as "Update Task Status"
{
    type = form
    form = Update_Task_Status
    button = Update_Status

    on click
    {
        actions
        {
            on click
            (
                taskId = input.Task_Record_ID;
                update Tasks[ID == taskId]
                [
                    Status = input.New_Status
                    Updated_By = zoho.loginuser
                ]
            )
        }
    }
}
```

> **Full stateless form quick-edit pattern:** See
> [stateless_forms.md § Inline Record Edit Pattern](../forms/stateless_forms.md#inline-record-edit-pattern)
> for the end-to-end reference including form definition, report, open-form
> workflow, and update workflow.

---

## 9  Example — Menu Action with Right-Click and Record Menu

### 9.1  The Workflow

```
WF_Send_Reminder as "Send Reminder"
{
    type = functions
    form = Tasks
    execution type = for each record

    on start
    {
        actions
        {
            sendmail
            (
                from : noreply@example.com
                to : input.Assigned_To_Email
                subject : "Reminder: " + input.Task_Name + " is overdue"
                message : "Please complete this task by " + input.Due_Date
            )
        }
    }
}
```

### 9.2  The Custom Action (Menu Item)

```
custom action "Send Reminder"
(
    workflow = WF_Send_Reminder
    show action in edit record menu = true
    success message = "Reminder sent"
    condition = (Due_Date < zoho.currentdate && Status != "Done")
)
```

### 9.3  Placing in `quickview` Menus

The action must also be referenced in the `quickview` block for it to appear
in specific menus / gesture contexts:

```
quickview
(
    layout ( ... )
    menu
    (
        record
        (
            Edit
            Delete
            "Send Reminder"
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
            View Record
            "Send Reminder"
        )
    )
)
```

---

## 10  Example — Complete Report with Multiple Custom Actions and Workflows

```
list Task_Board
{
    displayName = "Task Board"

    show all rows from Tasks
    (
        Task_Name as "Task"
        (
            islinkenabled = true
        )
        Assigned_To
        Status
        Due_Date
        Priority

        custom action "Approve"
        (
            workflow = WF_Approve_Task
            show action for each record = true
            column header = "Quick Actions"
            success message = "Task approved"
            condition = (Status == "Pending")
        )

        custom action "Send Reminder"
        (
            workflow = WF_Send_Reminder
            show action in edit record menu = true
            success message = "Reminder sent"
            condition = (Due_Date < zoho.currentdate && Status != "Done")
        )
    )

    custom actions
    (
        "Bulk Close"
        (
            workflow = WF_Bulk_Close_Tasks
            show action in view header = true
            execute action for collection of records
            success message = "Selected tasks closed"
            confirmation before execution
            (
                message for multiple records = "Close all selected tasks?"
                confirm button text = "Close All"
                cancel button text = "Cancel"
            )
        )
    )
}
```

And the corresponding workflows (all inside `workflow { functions { } }`):

```
workflow
{
    functions
    {
        WF_Approve_Task as "Approve Task"
        {
            type = functions
            form = Tasks
            execution type = for each record

            on start
            {
                actions
                {
                    on click
                    (
                        input.Status = "Approved";
                        input.Approved_By = zoho.loginuser;
                    )
                }
            }
        }

        WF_Send_Reminder as "Send Reminder"
        {
            type = functions
            form = Tasks
            execution type = for each record

            on start
            {
                actions
                {
                    sendmail
                    (
                        from : noreply@example.com
                        to : input.Assigned_To_Email
                        subject : "Reminder: " + input.Task_Name
                        message : "This task is overdue."
                    )
                }
            }
        }

        WF_Bulk_Close_Tasks as "Bulk Close Tasks"
        {
            type = functions
            form = Tasks
            execution type = collection of records

            on start
            {
                actions
                {
                    on click
                    (
                        for each rec in input.records
                        {
                            rec.Status = "Closed";
                            rec.Closed_On = zoho.currentdate;
                        }
                    )
                }
            }
        }
    }
}
```

---

## 11  Report Button Workflow vs Other Workflow Types

| Aspect | Report Button Workflow | Form Button Workflow | Form Event Workflow |
|--------|----------------------|---------------------|---------------------|
| **DS `type =`** | `functions` | `form` | `form` |
| **Trigger** | Custom action click on a report | Button click on a stateless form | Record event (add/edit/delete) |
| **Event block** | `on start` | `on click` | `on success`, `on load`, `on validate`, etc. |
| **Deluge in actions** | Direct function call **or** `on click ( … )` block for inline script | `on click ( … )` block for inline script | `custom deluge script ( … )` |
| **`execution type`** | **Required** (`for each record` / `collection of records`) | Not applicable | Not applicable |
| **`button`** | Not applicable | **Required** | Not applicable |
| **`record event`** | Not applicable | Not applicable | Required |
| **Connected to** | Custom action on a report (`workflow = …`) | Button on a form (`button = …`) | Record lifecycle event |
| **DS placement** | `workflow { functions { } }` | `workflow { form { } }` | `workflow { form { } }` |

---

## 12  Related Documents

| Document | Description |
|----------|-------------|
| [`custom-actions.md`](../reports/custom-actions.md) | **Custom action definition reference** — placement levels, attributes, confirmation dialogs, and complete examples |
| [`formWorkflows.md`](formWorkflows.md) | Form-event workflow reference |
| [`formButtonWorkflows.md`](formButtonWorkflows.md) | Form button workflow reference (`on click` event, `button` mandatory) |
| [`tasks.md`](tasks.md) | Full task / action macro reference (shared by all workflow types) |
| [`overview.md`](overview.md) | Workflow container structure (`workflow { form { } }`, `workflow { functions { } }`) |
| [`functions.md`](functions.md) | Custom functions (top-level `functions { }` block — **not** the same as report button workflows despite the `type = functions` DS string) |
| [Stateless Forms § Inline Record Edit Pattern](../forms/stateless_forms.md#inline-record-edit-pattern) | End-to-end quick-edit pattern using custom actions + stateless forms |
