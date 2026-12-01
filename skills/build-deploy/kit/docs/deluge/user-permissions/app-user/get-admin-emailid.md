# Fetch email address of app admin

This task fetches the email address of the app admin (owner) in a Zoho Creator application. This task is supported in all events.

**Return type:** LIST — the email address of the app admin.

## Syntax

```
<variable> = thisapp.permissions.adminEmailIds();
```

| Parameter  | Data type | Description                              |
|------------|-----------|----------------------------------------|
| `<variable>` <br> (optional) | LIST    | Variable to hold the returned value |

## Example

```deluge
emailID = thisapp.permissions.AdminEmailIds();
```
