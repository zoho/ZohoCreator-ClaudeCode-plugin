# Form Workflow

Triggered when there is an activity on a record in a form - Created, Created or Edited, Edited, Deleted.

## 1  Workflow File Skeleton

Contains just the named workflow block for that single workflow.

```
<Workflow_Link_Name> as "<Display Name>"
{
    type = form
    form = <Form_Link_Name>
    ...
}
```

## 2  Syntax

```
<Workflow_Link_Name> as "<Display Name>"
{
    type = form
    form = <Form_Link_Name>[<optional criteria>]
    status = inactive                       ← only when disabled
    record event = <record_event>           ← header-level record event
    description = "Workflow description"    ← optional

    on <sub_event>
    {
        actions ( <criteria> )
        {
            <tasks> or <custom deluge script>
        }
    }
}
```

## 3 Rules

Follow this nesting exactly as per syntax — deviating causes parse errors:

1. **Outer block** — `<Workflow_Link_Name> as "<Display Name>" { … }`; one brace pair wraps all headers and the event block.
2. **Headers first** — all header properties (`type`, `form`, `record event`, `status`, `description`) appear before the event block, never after.
3. **One sub-event block** — exactly one `on <sub_event>` block; the sub-event must be a §5.1 type and compatible with the declared `record event` (§5.1).
4. **Actions inside sub-event** — the sub-event block holds ≥1 `actions` block, optionally with criteria: `actions ( <criteria> ) { … }`.
5. **Quoting** — double-quote display names and `description`; keyword values (`form`, `on add`, `inactive`) are unquoted.
6. **One statement per line** — each `key = value` and each task on its own line.

## 4  Header Properties

| Property | Type | Description | When Emitted |
|----------|------|-------------|--------------|
| `type` | `string` | form | Always |
| `form` | `string` | Base form link name, optionally followed by `[<criteria>]` | Always |
| `status` | `string` | `inactive` | Only when the workflow is disabled |
| `record event` | `string` | High-level record event (see §4.1) | Always |
| `description` | `string` | Workflow description (quoted) | Optional |

### 4.1 Possible Values — `record event`

Record activity that triggers the workflow.

| Record Event | Description | DS Output (`record event =`) |
|--------------|-------------|-------------------------------|
| Created | Create a new record in the form | `on add` |
| Created or Edited | Create a new record or edit an existing record | `on add or edit` |
| Edited | Edit an existing record | `on edit` |
| Deleted | Delete an existing record | `on delete` |

### 4.2 Possible Values — `status`

| Status | DS Output |
|--------|-----------|
| Inactive | `status = inactive` |
| Active | *(property omitted)* |

### 4.3 Criteria on Form

When the workflow has a base criteria it appears as a filter expression
inside `[…]`:

```
form = Orders[Status == "Placed"]
```

## 5 Sub-Event

Depending on the chosen Record Event header, you can set the exact moment the form event executes - on load, on user input of, on validate, on success.

### 5.1 Sub-Event Types & Record-Event Compatibility

The table maps each sub-event to its DS block name, when it fires, and which
`record event` values allow it.  Record-event DS output values (`on add`,
`on add or edit`, `on edit`, `on delete`) are defined in §4.1.

| DS Block Name | When It Fires | `on add` | `on add or edit` | `on edit` | `on delete` |
|---------------|---------------|:--------:|:----------------:|:---------:|:-----------:|
| `field rules` | Field-level automation rules | ✓ | ✓ | ✓ | — |
| `on load` | When the form loads | ✓ | ✓ | ✓ | — |
| `on validate` | validation before record submission  | ✓ | ✓ | ✓ | ✓ |
| `on success` | After a successful record submission | ✓ | ✓ | ✓ | ✓ |
| `on user input of <field_linkname>` | When the user types in a field | ✓ | ✓ | ✓ | — |
| `on update of <field_linkname>` | When a field value changes | — | — | ✓ | — |
| `on add row of <field_linkname>` | When a subform row is added | ✓ | ✓ | ✓ | — |
| `on delete row of <field_linkname>` | When a subform row is deleted | ✓ | ✓ | ✓ | — |

`✓` = allowed for that `record event`; `—` = not allowed.

When a subform field is involved, the format of `<field_linkname>` becomes `<field>.<subformField>` (e.g., `on user input of Items.Quantity`).

> **Note:** `on add row of` / `on delete row of` require a subform



### 5.2 Special Cases

Other workflow types use a fixed event block instead of the sub-events above:

| Workflow Condition | Event Block Name | Reference |
|--------------------|------------------|-----------|
| Form button workflow (a.k.a. stateless button workflow — **stateless forms only**) | `on click` | [`formButtonWorkflows.md`](formButtonWorkflows.md) |
| Schedule / Date workflows | `on start` | [`schedule.md`](schedule.md) |
| Report button workflows | `on start` | [`reportButtonWorkflows.md`](reportButtonWorkflows.md) |

