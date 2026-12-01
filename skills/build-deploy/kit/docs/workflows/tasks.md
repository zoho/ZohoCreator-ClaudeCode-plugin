# Tasks / Actions — DS Script Reference

> **Used by:** All workflow types (form, schedule, approval, blueprint, batch,
> payment)

Tasks are the individual action statements that appear inside an `actions { … }` block.  Each task is one **action** the workflow performs.  Every action belongs to one of five **action types** — Notification, Field Actions, Data Access, Integrations, and Custom Action — covered in §3–§7 below.

---

## 1  Action Block Structure

```
actions ( <optional criteria expression> )
{
    …one or more task statements…
}
```

- The **criteria** clause is present only when the workflow group has a
  criteria ID configured.
- The `actions` block is emitted only when the group has at least one action.

---

## 2  Action Type Overview

Pick the action type, then the action; emit the matching DS statement.

| Action Type   | Action                      | DS Statement                      |
| ------------- | --------------------------- | --------------------------------- |
| Notification  | Send Email                  | `sendmail ( … )`                  |
|               | Send SMS                    | `sendsms ( … )`                   |
|               | Send Mobile Notification    | `pushnotification ( … )`          |
|               | Show Success Message        | `success message "…";`            |
|               | Redirect to a URL           | `openURL("…", "…");`              |
| Field Actions | Hide Fields                 | `hide …;`                         |
|               | Show Fields                 | `show …;`                         |
|               | Enable Fields               | `enable …;`                       |
|               | Disable Fields              | `disable …;`                      |
|               | Set Field Value             | `<field> = <value>;`             |
| Data Access   | Add Record                  | `insert into <form> [ … ]`        |
|               | Update Record               | `update <form>[<criteria>] [ … ]` |
|               | Delete Record               | `delete from <form>[<criteria>];` |
| Integrations  | Push data to Zoho CRM       | `<service>.<action>(<params>);`   |
|               | Push data to Zoho Recruit   | `<service>.<action>(<params>);`   |
|               | Push data to Salesforce     | `<service>.<action>(<params>);`   |
|               | Push data to QuickBooks     | `<service>.<action>(<params>);`   |
| Custom Action | On form load                | `custom deluge script ( … )`      |
|               | On form validation          | `custom deluge script ( … )`      |
|               | On form submission          | `custom deluge script ( … )`      |

> **Subform row visibility** (`hide/show add row`, `hide/show delete row`) is a
> Field Actions variant — see §4.3.

---

## 3  Notification Actions

Notify a recipient or the current user — by email, SMS, mobile push, an
on-screen message, or a redirect.

### 3.1  Send Email — `sendmail`

```
sendmail
(
    from : <sender>
    to   : <recipients>
    bcc  : <bcc>                ← optional
    cc   : <cc>                 ← optional
    reply to : <reply-to>       ← optional
    subject  : "<subject>"
    message  : "<body>"
    content type : plain text   ← optional (default HTML)
    attachments  : <attachment> ← optional
    language : French           ← optional
)
```

#### Content Type

Emitted only when the content type is not HTML:

```
content type : plain text
```

#### Attachments

| Scenario | Syntax |
|----------|--------|
| View / report attachment | `attachments : view : <viewLinkName> as pdf` |
| File-upload field | `attachments : file : <fieldLinkName>` |
| Both combined | `attachments : view : <view> as pdf, file : <field>` |
| Template attachment | `attachments : template : <templateLinkName> as inline` or `as pdf` |

Special template values:

| Raw Value | Output |
|-----------|--------|
| `"0"` | `_default` |
| `"1"` | `_default1` |
| Any other | template link name |

#### Language

Emitted when the language is set and is not `"English"`:

```
language : French
```

### 3.2  Send SMS — `sendsms`

```
sendsms
(
    to      : "<phone number>"
    message : "<message text>"
    connection : <connectionName>   ← optional
)
```

| Property | Description | When Emitted |
|----------|-------------|--------------|
| `to` | Phone number | Always |
| `message` | Message text | Always |
| `connection` | Connection name | Only when configured |

### 3.3  Send Mobile Notification — `pushnotification`

```
pushnotification
(
    sender type : "<type>"
    to          : "<recipient>"
    title       : "<title>"
    message     : "<message>"
    view        : "<viewLinkName>"
)
```

| Property | Description |
|----------|-------------|
| `sender type` | e.g., `"admin"` |
| `to` | User or role |
| `title` | Notification title (quoted) |
| `message` | Notification body (quoted) |
| `view` | Target view link name (quoted) |

### 3.4  Show Success Message — `success message`

```
success message "Record submitted successfully!";
```

### 3.5  Redirect to a URL — `openURL`

Redirects the user to a URL, form, report, or page.

```
openURL("<url>", "<target>");
```

#### URL Resolution

