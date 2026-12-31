# Delete app user

This task deletes a specified user from a Zoho Creator application based on their email ID. This task is supported in all events.

**Return type:** KEY-VALUE — `{"emailId":"<specified_email>"}`.

## Syntax

```deluge
<variable> = thisapp.permissions.deleteUser(<Email_ID>);
```

| Parameter       | Data type | Description                                                                                                         |
|-----------------|-----------|---------------------------------------------------------------------------------------------------------------------|
| `<variable>` <br> (optional) | KEY-VALUE | Variable to hold the returned value.                                                                     |
| `<Email_ID>`    | TEXT      | Email ID of the user to be deleted from the application. Notes: <br> - If the email is invalid, a runtime error occurs. <br> - If the email is not found, the function runs without error. |

## Example

### Delete a user by email ID

```deluge
deletedUser = thisapp.permissions.deleteUser("john@zillum.com");
```
