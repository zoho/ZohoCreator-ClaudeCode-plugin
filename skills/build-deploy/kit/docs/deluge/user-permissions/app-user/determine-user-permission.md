# Determine permission of logged-in app user

This task checks whether the logged-in app user belongs to a specified permission profile in a Zoho Creator application. This task is supported in all events.

**Return type:** BOOLEAN — `True` if the logged-in user belongs to the specified permission, else `False`.

## Syntax

```
<variable> = thisapp.permissions.isUserInProfile(<permission_name>);
```

| Parameter       | Data type | Description                                                                                      |
|-----------------|-----------|------------------------------------------------------------------------------------------------|
| `<variable>` <br> (optional) | BOOLEAN   | Variable to store the returned boolean value.                                       |
| `<permission_name>` | TEXT  | Name of the permission profile to check. If the permission name does not exist, execution will stop with an error. |

## Example

```deluge
boolVal = thisapp.permissions.isUserInProfile("Read");
```
