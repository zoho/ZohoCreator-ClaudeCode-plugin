# Form Structure -- DS Reference

> Entry point for form-level structure. For field types, see [fields.md](fields.md).

## Critical Rules

1. **Stateful is the default**: Do not emit a `stateful` keyword. A form is stateless only when it contains `store data in zc = false`.
2. **Never combine title styles**: When title or display-name customization is needed, use either a `title { ... }` block or a top-level `displayname`, never both.
3. **Start fields with a labeled section**: The first field must have a link label followed by `( type = section ... )`. A bare `type = section` or `section <Name> { ... }` is invalid.
4. **Give every top-level field a row**: Its `row` must exactly match the row of its parent section. This includes formula and auto-number fields.
5. **Put field modifiers before the label**: Write `must have Email (...)` or `must have unique Email (...)`. Never put `must have`, `unique`, or `musthave = yes` inside the field parentheses.
6. **Use lowercase `displayname`**: Form, field, section, and button properties use `displayname`. Never emit camelCase `displayName` in a form file.
7. **Include actions**: Stateful forms use `on add`/`on edit` wrappers and submit-type save buttons. Stateless forms list buttons directly and use `type = button` for custom Search, Calculate, Lookup, or Update workflows.
8. **Built-in form properties beat workarounds**: when the user's intended outcome matches a built-in form property or `feature property` bit, use it instead of a workflow, a script dialog, or an extra field. Match by outcome, not by the user's wording -- see [Feature Property Bitmask](#feature-property-bitmask).

## Form Skeleton
A form file contains just the `form <form_link_name> { ... }` block for that single form.
```
form <form_link_name>
{
    <title block>
    <form-level properties>
    <fields>                                 -- see fields.md
    <actions>
    <properties>                             -- restrictions (if any)
    <geofencing>                             -- if geo-fenced
    <blueprint components>                   -- if blueprint enabled
}
```

> ⚠️ **Component ordering is MANDATORY**: components must appear in the exact order shown above. Do not reorder.

## Title Block

Choose exactly one of the following representations when customization is needed.

**With configured title:**
```
title
{
    displayname = "<Form Display Name>"      -- if link name != display name
    on add = "<Add Record Title>"
    on edit = "<Edit Record Title>"
}
```

**Without configured title:**
```
displayname = "<Form Display Name>"          -- if link name != display name
```

Do not emit the top-level `displayname` when using a `title` block. If the link name already represents the display name and no add/edit titles are configured, omit both.

## Form-Level Properties

### Shared (Stateful and Stateless)

| Property | Syntax | When |
|---|---|---|
| `displayname` | `displayname = "<Display Name>"` | When link name ≠ display name |
| `captcha` | `captcha = true` | Public/portal forms |
| `feature property` | `feature property = <int>` | Feature bitmask -- turns on built-in form features such as capture location / capture IP. See [Feature Property Bitmask](#feature-property-bitmask). |

### Stateful Only

| Property | Syntax | When |
|---|---|---|
| `datasource` | `datasource = <link_name>` | Third-party data source |
| `success message` | `success message = "Thank you!"` | After submission |
| `encrypt_ip` | `encrypt_ip = true` | Encrypt submitter IP |
| `record owner` | `record owner = <fieldName>` | Set record ownership; `<fieldName>` must be a `Users` field in the form or the literal `Added_User`. See "Record owner" below |

> ⚠️ The above stateful-only attributes must **not** be emitted in stateless forms.

### Stateless Only

| Property | Syntax | When |
|---|---|---|
| `store data in zc` | `store data in zc = false` | Makes the form stateless (DB-less). **MUST ReadDoc** [stateless_forms](stateless_forms.md) |

## Record Owner

Use when the user wants a person chosen on the form (a manager, approver, assignee) to own the record. If the form has no suitable user field, add one, then point `record owner` at it:

```
form Purchase_Requests
{
    record owner = Approving_Manager

    must have Approving_Manager
    (
        type = users
        displayname = "Approving Manager"
        row = 1
        column = 1
        width = medium
    )
}
```

- The field is `type = users` with only the usual `displayname` / `row` / `column` / `width`.
- `record owner = <fieldName>` takes the field's **link name**. It is a form-level property (placed with the other form-level properties above), not a workflow and not a field attribute.
- If the user wants the submitter to own the record, no property is needed -- the default is `Added_User`.
- Stateful forms only.

## Feature Property Bitmask

`feature property = <int>` is a sum of bit flags. Each built-in form feature is one bit; a feature is on when `(value & bit) != 0`. Enable several features by adding their bits.

| Bit | Value | Feature | Use when the user wants... |
|---|---|---|---|
| `1 << 3` | 8 | Capture location | to know where the submitter was when a record was added/edited |
| `1 << 5` | 32 | Capture IP address | to know which IP/network a record came from |
| `1 << 6` | 64 | Save draft | users to save partially filled entries and resume later |
| `1 << 7` | 128 | Focus navigation | keyboard/focus-driven movement between fields |
| `1 << 8` | 256 | Confirm form submission | a confirmation popup / protection against accidental submit; Enter no longer submits straight away (add-record only) |
| `1 << 9` | 512 | Auto-adjust fields in each section | fields in each section aligned independently so uneven field lengths don't misalign the layout |

Example: `feature property = 872` in an exported form is `8 + 32 + 64 + 256 + 512` (capture location, capture IP, save draft, prevent submit on Enter, custom alignment).

> When an enabled feature collects personal data (location, IP), tell the user so they can comply with privacy requirements.

## Actions (Stateful Forms)

Actions contain ONLY button definitions -- NO Deluge scripts. Scripts go in separate workflow files.

Every stateful form needs an `actions` block. The canonical generated form includes both `on add` and `on edit`; each save operation uses `type = submit`.

```
actions
{
    on add
    {
        Submit
        (
            type = submit
            displayname = "Submit"
            tooltip = "Submit this record"
        )
        Reset
        (
            type = reset
            displayname = "Reset"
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
```

**MUST ReadDoc**: [forms/actions](forms/actions.md) — button types, per-block constraints, stateless action structure.

## Complete Stateful Example

```
form Event_Registration
{
    title
    {
        displayname = "Event Registration"
        on add = "Register Attendee"
        on edit = "Edit Registration"
    }
    success message = "Registration submitted."

    Registration_Details
    (
        type = section
        displayname = "Registration Details"
        row = 1
        column = 0
    )
    must have Attendee_Name
    (
        type = text
        displayname = "Attendee Name"
        row = 1
        column = 1
        width = medium
    )
    must have unique Email
    (
        type = email
        row = 1
        column = 2
        width = medium
    )
    unique Registration_Code
    (
        type = text
        displayname = "Registration Code"
        row = 1
        column = 1
        width = medium
    )

    actions
    {
        on add
        {
            Submit
            (
                type = submit
                displayname = "Submit"
            )
            Reset
            (
                type = reset
                displayname = "Reset"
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

## Blueprint Components

When the form has a blueprint stage field:

```
blueprint components
{
    stages = {"Draft", "Submitted", "Approved"}
}
```

Stage names here MUST exactly match those in the corresponding blueprint definition (`start stage`, stage entries, `from stage`/`to stage` in transitions). See [workflows/blueprint](../workflows/blueprint.md).

## Restrictions

Declarative form submission limits. Use instead of validation workflows.

```
properties
{
    total entries       
    { 
        allowed count = 500  
        exceed message = "Limit reached" 
    }
    entries per user    
    { 
        allowed count = 1 
        exceed message = "Already submitted" 
    }
    entries per ip
    { 
        allowed count = 5
        exceed message = "IP limit reached" 
    }
    start time          
    { 
        time = '<date>'      
        start message = "Not yet open" 
    }
    end time            
    { 
        time = '<date>'      
        expiration message = "Form closed" 
    }
}
```

Each sub-block appears only if configured. Messages are optional.

**MUST ReadDoc before using restrictions**: [forms/restrictions](forms/restrictions.md)

## Geofencing

Restricts form access by geographic radius. **MUST ReadDoc**: [forms/geofencing](forms/geofencing.md)
