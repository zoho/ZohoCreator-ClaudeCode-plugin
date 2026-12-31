# Approval Workflow — DS Script Reference

> **Container section:** `workflow → approval { … }`

Approval workflows model multi-level record approval processes.  A record
enters the process when it matches an optional criteria, passes through one or
more approval levels, and at each level designated approvers can **approve** or
**reject** the record.

---

## 1  Syntax

```
<Approval_Link_Name> as "<Display Name>"
{
    type = approval
    form = <Form_Link_Name>[<criteria>]
    status = inactive                            ← only when disabled
    display fields = [Field1, Field2]            ← optional
    recall request = true                        ← optional

    on start
    {
        actions { … }
    }

    on level 1
    {
        approvers
        (
            field = Approver_Field
        )

        on approve
        {
            display name = "Accept"
            actions { … }
        }

        on reject
        {
            display name = "Decline"
            actions { … }
        }
    }

    on level 2
    {
        approvers
        (
            users = ["user1@example.com", "user2@example.com"]
        )

        on approve  { … }
        on reject   { … }
    }
}
```

---

## 2  Header Properties

| Property | Type | Description | When Emitted |
|----------|------|-------------|--------------|
| `type` | `string` | Always `approval` | Always |
| `form` | `string` | Base form link name + optional `[<criteria>]` | Always |
| `status` | `string` | `inactive` | When the approval is disabled |
| `display fields` | `string` | Comma-separated field link names inside `[…]` | When display fields are configured |
| `recall request` | `boolean` | `true` | When the approval is recallable |

### 2.1 Criteria

If the approval has a criteria expression it appears after the form name. Criteria follows Deluge conditional operator syntax — see [filters-sorting.md](../reports/filters-sorting.md).

```
form = Expenses[Amount > 1000]
```

---

## 3  `on start` Block

The initial workflow that runs when a record enters the approval process:

```
on start
{
    actions ( <criteria> )
    {
        …tasks…
    }
}
```

---

## 4  `on level <n>` Blocks

Each approval step generates a level block:

```
on level <n>
{
    approvers ( … )

    on approve
    {
        display name = "<custom button text>"    ← only when ≠ "Approve"
        actions { … }
    }

    on reject
    {
        display name = "<custom button text>"    ← only when ≠ "Reject"
        actions { … }
    }
}
```

---

## 5  Approver Configuration

The `approvers ( … )` block appears inside each level when the approver type
is set.  The format depends on the approver type:

| Approver Type | Syntax |
|---------------|--------|
| Field | `field = <field_link_name>` |
| Users | `user = "email@example.com"` (single) or `users = ["a@x.com", "b@x.com"]` (multiple) |
| Role | `role = "<role_name>"` |

> **Privacy note:** User email addresses for the Users approver type are only
> emitted during patch, copy-app, or ADLM listing exports.  Normal exports
> omit the `approvers` block entirely for Users type.

### 5.1 Single vs Multiple Users

```
// Single user
approvers
(
    user = "manager@example.com"
)

// Multiple users
approvers
(
    users = ["manager@example.com", "director@example.com"]
)
```

---

## 6  Approve / Reject Display Names

Custom button text is emitted only when it differs from the defaults:

| Block | Default | Property |
|-------|---------|----------|
| `on approve` | `"Approve"` | `display name = "<custom text>"` |
| `on reject` | `"Reject"` | `display name = "<custom text>"` |

---

## 7  Actions Inside Approve / Reject

Each block's actions contain standard task statements:

```
on approve
{
    actions
    {
        sendmail ( … )
        Status = "Approved";
    }
}
```

See [`tasks.md`](tasks.md) for the complete task reference.

---

## 8  Sample

```
Expense_Approval as "Expense Approval Process"
{
    type = approval
    form = Expenses[Amount > 500]
    display fields = [Employee_Name, Amount, Category]
    recall request = true

    on start
    {
        actions
        {
            Status = "Pending";
        }
    }

    on level 1
    {
        approvers
        (
            field = Manager
        )

        on approve
        {
            actions
            {
                sendmail
                (
                    from : hr@example.com
                    to   : input.Employee_Email
                    subject : "Expense Approved (Level 1)"
                    message : "Your expense has been approved by your manager."
                )
            }
        }

        on reject
        {
            display name = "Decline"
            actions
            {
                Status = "Rejected";
            }
        }
    }

    on level 2
    {
        approvers
        (
            role = "Finance Manager"
        )

        on approve
        {
            display name = "Final Approve"
            actions
            {
                Status = "Approved";
                Reimbursement_Date = zoho.currentdate;
            }
        }

        on reject
        {
            actions
            {
                Status = "Rejected";
            }
        }
    }
}
```

---

## 9  Related Documents

| Document | Description |
|----------|-------------|
| [`tasks.md`](tasks.md) | Full task / action macro reference |
| [`overview.md`](overview.md) | Workflow container structure |
| [`formWorkflows.md`](formWorkflows.md) | Form-event workflow details |
| [`filters-sorting.md`](../reports/filters-sorting.md) | Deluge conditional operator syntax for criteria expressions |
