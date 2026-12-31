# Delete portal user

This Deluge task deletes a specified user from the customer portal in Zoho Creator. It is useful for managing portal users by removing those who no longer require access. This task is applicable for all workflow events.

**Return type:** Key-value pair — in the format `{"emailId" : "<specified_email>"}`.

## Syntax

```deluge
<variable> = thisapp.portal.deleteUser(<Email_ID>);
```

| Parameter | Data type | Description |
|-----------|-----------|-------------|
| `<variable>` (optional) | Key-value pair | Variable to hold the returned value. |
| `<Email_ID>` | TEXT | Email ID of the customer portal user to be deleted. If the email is invalid or not found, a runtime error occurs. |

## Example

```deluge
deletedUser = thisapp.portal.deleteUser("john@zillum.com");
```
