# Insert rows in Subform

This task allows you to add rows dynamically to a subform within a parent form in Zoho Creator. It is useful for populating subform fields programmatically during form events or workflows. This task is applicable only to Zoho Creator and is not supported for subforms with custom sorting enabled.

## Syntax

```deluge
// Declare a row for the subform
<row1> = <mainForm_linkName>.<subForm_linkName>();

// Assign values to subform fields in the row
<row1>.<field_linkName> = <value>;
<row1>.<field_linkName> = <value>;

// Declare additional rows as needed
<row2> = <mainForm_linkName>.<subForm_linkName>();
<row2>.<field_linkName> = <value>;
<row2>.<field_linkName> = <value>;

// Create a collection to hold the rows
<variable> = Collection();
<variable>.insert(<row1>, <row2>);

// Insert the rows into the subform
input.<subForm_linkName>.insert(<variable>);
```

| Parameter | Data type | Description |
|-----------|-----------|-------------|
| `<rowN>` | Form collection | Variable representing an individual subform row. |
| `<mainForm_linkName>` | FORM | Link name of the parent form containing the subform. |
| `<subForm_linkName>` | FIELD | Link name of the subform where rows will be added. |
| `<field_linkName>` | FIELD | Link name of a field within the subform. |
| `<value>` | Any data type | Value to assign to the subform field. |
| `<variable>` | Form collection | Variable holding a collection of rows. |

### Notes

- Can also be used during record creation via `insert into`:

  ```deluge
  row1 = <mainForm_linkName>.<subForm_linkName>();
  row1.<field_linkName> = <value>;
  rows = collection();
  rows.insert(row1);
  record = insert into <mainForm_linkName>
  [
      <subForm_linkName> = rows
  ];
  ```

- On insertion errors:
  - **On Load** / **On User Input**: rows inserted before the error remain; subsequent rows are skipped.
  - **On Validate** / **On Success**: no rows are inserted.

## Supported Events

| Event | Supported Triggers |
|-------|--------------------|
| Created | On Load, On Validate, On Success, On User Input, Subform on Add Row, Subform on Delete Row |
| Created or Edited | On Load, On Validate, On Success, On User Input, Subform on Add Row, Subform on Delete Row |
| Edited | On Load, On Validate, On Success, On User Input, On Update, Subform on Add Row, Subform on Delete Row |

**Other workflow events:** On a Scheduled Date, During Approval Process, During Payment Process, In a Custom Function, In an Action Item in Report

## Example 1: Autopopulate Subform Fields on Form Load (input syntax)

```deluge
row1 = Products.Items();
row1.Item_Name = "Laptop";
row1.Quantity = 1;
input.Items.insert(row1);
```

## Example 2: Insert Records Fetched from One Subform to Another (insert into syntax)

```deluge
fetch_records = form1[ID != 0];

for each entry in fetch_records
{
    fetch_subform1 = entry.subform1;
    rows_collection = collection();

    for each data in fetch_subform1
    {
        row1 = form2.subform2();
        row1.Product_Name = data.Product;
        row1.Qty = data.Quantity;
        rows_collection.insert(row1);
    }

    response = insert into form2
    [
        subform2 = rows_collection
    ];
}
```
