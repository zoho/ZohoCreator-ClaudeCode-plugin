# Schedule / Date-Based Workflows

Executes based on date or datetime field values,
or on a fixed custom date.  They are a specialisation of form workflows and
share the same outer structure (see [`formWorkflows.md`](formWorkflows.md) for
the base syntax, header properties, event blocks, and action/task rules).

Two flavours, both emitting `type = schedule`:

- **Form-date** — tied to a form; 
- **Custom-date** — not tied to a form;

### Choosing the flavour

The deciding question is **where the schedule date comes from**:

| If the schedule date is… | Use | `form` | `start` | `end` |
|---|---|---|---|---|
| Per-record (a date/datetime field on a form) | **Form-date** | present | field reference (see §2) | supported (see §3) |
| A single fixed calendar moment | **Custom-date** | **omitted** | `"yyyy-MM-dd HH:mm:ss"` literal | **not applicable** |

`frequency` and `time zone` behave identically for both flavours — the only
structural differences are the `form` property (present vs omitted), the `start`
form (field reference vs literal), and `end` (form-date only).

## 0  Workflow File Skeleton

Contains just the named workflow block for that single schedule.

```
<Schedule_Link_Name> as "<Display Name>"
{
    type = schedule
    ...
}
```

---

## 1  Additional Header Properties

Date-based workflows emit extra header properties in addition to the common
form-workflow headers:

| Property | Type | Description | When Emitted |
|----------|------|-------------|--------------|
| `form` | `string` | Source form; optionally with a criteria filter (see §1.2) | Form-date workflows; **omitted** for custom-date workflows |
| `start` | `string` | Start expression (see §2) | Always (date workflows) |
| `end` | `string` | End expression (see §3) | Only when present |
| `frequency` | `string` | Repeat interval (see §1.1) | When repeat is configured |
| `time zone` | `string` | Time-zone ID (quoted) — IANA ID (e.g. `"Asia/Kolkata"`) or a recognised abbreviation (e.g. `"IST"`) | Always (date workflows) |

### 1.1 Possible Values — `frequency`

| Repeat Config | DS Output (`frequency =`) |
|---------------|---------------------------|
| Daily | `daily` |
| Weekly | `weekly` |
| Monthly | `monthly` |
| Yearly | `yearly` |
| Once | *(property omitted)* |

> **Monthly edge case:** a `monthly` repeat skips any month in which the target
> day-of-month does not exist (e.g. the 31st in February).

### 1.2 Execution Criteria (`form` filter)

Like other form workflows, a schedule may run for **all** records or only those
matching a criteria filter.  The filter is appended to the `form` value in
square brackets (standard Deluge criteria — see
[`formWorkflows.md`](formWorkflows.md)):

```
form = All_Fields_Form[Multi_Line != ""]
form = Advance_Fields[AR is null]
```

When the schedule runs for every record, the bracket is omitted (`form = Test_Form`).

---

## 2  `start` Expression Patterns

The allowed **offset directions** and **time-period units** depend on the type
of the start-date field:

| Start-Date Field Type | Execute Workflow | Allowed Time-Period Units |
|-----------------------|------------------|---------------------------|
| `date` | On the date above | — |
| `date` | After, Before | `days`, `weeks` |
| `datetime` / `Added_Time` / `Modified_Time` | On the date above | — |
| `datetime` / `Added_Time` / `Modified_Time` | After, Before | `minutes`, `hours`, `days`, `weeks` |
| `datetime` / `Added_Time` / `Modified_Time` | After Field, Before Field | `minutes`, `hours`, `days` |

> Note: `minutes` and `hours` are **only** valid against `datetime` /
> `Added_Time` / `Modified_Time` start fields — a plain `date` field has no time
> component, so it supports only `days` / `weeks`.
>
> Note (**After Field / Before Field**): the unit is determined by the offset
> field's value, not written in the DS — the `start = <field> before <offsetField>`
> form carries no `minutes`/`hours`/`days` keyword. The units column above only
> bounds which field types the dynamic offset is allowed against.

**On the date above — field value:**

```
start = <fieldLabel>                       // datetime / Added_Time / Modified_Time
start = <fieldLabel> at "<HH:mm:ss>"       // date field — see mandatory rule below
start = Added_Time                         // system datetime field
start = Modified_Time
```

**Fixed offset — Before / After:**

```
start = before <N> <unit> from <fieldLabel>
start = after  <N> <unit> from <fieldLabel>
start = before <N> days from <fieldLabel> at "<HH:mm:ss>"     // date field
start = after  <N> weeks from <fieldLabel> at "<HH:mm:ss>"    // date field
start = after  <N> minutes from <fieldLabel>                  // datetime field
```

