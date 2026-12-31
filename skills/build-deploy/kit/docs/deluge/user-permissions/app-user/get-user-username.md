# Fetch username of logged-in app user

This task fetches the username of the currently logged-in user in a Zoho Creator application. This task is supported in all events.

**Return type:** TEXT — the username of the logged-in user.

## Syntax

```
<variable> = thisapp.permissions.loginUserName();
```

| Parameter  | Data type | Description                          |
|------------|-----------|------------------------------------|
| `<variable>` <br> (optional) | TEXT    | Variable to hold the returned username |

## Example


```deluge
userName = thisapp.permissions.loginUserName();
```
