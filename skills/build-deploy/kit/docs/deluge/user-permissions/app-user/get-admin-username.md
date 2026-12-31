# Fetch username of app admin

This task fetches the username of the app admin in a Zoho Creator application. This task is supported in all events.

**Return type:** LIST — the username of the app's admin.

## Syntax

```
<variable> = thisapp.permissions.adminUserNames();
```

| Parameter  | Data type | Description                          |
|------------|-----------|------------------------------------|
| `<variable>` <br> (optional) | LIST    | Variable to hold the returned value |

## Example
```deluge
userName = thisapp.permissions.AdminUserNames();
```
