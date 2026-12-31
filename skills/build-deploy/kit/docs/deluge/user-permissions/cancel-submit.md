# Cancel Submit

The `cancel submit` task prevents data from being added to the database when a form is submitted in Zoho Creator. It is typically used within conditional statements to enforce conditions before submission. By default, the error message "Invalid entries found" is shown to the user, which can be customized by invoking the `alert` task before `cancel submit`. This task is supported only in the **On Validate** event of the **When a record is Created**, **Created or Edited**, **Edited** workflows.

**Important notes:**

- It is advisable to always pair the **cancel submit** task with the **alert** task so that users receive a clear, custom error message explaining why the submission was blocked.
- When **cancel submit** is executed, all other Deluge tasks in the "On Validate" event except the **send mail** task and API calls are rolled back and will not be executed.
- The **cancel submit** task also applies when data is submitted via the Email Data feature or the Import data feature.

## Syntax

```deluge
cancel submit;
```

## Example

```deluge
if (Name.first_name == "Null")  
{  
    alert "First Name is required to submit the form.";
    cancel submit;  
}
```
