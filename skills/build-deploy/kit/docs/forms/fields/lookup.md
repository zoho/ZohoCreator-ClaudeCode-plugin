# Lookup Fields -- Detail

> **Parent**: [fields.md](../fields.md)

Lookup fields reference records in another form. They use `type = picklist` (single-select) or `type = checkboxes`/`list` (multi-select) with `values = FormName.FieldName`.

## Syntax

```
<Field_Label>
(
    type = picklist|radiobuttons|list|checkboxes
    displayname = "<name>"
    values = [<app>.]<FormLinkName>[<criteria>].<FieldLabel>
    bidirectional = <otherSideFieldLabel>       -- if bidirectional
    displayformat = [<field>]
    allow new entries
    [
        displayname = "<button label>"
        alignment = bottom                      -- optional
        set values
        (
            <ref_field> = input.<base_field>
        )
    ]
    searchable = true                           -- if searchable
    advanced field search = true                -- if advanced search
    sortorder = ascending                       -- if sorted
    height = <int>px                            -- for list type
)
```

## Critical Rules

### values — field preference

- **Default to `ID`**: `values = <FormLinkName>.ID` is the preferred form for the lookup target field. Always use `ID` unless the user explicitly requests a different field.
- Use a non-ID field (e.g. `values = Employees.Employee_Name`) **only** when the user explicitly asks for it.
- Even when a non-ID field is requested, `displayformat` still controls what is shown to the user — see below.
- **Self-lookup**: A form can reference **itself** in `values` — useful for hierarchical / parent-child relationships within the same form (e.g. `values = Employees.ID` inside the `Employees` form to model a "Manager" pointing to another Employee record).

### bidirectional

`bidirectional = <otherSideFieldLabel>` creates a **two-way link** between the lookup field and its target form.

- When a record on either side is updated, the change is **automatically reflected on the other side** without a workflow or script.
- The `<otherSideFieldLabel>` is the link name of the reciprocal lookup field defined on the target form.
- Use this whenever the parent form should reflect changes made on the referencing (child) form (e.g. a `Project` form lists its `Tasks`, and each `Task` points back to its `Project` — defining `bidirectional` keeps both sides in sync).
- Omit `bidirectional` for one-way / read-only lookup references.

### displayformat

- MUST be a single human-readable field. NEVER `[ID]`.
- NEVER concatenate multiple fields.
- For composite fields, use dot notation for the subcomponent:
  - Name: `[Name.first_name]`, `[Name.last_name]`
  - Address: `[Address.district_city]`, `[Address.state_province]`, `[Address.postal_Code]`, `[Address.country]`

### allow new entries

Include for lookup fields where users commonly add new records during data entry. Omit only for static/master data (Countries, Currencies).

```
allow new entries
[
    displayname = "Add New Employee"
    set values
    (
        Department = input.Department           -- pre-fill from current form
    )
]
```

## Examples

**Single-select lookup (default — uses `ID`):**
```
Manager
(
    type = picklist
    displayname = "Manager"
    values = Employees.ID
    displayformat = [Employee_Name.first_name]
    allow new entries
    [
        displayname = "Add New Employee"
        set values
        (
            Department = input.Department
        )
    ]
    searchable = true
)
```

**Multi-select lookup:**
```
Skills
(
    type = checkboxes
    displayname = "Skills"
    values = Skill_Master.ID
    displayformat = [Skill_Name]
    allow new entries
    [
        displayname = "Add New Skill"
    ]
)
```

**Simple lookup (static master data):**
```
Country
(
    type = picklist
    displayname = "Country"
    values = Countries.ID
    displayformat = [Country_Name]
    searchable = true
)
```

**Lookup with criteria filter** (only show records matching the criteria):
```
Active_Project
(
    type = picklist
    displayname = "Active Project"
    values = Projects[Status == "Active" && End_Date >= zoho.currentdate].ID
    displayformat = [Project_Name]
    searchable = true
)
```

### Integration Lookup

```
type = picklist|list
datasource = <dataSourceFieldLinkName>
displayformat = [<field>]
```

### CRM Popup Select

```
type = picklist
module = users
service = zohocrm
values = zohocrm.Users.<fieldName>
```
