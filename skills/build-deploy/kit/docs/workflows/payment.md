# Payment Workflow — DS Script Reference

> **Container section:** `workflow → payment { … }`

Payment workflows execute when a payment action completes on a form record.
They contain two distinct action blocks — one for **successful** payments and
one for **failed** payments.

---

## 0  Workflow File Skeleton

A payment-workflow file contains just the named workflow block for that single payment workflow.

```
<Payment_Link_Name> as "<Display Name>"
{
    type = payment
    form = <Form_Link_Name>
    ...
}
```

---

## 1  Syntax

```
<Payment_Link_Name> as "<Display Name>"
{
    type = payment
    form = <Form_Link_Name>[<criteria>]
    status = inactive                       ← only when disabled
    amount field = <Field_Link_Name>

    on success
    {
        actions { … }
    }

    on failure
    {
        actions { … }
    }
}
```

---

## 2  Header Properties

| Property | Type | Description | When Emitted |
|----------|------|-------------|--------------|
| `type` | `string` | Always `payment` | Always |
| `form` | `string` | Base form link name + optional `[<criteria>]` | Always |
| `status` | `string` | `inactive` | When the workflow is disabled |
| `amount field` | `string` | Link name of the currency / number field that holds the payment amount | Always |

### 2.1  Criteria

When the payment workflow has a filter criteria it appears inside `[…]`:

```
form = Invoices[Total > 0]
```

### 2.2  Amount Field

```
amount field = Invoice_Total
```

---

## 3  `on success` Block

Runs when the payment transaction succeeds.

```
on success
{
    actions
    {
        success message "Payment received!";
        sendmail ( … )
    }
}
```

---

## 4  `on failure` Block

Runs when the payment transaction fails.

```
on failure
{
    actions
    {
        sendmail
        (
            from : billing@example.com
            to   : input.Customer_Email
            subject : "Payment Failed"
            message : "Your payment could not be processed."
        )
    }
}
```

---

## 5  Actions

Both blocks use the standard task pipeline.  Any task type supported by form
workflows is also valid here — email, SMS, set field value, custom scripts, etc.

See [`tasks.md`](tasks.md) for the full task reference.

---

## 6  Sample

```
Order_Payment as "Order Payment Processing"
{
    type = payment
    form = Orders[Total > 0]
    amount field = Order_Total

    on success
    {
        actions
        {
            Payment_Status = "Paid";
            Payment_Date = zoho.currentdate;
            success message "Payment successful! Thank you.";
            sendmail
            (
                from : billing@example.com
                to   : input.Customer_Email
                subject : "Payment Confirmation"
                message : "Your payment of $" + input.Order_Total + " has been received."
            )
        }
    }

    on failure
    {
        actions
        {
            Payment_Status = "Failed";
            sendmail
            (
                from : billing@example.com
                to   : input.Customer_Email
                subject : "Payment Failed"
                message : "We were unable to process your payment. Please try again."
            )
            sendmail
            (
                from : billing@example.com
                to   : admin@example.com
                subject : "Payment Failure Alert"
                message : "Payment failed for order " + input.Order_ID
            )
        }
    }
}
```

---

## 7  Related Documents

| Document | Description |
|----------|-------------|
| [`tasks.md`](tasks.md) | Full task / action macro reference |
| [`overview.md`](overview.md) | Workflow container structure |
| [`formWorkflows.md`](formWorkflows.md) | Form-event workflow details |
