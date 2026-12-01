# Stateless Forms

A **stateless form** (DB-less form) does not persist data. Used for search, calculators, trigger-only inputs, and inline record editing from reports.

> ⚠️ Stateless forms still support workflows. See [formWorkflows.md](../workflows/formWorkflows.md).

## Form Attributes

`store data in zc = false` is MANDATORY. Only the following attributes are supported:

| Attribute | DS Output | Required? |
|---|---|---|
| `store data in zc = false` | `store data in zc = false` | ✅ Mandatory |
| `displayname` | `displayname = "<escaped_display_name>"` | Conditional — only when link name ≠ display name |
| `captcha` | `captcha = true` | Optional |
| `feature property` | `feature property = <int>` | Optional |

> ⚠️ **MANDATORY**: All other form-level attributes (`record owner`, `blueprint components`, `properties`, `geofencing`, `datasource`, `success message`, `encrypt_ip`) are **not supported** and must not be emitted.

**Title block**: Same as stateful forms — see [forms.md](forms.md).

---

## Fields

All field types and rules from [fields.md](fields.md) apply identically. Stateless-specific behavioral differences:

| Property | Stateful | Stateless |
|---|---|---|
| `must have` | DB-enforced | Emitted — no DB validation |
| `unique` | DB-enforced | Emitted — no DB uniqueness |
| `personal data` | GDPR tracked | Emitted — no records to protect |
| `isencrypted` | Encrypted at rest | Emitted — no data persisted |

---

## Actions

Buttons are listed **directly** under `actions { }` — no `on add`/`on edit` wrappers.

```
actions
{
    <Button_Label>
    (
        type = submit|reset|button
        displayname = "<text>"
        tooltip = "<description>"          -- if non-empty
    )
}
```

| Type | Allowed | Note |
|---|:-:|---|
| `submit` | ✅ | Submit |
| `reset` | ✅ | Reset to defaults |
| `button` | ✅ | Custom — multiple allowed; each triggers its own workflow |

Workflows reference buttons by label name: `button = "<Button_Label>"`.

---

## DS Skeleton

```
form <form_link_name>
{
    <title block>
    store data in zc = false                  ← MANDATORY
    <optional: captcha, feature property>

    <first section: row=1, column=0>
    <fields: all use row=1>
    <next section: visibility=true, row=2>
    <fields: all use row=2>

    actions
    {
        <button definitions>                  ← NO on add/on edit wrappers
    }
}
```

---

## Stateful vs Stateless — Key Differences

| Feature | Stateful | Stateless |
|---|---|---|
| **Data storage** | Records saved to DB | No records saved |
| **Defining attribute** | _(default)_ | `store data in zc = false` |
| **Actions structure** | `on add { }` / `on edit { }` wrappers | Buttons directly under `actions { }` |
| **Button types** | `submit`, `reset` | `submit`, `reset`, `button` (multiple); no `cancel` |

---

## Inline Record Edit Pattern

Use a stateless form to perform quick edits from a report without opening the full form.

**Steps:**
1. Create a stateless form with only the fields to update + a hidden `Record_ID` field (`type = number`, `visibility = false`).
2. Add a row-level `custom action` on the report that opens the form via `openUrl`, passing the record ID.
3. The stateless button workflow reads `input.Record_ID`, fetches and updates the original record.

**Cross-form update**: The button workflow can update multiple forms in a single Deluge script.

### Compressed Example

```
form Update_Employee_Details
{
    store data in zc = false

    Section
    (
        type = section
        row = 1
        column = 0
    )
    Record_ID
    (
        type = number
        visibility = false
        row = 1
        column = 1
    )
    Department
    (
        type = picklist
        values = {"Engineering","Sales","HR","Finance"}
        row = 1
        column = 2
    )

    actions
    {
        Update
        (
            type = button
            displayname = "Update Employee"
        )
    }
}
```

Report custom action opens the form:
```
openUrl("#Form:Update_Employee_Details?Record_ID=" + input.ID, "same window");
```

Button workflow updates the original record:
```
rec = Employee_Registration[ID == input.Record_ID];
rec.Department = input.Department;
```

### When to Use

| Scenario | Recommendation |
|---|---|
| Update 1–2 fields from a report | ✅ Stateless form |
| Update fields across multiple forms | ✅ Stateless form |
| Complex multi-step editing (many fields) | ❌ Use stateful form |
| Creating new records | ❌ Use stateful form |

### Required Artifacts

| # | Artifact | Purpose |
|---|---|---|
| 1 | Stateless form | Input fields + hidden `Record_ID` + action button |
| 2 | Report custom action | Row-level button — triggers open-form workflow |
| 3 | Open-form workflow | `openUrl()` to stateless form with record ID |
| 4 | Stateless button workflow | Deluge: read inputs, update target record(s) |
