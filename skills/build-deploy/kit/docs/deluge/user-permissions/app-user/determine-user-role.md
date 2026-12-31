# Determine role of logged-in user

This task checks whether the logged-in user belongs to a specified role in a Zoho Creator application, enabling role-based logic in workflows. This task is supported in all events.

**Return type:** BOOLEAN — `True` if the logged-in user belongs to the specified role, else `False`.

## Syntax

```
<variable> = thisapp.permissions.isUserInRole(<Role_Name>);
```

| Parameter       | Data type | Description                                                                                                         |
|-----------------|-----------|---------------------------------------------------------------------------------------------------------------------|
| `<variable>` <br> (optional) | BOOLEAN   | Variable that will hold the returned boolean value.                                                      |
| `<Role_Name>`   | TEXT      | Name of the role to check if the logged-in user has been assigned to that role. If the specified role name does not exist, execution will stop during run-time and an error message will be displayed. |

## Example

```deluge
boolVal = thisapp.permissions.isUserInRole("Manager");
```
