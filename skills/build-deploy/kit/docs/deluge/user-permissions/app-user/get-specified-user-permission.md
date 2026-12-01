# Fetch permission name of app user

This task fetches the permission name assigned to a specified user in a Zoho Creator application. This task is supported in all events.

**Return type:** TEXT — the permission name of the specified user.

## Syntax

```
<variable> = thisapp.permissions.profileForUser(<userDetail>);
```

| Parameter     | Data type | Description                                                                                                                                                                                                                                                                                                                                                   |
|---------------|-----------|---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------|
| `<variable>` <br> (optional) | TEXT      | Variable that will hold the returned permission name.                                                                                                                                                                                                                                                                                             |
| `<userDetail>`| TEXT      | The **Email ID** or **Username** of the user whose permission name you want to fetch. Notes: <br> - If an email address appears instead of a username, it means the user has not registered with Zoho yet. Once registered, they will be assigned a username. <br> - If the user is not found, this function returns an empty text. |

## Example

```deluge
permissionName = thisapp.permissions.profileForUser("john@zillum.com");
```