`<unit>` is one of `minutes`, `hours`, `days`, `weeks` per the table above.

**Dynamic offset — Before Field / After Field:**

The offset amount is read from another field rather than a literal number.  Note
the word order differs from the fixed-offset form — the start field comes first
and there is **no** `from`:

```
start = <fieldLabel> before <offsetFieldLabel>
start = <fieldLabel> after  <offsetFieldLabel>
```

`<offsetFieldLabel>` is a single-line / number field holding the offset amount.
Only valid when `<fieldLabel>` is a `datetime` / `Added_Time` / `Modified_Time`
field.

```
// Example — offset the Date_Time field value by the amount in Single_Line
start = Date_Time before Single_Line
```

**Custom Date Workflow:**

```
start = "<yyyy-MM-dd HH:mm:ss>"
```

> If the referenced `<fieldLabel>` is a plain **date** field (no time component), the `at "<HH:mm:ss>"` clause **MUST** be appended to the `start` expression. The schedule cannot be derived without a time-of-day, so omitting it produces an invalid DS.
>
> Applies to **every** `start =` form that uses a `date` `<fieldLabel>`, including the `before <N> days/weeks from <fieldLabel>` and `after <N> days/weeks from <fieldLabel>` variants. For example:
>
> ```
> // ✗ INVALID — Date_of_Birth is a `date` field; no time specified
> start = Date_of_Birth
>
> // ✓ VALID — `at "<HH:mm:ss>"` appended
> start = Date_of_Birth at "09:00:00"
>
> // ✓ VALID — Last_Modified_Time is a `datetime` field, time is implicit
> start = Last_Modified_Time
>
> // ✗ INVALID — Due_Date is a `date` field, even with `before N days from`
> start = before 2 days from Due_Date
>
> // ✓ VALID
> start = before 2 days from Due_Date at "08:30:00"
> ```

---

## 3  `end` Expression Patterns (Optional)

The `end` expression bounds when a repeating schedule stops (the UI "Execute
workflow **Until**" setting).  It is only meaningful when a `frequency` is set,
and uses the same field-value / fixed-offset forms as `start`:

```
end = <endFieldLabel>
end = before <N> <unit> from <endFieldLabel>
end = after  <N> <unit> from <endFieldLabel>
end = after  10 days from Modified_Time
```

`<unit>` follows the same per-field-type rules as `start` (see §2 table).

> **Not supported for `end`:** the dynamic **Before Field / After Field**
> (`end = <field> before <offsetField>`) form is invalid for `end`. Only the
> field-value and fixed-offset (`before/after <N> <unit> from …`) forms are allowed.
>
> **Custom-date workflows have no `end`.** `end` applies only to form-date
> workflows; a custom-date schedule (literal `start`) does not use it.

---

## 4  Event Block

Schedule / date workflows use the `on start` event block:

```
on start
{
    actions
    {
        on load
        (
            // deluge script
        )
    }
}
```

> **Empty `on start` is valid.** A schedule may declare `on start { }` with no
> `actions` / `on load` block at all (e.g. a "stateless" schedule whose only
> purpose is its trigger). When the schedule *does* run Deluge, wrap it in
> `actions { on load ( … ) }` as shown above.

## 5  Example — Date-Field Schedule Workflow
```
Birthday_Reminder as "Birthday Reminder"
{
    type = schedule
    form = Employees
    start = Date_of_Birth at "09:00:00"
    frequency = yearly
    time zone = "Asia/Kolkata"

    on start
    {
        actions
        {
            on load
            (
                // Send birthday wishes email
            )
        }
    }
}
```
## 6  Example — Custom Date Workflow

```
Year_End_Report as "Year-End Report"
{
    type = schedule
    start = "2025-12-31 23:59:00"
    time zone = "America/New_York"

    on start
    {
        actions
        {
            on load
            (
                // Generate and email the year-end report
            )
        }
    }
}
```

> **Note:** Custom date workflows do **not** have a `form` property because
> they are not tied to a specific form.
> A one-time custom Date-Time schedule will **not** reschedule itself if it is
> modified while it is executing.

---

## 7  Example — Datetime Offset with Criteria

```
Overdue_Alert as "Overdue Alert"
{
    type = schedule
    form = Advance_Fields[AR is null]
    start = after 10 minutes from Date_Time
    time zone = "IST"

    on start
    {
        actions
        {
            on load
            (
                input.Decision_box = true;
            )
        }
    }
}
```

---

## 8  Related Documents

| Document | Description |
|----------|-------------|
| [`formWorkflows.md`](formWorkflows.md) | Base form-workflow syntax, header properties, event blocks, actions & tasks |
| [`tasks.md`](tasks.md) | Full task / action macro reference |
| [`overview.md`](overview.md) | Workflow container structure |
