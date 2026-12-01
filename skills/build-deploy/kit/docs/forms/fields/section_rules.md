# Section Rules -- Detail

> **Parent**: [fields.md](../fields.md)

Sections organize fields into named groups. A section defines a visual boundary -- all fields that belong to a section MUST share the same `row` value as the section.

## Section DS Syntax

```
<Section_Label>
(
    type = section
    displayname = "<Section Heading>"
    visibility = true                    -- MANDATORY for all sections after the first
    row = <int>                          -- sequential: 1, 2, 3, ...
    column = <int>                       -- 0 = first section only; 1 = subsequent sections
)
```

## Rules

1. **First field of every form** must be a section: `type = section`, `row = 1`, `column = 0`. No `visibility` needed.
2. **Second field** (immediately after the first section) MUST NOT be another section.
3. **Subsequent sections** use `column = 1` and MUST include `visibility = true`.
4. **All fields under a section** share the section's `row` value. A field with `row = 2` belongs to the section with `row = 2`.
5. **Each new section** gets the next `row` number: first section `row = 1`, second `row = 2`, etc.
6. **At least 2 fields** should appear under any given section.

## How to Decide Section Breaks (from the field list)

Sections are derived from the **semantic grouping** of the fields, not picked arbitrarily. Steps:

1. **Cluster fields by purpose**: scan the field list and group fields that describe the same real-world concern. Common clusters:
   - Personal identity → name, DOB, gender, photo
   - Contact → email, phone, address, city
   - Employment → department, designation, manager, salary, join date
   - Product → product, SKU, quantity, unit price
   - Status / metadata → status, priority, owner, tags
   - Feedback / outcome → rating, comments, NPS
2. **One cluster = one section**. The cluster's theme drives both the section break and its `displayname` (see Section Naming).
3. **Single-cluster forms** (e.g. only personal-identity fields, ≤ 8 fields total) need just the mandatory first section. Add a new section only when a clearly distinct semantic cluster appears.
4. **Sub-forms** always live in their own dedicated section with `visibility = false` (see [subform.md](subform.md)) — count this as a separate section.
5. **Order**: place the most identifying section first (typically Personal/Identity), then progressively descriptive sections, with metadata/status last.

Top-level fields only — sub-form child fields and composite sub-fields are NOT counted toward clustering.

Worked examples:

| Field list | Sections |
|---|---|
| Name, DOB, Email, Phone, Address | 1 — single identity+contact cluster, small form |
| Name, DOB, Email, Phone, Department, Designation, Salary, Join_Date, Manager | 2 — "Personal Information" + "Employment Details" |
| Customer_Name, Email, Product, SKU, Qty, Price, Total, Order_Date, Status, Notes | 3 — "Customer", "Order Details", "Status" |

## Hidden Fields and Column Layout

`autonumber` and `formula` fields without an explicit `visibility = true` are **rendered hidden in the UI**. They still occupy a position in the DS but contribute nothing visually to the section.

When laying out a multi-column section (typically 2 columns), treat such hidden fields as **non-existent for column placement**:

1. Identify all fields under the section.
2. Drop `autonumber` / `formula` fields that lack `visibility = true` from the layout calculation.
3. Distribute the remaining (visible) fields across `column = 1` and `column = 2` to balance the section visually.
4. The hidden fields can be emitted at any column (commonly `column = 1`) — their column has no UI impact.

**Example** — a section with 4 fields where `Record_ID` (autonumber) and `Total_Score` (formula) are hidden:

```
Details_Section
(
    type = section
    displayname = "Details"
    visibility = true
    row = 2
    column = 1
)
Record_ID                            ← hidden in UI (no visibility = true)
(
    type = autonumber
    start index = 1
    row = 2
    column = 1
)
First_Name                           ← visible — placed in column 1
(
    type = text
    row = 2
    column = 1
)
Last_Name                            ← visible — placed in column 2
(
    type = text
    row = 2
    column = 2
)
Total_Score                          ← hidden in UI (formula without visibility = true)
(
    type = formula
    value = Score_A + Score_B
    row = 2
    column = 1
)
```

Visible-field count is 2, so they balance across columns 1 and 2 — the two hidden fields don't push `Last_Name` into a third column or onto a new visual row.

## Section Naming

The `displayname` MUST be derived from the fields grouped under it. NEVER use generic names like "Section 1" or "Group A".

| Semantic Theme | Suggested Name |
|---|---|
| Name, DOB, gender, photo | "Personal Information" |
| Department, designation, salary | "Employment Details" |
| Address, city, state, country | "Contact Details" |
| Product, SKU, quantity, price | "Product Details" |
| Rating, comments, NPS | "Feedback" |

Rules: title case, 3--4 words max, specific to domain, avoid redundancy with form name.

## Example

```
Personal_Info
(
    type = section
    displayname = "Personal Information"
    row = 1
    column = 0
)
must have First_Name
(
    type = text
    displayname = "First Name"
    row = 1
    column = 1
    width = medium
)
must have Last_Name
(
    type = text
    displayname = "Last Name"
    row = 1
    column = 2
    width = medium
)
Employment_Details
(
    type = section
    displayname = "Employment Details"
    visibility = true
    row = 2
    column = 1
)
Department
(
    type = picklist
    displayname = "Department"
    values = {"Engineering","Sales","HR"}
    row = 2
    column = 1
)
```
