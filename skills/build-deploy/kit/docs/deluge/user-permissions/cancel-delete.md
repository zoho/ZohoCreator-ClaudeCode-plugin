# Cancel Delete

The `cancel delete` task prevents records from being deleted from the database in Zoho Creator. It is typically used within conditional statements to restrict deletion unless specific conditions are met. A custom error message can be shown to the user by invoking the `alert` task before `cancel delete`. This task is supported only in the **On Validate** event of the **When a record is Deleted** workflow.

**Note:**

- It is advisable to always pair the "cancel delete" task with the **alert** task so that users receive a clear, custom error message explaining why the deletion was blocked.
- When the "cancel delete" task is triggered, all other Deluge tasks except the "send mail" task and API calls written in the same "On Validate" section will be rolled back and will not execute.

## Syntax

```
cancel delete;
```

## Example

```deluge
if (Name.first_name == "Null")  
{  
    alert "First name must be specified before deleting the record.";
    cancel delete;  
}
```
