# Fetch permission name of logged-in app user

This task fetches the permission name of the currently logged-in app user in a Zoho Creator application, enabling permission-based logic in workflows. This task is supported in all events.

**Return type:** TEXT — the permission name of the logged-in app user.

## Syntax

```
<variable> = thisapp.permissions.loginUserProfile();
```

| Parameter  | Data type | Description                              |
|------------|-----------|----------------------------------------|
| `<variable>` <br> (optional) | TEXT    | Variable to hold the returned value |

## Example

```deluge
permissionName = thisapp.permissions.loginUserProfile();
```
