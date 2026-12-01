# Fetch email address of logged-in app user

This task fetches the email address of the currently logged-in user in a Zoho Creator application. This task is supported in all events.

**Return type:** LIST — the email address of the logged-in app user.

## Syntax

```
<variable> = thisapp.permissions.loginUserEmailid();
```

| Parameter  | Data type | Description                              |
|------------|-----------|--------------------------------------|
| `<variable>` <br> (optional) | LIST    | Variable to hold the returned email address list |

## Example

```deluge
emailID = thisapp.permissions.loginUserEmailid();
```
