# Fetch email address of logged-in customer portal user

This Deluge task fetches the email address of the currently logged-in customer portal user in Zoho Creator. It is useful for workflows and scripts that need to identify or use the portal user's email. This task is applicable for all workflow events.

**Return type:** LIST

## Syntax

```
<variable> = thisapp.portal.loginUserEmailid();
```

| Parameter | Data type | Description |
|-----------|-----------|-------------|
| `<variable>` (optional) | LIST | Variable to store the email address of the logged-in customer portal user. |

## Example

```deluge
emailID = thisapp.portal.loginUserEmailid();
```
