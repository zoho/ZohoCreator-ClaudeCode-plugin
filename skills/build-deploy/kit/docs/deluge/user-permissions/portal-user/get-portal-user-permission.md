# Fetch permission name of logged-in portal user

This Deluge task fetches the permission name of the currently logged-in customer portal user in Zoho Creator. It is useful for customizing workflows and access controls based on user permissions. This task is applicable for all workflow events.

**Return type:** TEXT

## Syntax

```
<variable> = thisapp.portal.loginUserProfile();
```

| Parameter | Data type | Description |
|-----------|-----------|-------------|
| `<variable>` (optional) | TEXT | Variable to hold the permission name of the logged-in customer portal user. |

## Example

```deluge
emailList = thisapp.portal.loginUserProfile();
```
