# Batch Workflow — DS Script Reference

> **Container section:** `workflow → batchworkflow { … }`

Batch workflows iterate over a large set of records in a form, processing them
in configurable batch sizes.  They can be triggered **on import** or **on a
recurring schedule**, and expose lifecycle hooks for initialisation, per-record
execution, success, and failure.

> **Note:** Batch workflows are not supported for integration forms.

---

## 0  Workflow File Skeleton

A batch-workflow file contains just the named workflow block for that single batch workflow.

```
<Batch_Link_Name>
{
    type = batchworkflow
    form = <Form_Link_Name>
    ...
}
```

---

## 1  Syntax

```
<Batch_Link_Name>
{
    display name = "<Display Name>"
    type = batchworkflow
    form = <Form_Link_Name>[<criteria>]
    event = "On Import" | "On Schedule"
    start = "<datetime>"                  ← schedule only
    frequency = <repeat>                  ← schedule only
    batch size = <number>
    status = active

    variables
    (
        <datatype> <name>, <datatype> <name>
    )

    on start    { … }
    on execute  { … }
    on success  { … }
    on failure  { … }
}
```

---

## 2  Header Properties

| Property | Type | Description | When Emitted |
|----------|------|-------------|--------------|
| `display name` | `string` | Quoted display name | Always |
| `type` | `string` | Always `batchworkflow` | Always |
| `form` | `string` | Base form link name + optional `[<criteria>]` | Always |
| `event` | `string` | `"On Import"` or `"On Schedule"` | Always |
| `start` | `string` | Formatted date-time of the first run (quoted) | Schedule events only |
| `frequency` | `string` | Repeat frequency display value | Schedule events only |
| `batch size` | `integer` | Number of records processed per batch — maximum value is `1000` | Always |
| `status` | `string` | `active` | When the batch process is enabled |

### 2.1  Event Types

| Trigger Type | Output |
|--------------|--------|
| Schedule | `event = "On Schedule"` |
| Import | `event = "On Import"` |

### 2.2  Frequency Values

| Value | Display |
|-------|---------|
| Once | Once |
| Daily | Daily |
| Weekly | Weekly |
| Monthly | Monthly |

### 2.3  Criteria

When the batch process has a criteria expression, it is appended to the
form name. Criteria follows Deluge conditional operator syntax — see [filters-sorting.md](../reports/filters-sorting.md).

```
form = Orders[Status == "Pending"]
```

---

## 3  Variables Block

Emitted when the batch process has variables configured:

```
variables
(
    number counter, text summary
)
```

Each variable is listed as `<dataType> <name>`, comma-separated. A maximum of **5 variables** are allowed within a batch workflow.

---

## 4  Lifecycle Hooks

All four lifecycle hooks are optional — each is emitted only when the
corresponding workflow action exists.

### 4.1  `on start`

Runs **once** before the first batch begins processing.  Useful for
initialising variables.

```
on start
{
    actions
    {
        …tasks…
    }
}
```

### 4.2  `on execute`

Runs **for each batch** of records.

```
on execute
{
    actions
    {
        …tasks…
    }
}
```

### 4.3  `on success`

Runs **once** after all batches complete successfully.

```
on success
{
    actions
    {
        …tasks…
    }
}
```

### 4.4  `on failure`

Runs **once** if any batch fails.

```
on failure
{
    actions
    {
        …tasks…
    }
}
```

---

## 5  Actions Inside Hooks

Each hook's actions use the standard task pipeline.  Any task type supported
by form workflows is also valid here.  See [`tasks.md`](tasks.md) for the
full task reference.

---

## 6  Sample — Import-triggered

```
Import_Cleanup
{
    display name = "Import Cleanup"
    type = batchworkflow
    form = Contacts
    event = "On Import"
    batch size = 200
    status = active

    on execute
    {
        actions
        {
            custom deluge script
            (
                if ( input.Email == "" )
                {
                    delete Contacts[ID == input.ID];
                }
            )
        }
    }

    on success
    {
        actions
        {
            sendmail
            (
                from : system@example.com
                to   : admin@example.com
                subject : "Import Cleanup Complete"
                message : "All invalid records have been removed."
            )
        }
    }
}
```

---

## 7  Sample — Schedule-triggered

```
Nightly_Sync
{
    display name = "Nightly Sync"
    type = batchworkflow
    form = Orders[Status == "Pending"]
    event = "On Schedule"
    start = "01-Jan-2024 02:00:00"
    frequency = Daily
    batch size = 500
    status = active

    variables
    (
        number processedCount, number failedCount
    )

    on start
    {
        actions
        {
            custom deluge script
            (
                processedCount = 0;
                failedCount = 0;
            )
        }
    }

    on execute
    {
        actions
        {
            custom deluge script
            (
                // sync logic per batch
                processedCount = processedCount + input.records.size();
            )
        }
    }

    on success
    {
        actions
        {
            sendmail
            (
                from : system@example.com
                to   : admin@example.com
                subject : "Nightly Sync Complete"
                message : "Processed: " + processedCount + " records."
            )
        }
    }

    on failure
    {
        actions
        {
            sendmail
            (
                from : system@example.com
                to   : admin@example.com
                subject : "Nightly Sync Failed"
                message : "Failed count: " + failedCount
            )
        }
    }
}
```

---

## 8  Related Documents

| Document | Description |
|----------|-------------|
| [`tasks.md`](tasks.md) | Full task / action macro reference |
| [`overview.md`](overview.md) | Workflow container structure |
| [`blueprint.md`](blueprint.md) | Blueprint workflow details |
| [`filters-sorting.md`](../reports/filters-sorting.md) | Deluge conditional operator syntax for criteria expressions |
