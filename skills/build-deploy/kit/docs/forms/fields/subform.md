# Sub-Form (Grid) Fields -- Detail

> **Parent**: [fields.md](../fields.md)

Sub-form fields embed a grid of child records within a form.

## Two Modes

A sub-form is either an **existing-form reference** OR an **inline definition** — never both.

| Mode | Use `values =` | Inline child fields | When to use |
|---|:-:|:-:|---|
| Existing-form reference | ✅ Required | ❌ Not allowed | Embed an already-defined form as a sub-form |
| Inline definition | ❌ Not allowed | ✅ Required | Define brand-new child fields only used inside this grid |

> ⚠️ **MANDATORY — mutually exclusive**: `values = <Form>.ID` references an existing form, so its fields are already defined elsewhere. You MUST NOT include inline child fields when `values` is present. Likewise, when defining inline child fields, you MUST NOT emit `values`.

## Syntax — Existing-form reference

```
<Field_Label>
(
    type = grid
    displayname = "<name>"                   -- REQUIRED on the sub-form field itself
    values = [<app>.]<FormLinkName>[<criteria>].ID
    bidirectional = <otherSideFieldLabel>    -- optional. See "bidirectional" below
    defaultrow = <int>                       -- default rows shown (if != 0)
    maxrow = <int>                           -- max rows allowed (if != -1)
    auto width = false                       -- if auto-width disabled
    sorttype = fieldbased|custom
    sort by
    (
        <fieldLink> ascending|descending
    )
    viewtype = list                          -- optional. See "viewtype" below
)
```

## Syntax — Inline definition

```
<Field_Label>
(
    type = grid
    displayname = "<name>"                   -- REQUIRED on the sub-form field itself
    defaultrow = <int>                       -- default rows shown (if != 0)
    maxrow = <int>                           -- max rows allowed (if != -1)
    auto width = false                       -- if auto-width disabled
    sorttype = fieldbased|custom
    sort by
    (
        <fieldLink> ascending|descending
    )
    viewtype = list                          -- optional. See "viewtype" below
    <inline child fields>                    -- defined here; NO row/column on these
)
```

## viewtype

`viewtype` is **optional**. It controls how end-users add rows to the sub-form:

| `viewtype` value | Behaviour |
|---|---|
| `list` | Each entry opens as a **popup form**. User fills the popup, saves, and the row is added. |
| _(omitted)_ | Rows are added **inline / spreadsheet-style** — the user types directly into the grid cells. |

## sort by

`sort by` sets the default row ordering of the grid. Pair it with `sorttype = fieldbased` (sort on a field) or `sorttype = custom`.

```
sorttype = fieldbased
sort by
(
    <fieldLink> ascending|descending
)
```

- `<fieldLink>` is the link name of a field in the sub-form's rows.
- **Lookup fields**: if `<fieldLink>` is a lookup field, sort by one of its columns using dot notation — `<lookupField>.<fieldLink>` (e.g. `Customer.Name ascending` sorts the grid by the `Name` field of the looked-up `Customer` record).

## bidirectional

`bidirectional = <otherSideFieldLabel>` creates a **two-way link** between the sub-form and its referenced (parent) form. Applies only to **existing-form reference** mode.

- When a record on either side is updated, the change is **automatically reflected on the other side** without a workflow or script.
- The `<otherSideFieldLabel>` is the link name of the reciprocal lookup field defined on the referenced form.
- Use this whenever the parent form should reflect changes made on the sub-form's rows (e.g. a `Project` form embeds `Tasks` as a sub-form, and each `Task` points back to its `Project` — defining `bidirectional` keeps both sides in sync).
- Omit `bidirectional` for one-way / read-only sub-form references.
- **Not applicable** to inline sub-forms (no other form exists to link to).

## Key Rules

> ⚠️ **MANDATORY — `displayname` on the sub-form field**: the parent sub-form field (the `type = grid` block) MUST always have `displayname = "..."`, in both modes, even when it would equal the link name. Do NOT apply the general "only if link name != display name" shortcut from [fields.md](../fields.md) to sub-forms. In inline mode, each child field also gets its own `displayname`.

- Child fields inside a sub-form do NOT get `row`/`column` properties.
- The sub-form container itself CAN have `row`, `column`, `width`.

> ⚠️ **MANDATORY — Sub-form must live in its own dedicated section**: Because a sub-form expands into a full child grid with multiple inner fields, it MUST be placed **alone** in its own section (no other sibling fields share that section). That dedicated section MUST have `visibility = false`. The sub-form field itself uses normal `row`/`column`/`width` and matches the section's `row`.

## Showing a sub-form in reports

One sub-field: a direct column `<SubformLinkName>.<SubFieldLinkName> as "<label>"`. Two or more: ONE column named `<SubformLinkName>` with `field = <Sub.A> + "<delimiter>" + <Sub.B>`. Never list several sub-fields of one sub-form as separate dotted columns. See [reports/field-columns.md](../../reports/field-columns.md#subform-columns).

## Example

The sub-form sits **alone** in its own section with `visibility = false`:

```
Projects_Section
(
    type = section
    displayname = "Projects"
    visibility = false
    row = 3
    column = 1
)
Projects
(
    type = grid
    displayname = "Assigned Projects"
    defaultrow = 1
    maxrow = 10
    sorttype = fieldbased
    sort by
    (
        Start_Date ascending
    )
        Project_Name
        (
            type = text
            displayname = "Project Name"
        )
        Project_Role
        (
            type = picklist
            displayname = "Role"
            values = {"Developer","Lead","Manager","QA"}
            initial value = "Developer"
        )
        Start_Date
        (
            type = date
            displayname = "Start Date"
        )
    row = 3
    column = 1
    width = medium
)
```

