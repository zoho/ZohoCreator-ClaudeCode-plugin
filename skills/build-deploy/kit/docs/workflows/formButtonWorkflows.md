# Form Button Workflows

Trigger actions when a user clicks a custom **button** placed on a **stateless form**. They are a specialised subset of form workflows with specific constraints documented below.

> **Rules**
>
> Form button workflows apply **only** to **stateless forms** — forms declared
> with `store data in zc = false` (see
> [stateless_forms.md](../forms/stateless_forms.md)).  Only stateless forms
> support custom `type = button` actions, and each such button triggers its own
> `on click` workflow.

## 0  Workflow File Skeleton

Named workflow block for that single button.

```
<Workflow_Link_Name> as "<Display Name>"
{
    type = form
    form = <Stateless_Form_Link_Name>      ← must be a stateless form
    button = <Button_Link_Name>
    ...
}
```

## 1  Syntax

```
<Workflow_Link_Name> as "<Display Name>"
{
    type = form
    form = <Stateless_Form_Link_Name>[<optional criteria>]   ← must be a stateless form
    button = <Button_Link_Name>
    status = inactive                       ← only when disabled
    description = "Workflow description"    ← optional

    on click
    {
        actions ( <criteria> )
        {
            on click
            (
                …deluge statements…
            )
        }
    }
}
```

> **Syntax Rules**
>
> 1. The `button` attribute is **mandatory**.  Its value must be the exact
>    **button link name** as defined in the associated form.  If the button
>    link name does not match a button present in the specified form, the
>    workflow will fail to resolve.
>
> 2. Form button workflows support **only** the `on click` event block.
>    No other event (`on success`, `on load`, `on validate`, etc.) is valid
>    for this workflow type.
>
> 3. The `execution type` attribute is **not supported** for form button
>    workflows.  Do **not** include `execution type` in the header properties.
>
> 4. **`on click` nests twice — mind the brackets.** Outer `on click { }` = event
>    block (braces); inner `on click ( )` inside `actions { }` = action macro
>    (parentheses) wrapping the Deluge script. All logic goes in the inner macro.

---

## 2  Header Properties

| Property | Type | Required | Description |
|----------|------|----------|-------------|
| `type` | `string` | Yes | Always `form`. |
| `form` | `string` | Yes | **Stateless** form link name (`store data in zc = false`), optionally followed by base criteria `[<criteria>]`. |
| `button` | `string` | **Yes** | The button link name as defined in the form. Must exactly match the button's link name in the specified form. |
| `status` | `string` | No | `inactive` — only emitted when the workflow is disabled. |
| `description` | `string` | No | Workflow description (quoted).|


### Attributes NOT Supported

| Property | Reason |
|----------|--------|
| `execution type` | Not applicable to form button workflows. Do not include this attribute. |
| `record event` | Not applicable. The trigger is the button click, not a record event. |

---

## 3  Event Block

Form button workflows support **only** the `on click` event.

| Event | Description |
|-------|-------------|
| `on click` | Triggered when the user clicks the button identified by the `button` attribute. |

No other sub-event types (e.g., `on success`, `on load`, `on validate`,
`on user input of <field>`, `on update of <field>`) are valid for form button
workflows.

---

## 4  Example — Basic Form Button Workflow

```
// Invoice_Request is a stateless form (store data in zc = false).
Send_Invoice as "Send Invoice"
{
    type = form
    form = Invoice_Request[Status == "Confirmed"]
    button = Send_Invoice_Button

    on click
    {
        actions
        {
            on click
            (
                sendmail
                (
                    from : billing@example.com
                    to : input.Customer_Email
                    subject : "Invoice for " + input.Customer_Name
                    message : "Please find your invoice attached."
                )
            )
        }
    }
}
```

## 5  Related Documents

| Document | Description |
|----------|-------------|
| [`formWorkflows.md`](formWorkflows.md) | Full form-event workflow reference (shared base syntax) |
| [`reportButtonWorkflows.md`](reportButtonWorkflows.md) | Report button workflow reference (`type = functions`, `on start`, triggered by report custom actions) |
| [`tasks.md`](tasks.md) | Full task / action macro reference |
| [stateless_forms.md § Inline Record Edit Pattern](../forms/stateless_forms.md#inline-record-edit-pattern) | Stateless form inline-edit usage patterns (stateless button workflows) |
| [`overview.md`](overview.md) | Workflow container structure |