### 5.3 Example — Sub-Event with Field

```
Send_Notification as "Send Notification"
{
    type = form
    form = Orders
    record event = on edit

    on update of Status
    {
        actions
        {
            ...
        }
    }
}
```

## 6 Actions

Inside the sub-event block the workflow has one or more `actions` block. 
```
actions ( <group criteria expression> )
{
    <tasks> or <custom deluge script>
}
```

Each **individual** `actions { }` block supports exactly **one** of the
following two forms:

**Form A — One or more tasks:**
```
actions
{
    sendmail ( … )
    pushnotification ( … )
    success message "…";
}
```

**Form B — A single custom deluge script block:**
```
actions
{
    custom deluge script
    (
        // Deluge code here
    )
}
```

**Rules:**

1. An `actions` block **can** contain either **single** `custom deluge script` block or tasks, but not both. Prefer `custom deluge script`.
2. **A workflow can have multiple `actions` blocks** inside the same sub-event block.  Each `actions` block independently follows Form A or Form B. One `actions` block can use tasks while another `actions` block in the same sub-event uses a `custom deluge script`.
3. The `field rules` sub-event block may contain **only Field Actions tasks** — `hide`, `show`, `enable`, `disable` (and the subform-row variants `hide/show add row of …`, `hide/show delete row of …`). No other tasks (`sendmail`, `success message`, etc.) and no `custom deluge script` are allowed inside `field rules`. See [`tasks.md`](tasks.md) §4 (Field Actions) for the full task syntax.

### 6.1 Examples
**Single actions block with tasks only:**
```
actions
{
    sendmail ( … )
    success message "Done!";
}
```
**Single actions block with custom deluge script only:**
```
actions
{
    custom deluge script
    (
        x = input.Quantity * input.Rate;
        Total = x;
    )
}
```
**`field rules` block — Field Actions tasks only (no other tasks, no custom deluge script):**
```
field rules
{
    actions ( Payment_Mode == "Card" )
    {
        show Card_Number, Expiry_Date;
        enable Card_Number;
    }
    actions ( Payment_Mode != "Card" )
    {
        hide Card_Number, Expiry_Date;
    }
}
```

---

## 7  Sample — Field Sub-Event workflow with Tasks

```
Update_Status_Email as "Update Status Email"
{
    type = form
    form = Orders
    description = "Sends an email when order status changes to Shipped"
    record event = on edit

    on update of Status
    {
        actions ( Status == "Shipped" )
        {
            sendmail
            (
                from : noreply@example.com
                to : input.Customer_Email
                subject : "Your Order Has Shipped"
                message : "Track your order at …"
            )
        }
    }
}
```

---

## 8  Sample — On success workflow Custom Deluge Script

```
// ✅ This actions block contains ONLY a custom deluge script (no tasks)
Auto_Assign_Priority as "Auto Assign Priority"
{
    type = form
    form = Tickets
    record event = on add

    on success
    {
        actions
        {
            custom deluge script    // ← entire actions block uses ONLY deluge script, no tasks alongside
            (
                if ( input.Severity == "Critical" )
                {
                    priority = "P1";
                    assignee = "oncall@example.com";
                }
                else if ( input.Severity == "High" )
                {
                    priority = "P2";
                    assignee = input.Team_Lead_Email;
                }
                sendmail
                (
                    from : support@example.com
                    to : assignee
                    subject : "Ticket #" + input.Ticket_ID + " assigned to you"
                    message : "A new " + input.Severity + " ticket has been assigned to you."
                )
            )
        }
    }
}
```
---

## 9  Sample — Subform Field Sub-Event Workflow with Custom Deluge Script


```
Calculate_Line_Total as "Calculate Line Total"
{
    type = form
    form = Invoice
    record event = on add or edit

    on user input of Items.Quantity
    {
        actions
        {
            custom deluge script
            (
                qty = Items.Quantity;
                rate = Items.Unit_Price;
                Items.Line_Total = qty * rate;
                Items.Tax_Amount = Items.Line_Total * 0.18;
            )
        }
    }
}
```

---

## 10  Related Documents

| Document | Description |
|----------|-------------|
| [`tasks.md`](tasks.md) | Full task / action macro reference |
| [`overview.md`](overview.md) | Workflow container structure |
| [`schedule.md`](schedule.md) | Schedule / date-based workflow configurations |
| [`formButtonWorkflows.md`](formButtonWorkflows.md) | Form button workflow reference (`on click` only, `button` mandatory, no `execution type`) |
| [`reportButtonWorkflows.md`](reportButtonWorkflows.md) | Report button workflow reference (`type = functions`, `on start`, triggered by report custom actions) |
