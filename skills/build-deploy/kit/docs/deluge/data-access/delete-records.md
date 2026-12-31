# Delete records

The **delete record** Deluge task deletes records from a Zoho Creator form that meet a given mandatory criteria. For batch deletes, place this task in a scheduled workflow that runs at regular intervals (for example, every 30 seconds or 1 minute) — each run deletes the matching batch, and the workflow automatically stops once no matching records remain.

## Syntax

```
delete from <form_link_name> [<criteria>];
```

| Parameter | Data type | Description |
|-----------|-----------|-------------|
| `<form_link_name>` | STRING | Link name of the form from which the records will be deleted. |
| `<criteria>` | - | Criteria based on which the records will be deleted. Mandatory. |

## Supported events

| Event | Triggers |
|-------|----------|
| Created | On Load, On Validate, On Success, On User Input, Subform on Add Row, Subform on Delete Row |
| Created or Edited | On Load, On Validate, On Success, On User Input, Subform on Add Row, Subform on Delete Row |
| Edited | On Load, On Validate, On Success, On User Input, Subform on Add Row, Subform on Delete Row |
| Deleted | On Validate, On Success |

Also available in: **On a Scheduled Date**, **During Approval Process**, **During Payment Process**, **Custom Function**, and **Action item in report**.

## Examples

### Batch delete records matching a field value

Place this script in a scheduled workflow to sweep records in batches.

```
delete from Employees[Status == "Resigned"];
```

### Delete records older than 65 years

```
delete from Employee[DOB <= zoho.currentDate.subYear(65)];
// subYear subtracts the given number of years (65 here) from the current date.
```

### Delete records with a null field

```
delete from Employee[Name == null];
```

### Delete linked subform records on parent delete

Write this script in the **On Delete On Validate** workflow event of the parent form.

```
subforms_ids = parentForm_linkname[ID == input.ID].subForm_fieldname; 
for each sub in subforms_ids 
{ 
    delete from subForm_linkname[ID == sub]; 
}
```

## Note

- Deleting a child form's record added as a subform entry from a parent form will empty that subform entry in the parent form as well, even if the subform field is marked as mandatory.
- Deleting a parent form record only delinks the subform fields connected to the parent form record. To delete all linked subform records when a parent form record is deleted, use the Delete records task in the **On Delete on validation** workflow of the parent form. (See the last example.)
- Deleting a record in a lookup form will empty the corresponding lookup field's value in the related form, even if the lookup field is marked as mandatory.
- To delete all records in the specified form, use the criteria:

  ```
  [ID != 0]
  ```

  Fetching all records should be done only when absolutely needed, as it generates a load that may cause performance issues.
- For **Name** and **Address** fields in the criteria, direct comparison without subfields is allowed only when comparing with values fetched from another field of the same type. Otherwise, use subfields (e.g., `Name.first_name`, `Address.country`).