| Component Type | Output URL |
|----------------|------------|
| Form | `#Form:<componentLinkName>` |
| Report / View | `#Report:<componentLinkName>` |
| Page | `#Page:<componentLinkName>` |
| External URL | raw URL string |

#### Target Type

| Target | DS String |
|--------|-----------|
| Same window | `"same window"` |
| New window | `"new window"` |
| Parent window | `"parent window"` |

---

## 4  Field Actions

Control the visibility, editability, and value of fields on the current record.

### 4.1  Hide / Show / Disable / Enable Fields

All four share the same structure and accept one or more comma-separated fields:

```
hide Field_Name;
hide Field_A, Field_B;

show Field_Name;

disable Field_Name;

enable Field_Name;
```

### 4.2  Set Field Value

Sets one or more field values on the current record.

```
Field_Name = "value";
Amount = input.Qty * input.Unit_Price;
```

### 4.3  Subform Row Visibility

Show or hide the add / delete row controls of a subform:

```
hide add row of Subform_Name;
show add row of Subform_Name;
hide delete row of Subform_Name;
show delete row of Subform_Name;
```

---

## 5  Data Access Actions

Create, modify, or remove records in any form of the application.

### 5.1  Add Record — `insert into`

```
insert into Target_Form
[
    Field_A = "value"
    Field_B = input.Source_Field
]
```

### 5.2  Update Record — `update`

```
update Target_Form[<criteria>]
[
    Status = "Approved"
]
```

### 5.3  Delete Record — `delete from`

```
delete from Target_Form[<criteria>];
```

---

## 6  Integration Actions

Push data to an external iPaaS service via an `invokeurl` action.  The named
push targets — **Zoho CRM**, **Zoho Recruit**, **Salesforce**, and
**QuickBooks** — each substitute for `<service>` in the same statement shape.

```
ServiceName.ActionName(params);
ServiceName.v2.ActionName(params);
```

| Property | Description |
|----------|-------------|
| `serviceName` | Name of the external service (e.g., Zoho CRM, Salesforce) |
| `versionName` | Optional version segment (emitted only when present) |
| `actionName` | Action / endpoint name |
| `parameters` | Deluge parameter string |

---

## 7  Custom Actions

Run your own Deluge at a form event — **on form load**, **on form validation**,
or **on form submission**.  The trigger is set by the workflow event (see
[`formWorkflows.md`](formWorkflows.md)); the action body is always wrapped in a
`custom deluge script ( … )` block.

### 7.1  Custom Deluge Script

```
custom deluge script
(
    if ( Status == "New" )
    {
        Stage = "Active";
    }
)
```

### 7.2  Function Call

When the custom action is a function call, it is still enclosed in the
`custom deluge script` block:

```
custom deluge script
(
    thisapp.Calculate_GST(amount, rate)
)
```

or cross-app:

```
custom deluge script
(
    OtherApp.Utility_Function(param1)
)
```

| Condition | Prefix |
|-----------|--------|
| Function belongs to the current application | `thisapp.` |
| Function belongs to another application | `<OtherApp_DelugeLink>.` |
| Function has a namespace | `thisapp.<nameSpace>.` |

Arguments are the Deluge argument string for the function call.

### 7.3  Form Component Action

For non-function custom processes bound to a form component (e.g., a field's
validation script):

```
validate of Date_Field
(
    <script>
)
```

Sub-types include form component actions, subform actions, and button on-click
handlers.

---

## 8  Complete Action Block Example

```
on success
{
    actions ( Status == "Approved" )
    {
        Payment_Status = "Confirmed";
        Approved_Date = zoho.currentdate;

        sendmail
        (
            from    : billing@example.com
            to      : input.Customer_Email
            cc      : finance@example.com
            subject : "Invoice Approved"
            message : "Your invoice has been approved."
            attachments : view : Invoice_Report as pdf
        )

        sendsms
        (
            to      : "+15551234567"
            message : "Your invoice is approved."
            connection : twilio_conn
        )

        update Invoice_Archive[ID == input.ID]
        [
            Archived_Status = "Approved"
        ]

        custom deluge script
        (
            thisapp.Log_Event("APPROVAL", input.ID)
        )
    }
}
```

---

## 9  Related Documents

| Document | Description |
|----------|-------------|
| [`formWorkflows.md`](formWorkflows.md) | Form workflow — most common task consumer |
| [`approval.md`](approval.md) | Approval workflow — uses `on approve` / `on reject` hooks |
| [`blueprint.md`](blueprint.md) | Blueprint transitions — uses `custom deluge script` |
| [`batch_workflow.md`](batch_workflow.md) | Batch workflow — lifecycle hooks |
| [`payment.md`](payment.md) | Payment workflow — `on success` / `on failure` hooks |
| [`functions.md`](functions.md) | Custom function definitions |
| [`overview.md`](overview.md) | Workflow container structure |
