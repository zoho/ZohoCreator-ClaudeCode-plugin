# Integration Components — DS Generation Reference

> **Parent**: [Forms Index](./index.md)

---

## Table of Contents

1. [Overview](#1-overview)
2. [Integration Form](#2-integration-form)
3. [Integration Field](#3-integration-field)
4. [Integration Report](#4-integration-report)

---

## 1. Overview

Integration components connect Zoho Creator to external services and systems via datasources. Before creating any integration component, both the **connection** and **datasource** DS blocks must exist. If they do not, generate them as part of the same app creation flow:

1. **Connection** — generate `library/integrations/connections/<connection_name>.ds` using the connector's `link_name` (not `service_link_name`) and `permissions` from the API. If a connection for this connector already exists, reuse it. See [connections.md](../connections/connections.md).
2. **Datasource** — generate `library/integrations/datasources/<datasource_name>.ds` using the resource/field metadata from `fetchOneConnector`. See [datasources.md](../connections/datasources.md).
3. **Then** generate the integration components (forms, fields, reports) below.

The `resource.visibility` flags from the API response determine which Creator components can be generated:

| Visibility Value | Component |
|---|---|
| `form_creation` | [Integration Form](#2-integration-form) |
| `field_creation` | [Integration Field](#3-integration-field) |
| `report_creation` | [Integration Report](#4-integration-report) |

Only generate a component type when its corresponding visibility flag is present in `resource.visibility`.

### Key Constraints

- **Do NOT combine `private = true` with `must have` or `unique`** — a private field is visible only to admins; combining with mandatory or unique creates validation issues for non-admin users. See [basic_fields.md §6](./basic_fields.md#6-common-properties-all-fields)

> ⚠️ **MANDATORY — Attribute `row` Must Match Immediate Parent Section's `row`**: When `row` is specified on an integration field, its value **must** equal the `row` value of the section the field belongs to. This rule applies to all field types including integration fields. See [basic_fields.md §2](./basic_fields.md#2-section-based-field-organization).

---

## 2. Integration Form

An integration form is a Creator form backed by a datasource. When a user submits the form, the record is simultaneously written to the external service's module via the authorized connection.

**Prerequisite**: `form_creation` must be present in `resource.visibility` for the datasource's resource.

### Generating a Datasource-Backed Form

**Step 1 — Ensure connection and datasource blocks exist.** If `library/integrations/connections/<connection_name>.ds` or `library/integrations/datasources/<datasource_name>.ds` are missing, generate them first using the API workflow in [datasources.md](../connections/datasources.md). Then read `library/integrations/datasources/<datasource_name>.ds` to extract the datasource link name and all its fields.

**Step 2 — Select fields to include in the form:**
- **Skip** fields with `primary = true` (external record ID — report-only).
- **Skip** fields with `report only = true` (system-computed values, read-only in reports).
- **Include** all remaining fields.

**Step 3 — Carry forward field modifiers:**
- If the datasource field has `must have`, prefix the Creator form field with `must have`.
- Do **not** include `type` on the field — when `datasource field` is present, the type is inferred automatically from the datasource definition.

**Step 4 — Write the form:**
- Set `datasource = <datasource_link_name>` on the form (stateful forms only).
- For each included field, use the datasource field's link name as the Creator field link name and add `datasource field = <field_link_name>`. The value must be an unquoted identifier — do **not** wrap it in double quotes.

### Field Skeleton

```
[must have] <field_link_name>
(
    displayname = "<same displayname as datasource field>"
    datasource field = <field_link_name>
    row = <int>
    column = <int>
    width = medium
)
```

> **Note**: The `datasource field` property only appears when:
> 1. The form has `datasource = <link_name>` at the form level.
> 2. The field maps to a non-`report only`, non-`primary` datasource field.

### Full Form Example

Given a datasource `zoho_expense_expenses` with fields `amount` (decimal, must have), `category` (picklist, must have), `currency` (picklist, must have), `expense_date` (date, must have), `description` (textarea), and `status` (picklist, report only):

```
form Expense_Entry
{
    displayname = "Expense Entry"
    datasource = zoho_expense_expenses
    success message = "Expense submitted successfully!"

    Section
    (
        type = section
        row = 1
        column = 0
        width = medium
    )
    must have amount
    (
        displayname = "Amount"
        datasource field = amount
        row = 1
        column = 1
        width = medium
    )
    must have category
    (
        displayname = "Category"
        datasource field = category
        row = 1
        column = 1
        width = medium
    )
    must have currency
    (
        displayname = "Currency"
        datasource field = currency
        row = 1
        column = 1
        width = medium
    )
    must have expense_date
    (
        displayname = "Expense Date"
        datasource field = expense_date
        row = 1
        column = 1
        width = medium
    )
    description
    (
        displayname = "Description"
        datasource field = description
        row = 1
        column = 1
        width = medium
    )
    -- status is report only = true → not included in form

    actions
    {
        on add
        {
            Submit
            (
                type = submit
                displayname = "Submit"
            )
        }
        on edit
        {
            Update
            (
                type = submit
                displayname = "Update"
            )
            Cancel
            (
                type = cancel
                displayname = "Cancel"
            )
        }
    }
}
```

---

## 3. Integration Field

An integration field is a lookup field embedded in a regular Creator form that pulls data from a third-party datasource. It is **not** a datasource-backed form — it is a standard form with one or more fields that reference an external datasource for their values.

**Prerequisite**: `field_creation` must be present in `resource.visibility` for the datasource's resource.

> **⚠️ MANDATORY**: The `displayformat` for an integration lookup field **must NOT** be set to `ID`. The display format must reference a **single** meaningful field (e.g., `Account_Name`, `Email`). Using `ID` as the display format is **not supported** and will result in incorrect behavior.
>
> **⚠️ MANDATORY — Single Field Only**: The `displayformat` must reference exactly **one** field. Do NOT concatenate multiple fields.
>
> **⚠️ MANDATORY — Subcomponent for Name / Address Fields**: If the referenced field is a **Name** or **Address** composite field, you **must** use the subcomponent name in dot notation (e.g., `Name.first_name`, `Address.district_city`).
>
> ✅ Correct: `displayformat = [Account_Name]`
> ✅ Correct: `displayformat = [Name.first_name]`
> ❌ Wrong: `displayformat = [ID]`
> ❌ Wrong: `displayformat = [Account_Name + " (" + Industry + ")"]` — multiple fields not allowed
> ❌ Wrong: `displayformat = [Name]` — must use subcomponent

> **📝 MANDATORY — `allow new entries`**: Include the `allow new entries` option for integration lookup fields wherever applicable. This allows users to add new entries to the referenced third-party data source directly from the lookup dropdown, without navigating away from the current form. This is especially useful when the user has access to both the current form and the referenced data source — it streamlines data entry by letting users add missing reference entries on the fly.
>
> ```
> allow new entries
> [
>     displayname = "<button label>"         ← e.g., "Add New Account"
> ]
> ```

### Syntax

```
type = picklist
datasource = <dataSourceLinkName>
displayformat = [<field>]                  ← if configured
allow new entries
[
    displayname = "<text>"                 ← if allow new entries is enabled
]
row = <int>                                ← layout property
column = <int>                             ← layout property (valid range: 0–2)
width = <size>                             ← optional: field width (small, medium, large, or <number>px). Preferred: medium
```

| Property | Type | Condition | Description |
|---|---|---|---|
| `type` | `picklist` | Always | Single-select only — multi-select (`list`) is **not supported** for integration fields |
| `datasource` | Link name string | Always | The datasource link name from `datasources.ds` |
| `displayformat` | Single field reference | If configured | How to display the fetched values — must reference exactly one field |
| `allow new entries` | Block with `displayname` | Wherever applicable | Allows creating new records in the referenced data source directly from the lookup dropdown |

### Example

```
External_Account
(
    type = picklist
    datasource = zohocrm1Accounts
    displayformat = [Account_Name]
    allow new entries
    [
        displayname = "Add New Account"
    ]
    row = 2
    column = 1
    width = medium
)
```

---

## 4. Integration Report

An integration report is a Creator report that displays records fetched from the external service module via a datasource. It is typically linked to a datasource-backed integration form.

**Prerequisite**: `report_creation` must be present in `resource.visibility` for the datasource's resource.

### Limitations

Integration reports do **not** support the following features (do not include them in the DS):

- **Filters / Criteria** — no `filters`, `custom filters`, or criteria expressions
- **Grouping / Sorting** — no `group by` or `sort by` blocks
- **Delete action** — records cannot be deleted from an integration report
- **Duplicate action** — records cannot be duplicated from an integration report
- **Custom actions** — no `custom actions` block

### Generating a Datasource-Backed Report

**Step 1 — Read `library/integrations/datasources/<datasource_name>.ds`** to identify the datasource link name and its fields.

**Step 2 — Select fields to display in the report:**
- **Include** fields marked `report only = true` — these are read-only, system-computed fields ideal for reporting.
- **Include** regular fields (non-`primary`) that are useful as display columns.
- You may include `primary = true` fields as reference columns if needed, but they are typically hidden.

**Step 3 — Link the report to its integration form** using the `form` property. The form must have `form_creation` visibility (i.e., be an integration form backed by the same datasource).

### Report Skeleton

```
report <report_link_name>
{
    displayname = "<Report Display Name>"
    type = <report_type>                   ← e.g., grid
    datasource = <datasource_link_name>
    form = <integration_form_link_name>

    fields
    {
        <field_link_name>
        (
            displayname = "<field display name>"
        )
        -- add additional fields as needed
    }
}
```

### Full Report Example

Given the datasource `zoho_expense_expenses` with an integration form `Expense_Entry`:

```
report Expense_Report
{
    displayname = "Expense Report"
    type = grid
    datasource = zoho_expense_expenses
    form = Expense_Entry

    fields
    {
        amount
        (
            displayname = "Amount"
        )
        category
        (
            displayname = "Category"
        )
        expense_date
        (
            displayname = "Expense Date"
        )
        description
        (
            displayname = "Description"
        )
        status
        (
            displayname = "Status"
        )
    }
}
```

> **Note**: `status` is `report only = true` in the datasource — it is excluded from the form but included here in the report, since it is a system-computed field suited for display.

---

## Related Documents

| Document | Covers |
|---|---|
| [forms.md](./forms.md) | Form-level attributes, actions, restrictions |
| [basic_fields.md](./basic_fields.md) | Text, Numeric, Contact, Boolean, Date/Time, Choice fields; Common properties; Layout properties |
| [advanced_fields.md](./advanced_fields.md) | Lookup, Sub-Form, Formula, Composite, Media, Section, File, Barcode, AR fields |
| [AI_fields.md](./AI_fields.md) | AI / Zia field properties |
| [datasources.md](../connections/datasources.md) | Datasource creation, API-to-DS field mappings, visibility rules |

