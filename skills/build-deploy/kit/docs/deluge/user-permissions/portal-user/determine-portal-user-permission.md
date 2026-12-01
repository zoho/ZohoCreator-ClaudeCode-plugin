# Determine permission of logged-in portal user

This Deluge task checks whether the logged-in customer portal user belongs to a specified permission profile in Zoho Creator. It returns a boolean value indicating the user's permission status, enabling conditional logic based on user roles. This task is applicable for all workflow events.

**Return type:** BOOLEAN

## Syntax

```
<variable> = thisapp.portal.isUserInProfile(<permission_name>);
```

| Parameter | Data type | Description |
|-----------|-----------|-------------|
| `<variable>` (optional) | BOOLEAN | Variable which will hold the returned value. Returns `True` if the logged-in customer portal user belongs to the specified permission; otherwise, returns `False`. |
| `<permission_name>` | TEXT | Name of the permission to check if the logged-in customer portal user has been assigned to that permission. If the specified permission name does not exist, execution will stop during run-time and an error message will be displayed. |

## Example

```deluge
boolVal = thisapp.portal.isUserInProfile("Customer");
```
