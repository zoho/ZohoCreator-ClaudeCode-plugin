# Fetch role of app user

This task fetches the role assigned to a specified user in a Zoho Creator application. This task is supported in all events.

**Return type:** TEXT — the role of the specified user.

## Syntax

```
<variable> = thisapp.permissions.roleForUser(<userDetail>);
```

| Parameter   | Data type | Description                                                                                                                                                                                                                                                                                                                                                      |
|-------------|-----------|------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------|
| `<variable>` <br> (optional) | TEXT    | Variable that will hold the returned role value.                                                                                                                                                                                                                                                                                                     |
| `<userDetail>`| TEXT    | The **Email ID** or **Username** of the user whose role you want to fetch. Notes: <br> - If an email address appears instead of a username, it means the user has not registered with Zoho yet; once registered, they will be assigned a username. <br> - If the user is not found, this function will throw a runtime error. |

## Example

```deluge
roleName = thisapp.permissions.roleForUser("john@zillum.com");
```
