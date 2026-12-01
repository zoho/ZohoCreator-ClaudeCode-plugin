# Assign permission to portal user

This Deluge task allows you to assign a specified permission to one or more customer portal users in Zoho Creator. It can add new users with the given permission if they do not already exist. This task is applicable for all workflow events.

**Return type:** MAP — in the format `{"profileName":"<specified_permission>","screenName":"<specified_email>"}`.

## Syntax

```
<variable> = thisapp.portal.assignUserInProfile(<email_ID>, <permission_name>);
```

| Parameter | Data type | Description |
|-----------|-----------|-------------|
| `<variable>` (optional) | MAP | Variable to hold the returned value. |
| `<email_ID>` | List / String | Email ID of the customer portal user to whom the permission must be assigned. You can specify multiple email addresses as a list. If the user does not exist, a new user will be added with the specified permission. |
| `<permission_name>` | String | Name of the permission to assign to the specified customer portal user. If the permission does not exist, script execution will stop with an error. |

## Example

```
thisapp.portal.assignUserInProfile("john@zillum.com", "Read");
```
