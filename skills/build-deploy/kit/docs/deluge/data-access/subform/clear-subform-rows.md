# Clear rows in Subform

This task deletes all rows from a subform in Zoho Creator. Selective row deletion is not supported — every row in the specified subform is removed. Rows can be cleared at the UI level only (form display) or at the database level (underlying form data), depending on the syntax used.

If the subform is based on a blank form, deleted rows cannot be recovered. If it is based on an existing form, only the parent form's row references are removed; the child form records remain intact.

## Syntax

**Form workflow syntax** — clears rows only at the UI level. Applicable only for form events.

```
input.<subForm_linkName>.clear();
```

**Collection-based syntax** — deletes rows from the underlying form data (database). Can be used in any workflows and functions.

```
<collectionVariable>.<subForm_linkName>.clear();
```

| Parameter | Data type | Description |
|-----------|-----------|-------------|
| `<subForm_linkName>` | FIELD | Link name of the subform to delete all rows. |
| `<collectionVariable>` | Form collection | A collection variable which holds records fetched using the fetch records task. |

## Supported Events

| Event | Supported Triggers |
|-------|--------------------|
| Created | On Load, On User Input, Subform on Add Row, Subform on Delete Row |
| Created or Edited | On Load, On User Input, Subform on Add Row, Subform on Delete Row |
| Edited | On Load, On User Input, On Update, Subform on Add Row, Subform on Delete Row |

## Example 1: Clear all subform rows on user input (form workflow syntax)

```deluge
input.Items.clear();
```

## Example 2: Clear subform rows in fetched records (collection-based syntax)

```deluge
fetchedRecords = Employees[Date == today];
for each rec in fetchedRecords
{
    rec.Job_Experience.clear();
}
```
