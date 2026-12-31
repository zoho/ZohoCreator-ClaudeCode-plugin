# Forms & Fields -- Tips & Tricks

Curated platform pitfalls and idioms from real customer cases. Read in the same parallel batch as `forms/index.md`.

## Prefer Form-Builder Features Over Code

### Mandatory fields
**When:** A field must not be empty on submit.
**Do:** Mark it Mandatory in the form builder. Do not write `on validate` scripts.
**Why:** System prevents submission automatically; less code = better performance.

### Default values
**When:** A field needs a static or system-generated value (current date, logged-in user, fixed string).
**Do:** Use the Default Value property on the field.
**Why:** Avoids unnecessary workflow execution.

### Built-in validation rules
**When:** Standard checks (mandatory, date/time bounds, range constraints).
**Do:** Use built-in validation options. Reserve Deluge `on validate` for multi-field or cross-form business rules.

### No-duplicate values
**When:** A field's value must be unique across records (e.g. Email, Code).
**Do:** Use the "No Duplicate Values" property. Do not write loops that fetch and compare.
**Why:** Built-in check runs at DB level -- faster and atomic.

### Subform row limit
**When:** A subform must not exceed N rows.
**Do:** Set the max-rows property in subform settings. Don't write validation loops.

### Placeholder / help text
**When:** Users need hints on what to type.
**Do:** Use the placeholder or help-text property. Don't add separate Notes fields per input.

## Subforms & Lookups

### Use subforms for repeating data
**When:** Capturing multiple related entries belonging to one parent record (e.g. order items, line items).
**Do:** Add a subform, not a separate form with a lookup back. Maintains parent-child integrity and improves UI.

### Lookup fields over free text
**When:** A value must come from a known list of records.
**Do:** Use a lookup, not a text field with manual entry. Prevents typos and orphan references.

### Display field count on lookups
**When:** Lookup has multiple display fields.
**Do:** Keep `displayFields` to 4 or fewer. More than 4 causes errors when duplicating the form, duplicating the app, or creating a sandbox.

## Field-Type Specifics

### Notes field for static guidance
**When:** Displaying instructions or read-only text.
**Do:** Use a Notes field, not a hidden/disabled text field. Avoids unnecessary data storage.

### Scrollable Notes field
**When:** Notes content is long but needs a fixed visible area.
**Do:** Edit the Notes content as HTML and apply this CSS:

```html
<div class="myBox">
Your content goes here.
<style>
.myBox {
    border: none;
    padding: 5px;
    font: 24px/36px sans-serif;
    width: 200px;
    height: 200px;
    overflow: scroll;
}
::-webkit-scrollbar { width: 12px; height: 12px; }
::-webkit-scrollbar-track { border: 1px solid yellowgreen; border-radius: 10px; }
::-webkit-scrollbar-thumb { background: yellowgreen; border-radius: 10px; }
::-webkit-scrollbar-thumb:hover { background: #88ba1c; }
</style>
</div>
```

### Formula fields over workflows
**When:** A derived value (sum, concatenation, conditional) is needed in real time.
**Do:** Use a Formula field, not an `on user input` script.

### Dropdowns / radios over free text
**When:** Field has a known set of allowed values.
**Do:** Use dropdown or radio. Prevents inconsistent capitalization and typos.

## Show / Hide / Enable / Disable

```deluge
disable Member;   // make read-only
enable Member;    // make editable
hide Member;      // hide from UI
show Member;      // show in UI
```

Use field link names directly -- no quotes.

## Dynamic Dropdown Population

### Replace dropdown values (clear and set)
**When:** Dropdown options must come from another form, replacing any defaults.

```deluge
input.Country:ui.add(list());   // clear
if (Data_Form[ID != 0].count() > 0) {
    Country_data = Data_Form[ID != 0].Country.getAll();
    input.Country:ui.add(Country_data);
}
```

### Append to dropdown values
**When:** Dropdown should keep existing options and add more.

```deluge
if (Data_Form[ID != 0].count() > 0) {
    Country_data = Data_Form[ID != 0].Country.getAll();
    input.Country:ui.append(Country_data);
}
```

### Cascading dropdowns
**When:** Selecting one field changes another's options (Country -> State).

```deluge
if (input.Country == "India") {
    input.State:ui.add("Karnataka");
    input.State:ui.add("Tamil Nadu");
}
```

## Validation Patterns

### Conditional required field
**When:** Field is mandatory only if another field has a specific value.

```deluge
if (input.Type == "Yes" && input.Field in ["", " ", "null"]) {
    alert "Field is required when Type is Yes";
    cancel submit;
}
```

### Number / integer field guard
**When:** A numeric field must not be null or negative.

```deluge
input.Number = if (ifnull(input.Number, 0) <= 0, 0, input.Number);
```

`ifnull` is required -- direct `<` comparison on null crashes.

### File-type restriction (e.g. PDF only)

```deluge
if (input.File_Field != null) {
    if (!input.File_Field.getSuffix().toLowerCase().contains("pdf")) {
        alert "Only PDF files allowed!";
        cancel submit;
    }
}
```

### Latitude / longitude from Address
```deluge
input.Latitude = input.Address.latitude;
input.Longtitude = input.Address.longitude;
```

## Form-Level Performance

### Split large forms
**When:** A form has many fields and feels slow.
**Do:** Split into multiple forms, tabs, or use subforms for grouped data.

### Stateless forms for transient input
**When:** Form values are used once (filters, parameters, API triggers) and need not persist.
**Do:** Mark the form Stateless. Prevents needless DB writes and improves performance.

### Edit-mode delay from many subform rows
**When:** Records with high subform-row counts load slowly in edit mode.
**Do:** No direct fix exists -- but if you only need to *add* a row, use a separate dummy form opened by a button instead of editing the full record.

## Field Permissions & Field Rules

### Use field permissions for security
**When:** Different profiles should see / edit different fields.
**Do:** Configure field permissions per profile in `share_settings`. Don't write `on load` scripts to hide fields per user.

### System fields not allowed in field-rule criteria
**When:** You want a field rule (show/hide) based on `Added_User` or `Modified_User`.
**Do:** Unsupported -- field rules run in the browser where system fields are unavailable. Use `on load` or `on user input` workflows, or a regular User field, instead.

## Reserved Words in Linknames

Avoid these as field, section, or component link names -- they cause exceptions during app duplication or DS import:

```
return, this, string, type, true, false, input, if, else
```

Also avoid manually-named composite-field sub-fields (sub-fields of `type = name` or `type = address`). If already created, rename via the auto-generated sub-field linknames.
