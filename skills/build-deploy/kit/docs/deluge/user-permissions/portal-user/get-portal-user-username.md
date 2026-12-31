# Fetch username of logged-in portal user

This Deluge task fetches the username of the currently logged-in customer portal user in Zoho Creator. It is useful for customizing workflows and automations based on the portal user's identity. This task is applicable for all workflow events.

**Return type:** TEXT

## Syntax

```
<variable> = thisapp.portal.loginUserName();
```

| Parameter | Data type | Description |
|-----------|-----------|-------------|
| `<variable>` (optional) | TEXT | Variable to store the username of the logged-in customer portal user. |

## Example

```deluge
userName = thisapp.portal.loginUserName();
```
