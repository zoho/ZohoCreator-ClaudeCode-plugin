# Assign permission to app user

This task assigns a specified permission profile to one or more users in a Zoho Creator application. If a user does not already exist, they are added automatically and granted the specified permission. This task is supported in all events.

**Return type:** KEY-VALUE — `{"profileName":"<specified_permission>","emailId":"<specified_email>"}`.

## Syntax

```deluge
<variable> = thisapp.permissions.assignUserInProfile(<email_ID>, <permission_name>, <notification>);
```

| Parameter       | Data type | Description                                                                                                                                            |
|-----------------|-----------|--------------------------------------------------------------------------------------------------------------------------------------------------------|
| `<variable>` <br> (optional) | KEY-VALUE | Variable to hold the returned map value.                                                                                                   |
| `<email_ID>`    | TEXT      | Email ID of the user(s) to assign the permission to. You can specify multiple email addresses as a list. If the user does not exist, they will be added. |
| `<permission_name>` | TEXT  | Name of the permission profile to assign. If the permission does not exist, the script will stop with an error. |
| `<notification>` <br> (optional) | BOOLEAN  | If `true`, sends an email invitation to join the organization when the specified email does not belong to an existing user. Defaults to `false`. In Zoho Creator Custom Solutions, an invitation is always sent regardless of this parameter. |

## Example

### Assign permission to a single user

```deluge
thisapp.permissions.assignUserInProfile("john@zylker.com", "Read");
```

### Assign permission to multiple users

```deluge
thisapp.permissions.assignUserInProfile({"alice@zylker.com", "bob@zylker.com"}, "Read");
```

### Add a new user with email invitation

```deluge
thisapp.permissions.assignUserInProfile("portia@zylker.com", "Write", true);
```
