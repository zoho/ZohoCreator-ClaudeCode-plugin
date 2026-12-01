# Fetch username of portal admin

This Deluge task fetches the username of the customer portal admin in Zoho Creator. This task is applicable for all workflow events.

**Return type:** LIST

## Syntax

```
<variable> = thisapp.portal.adminUserNames();
```

| Parameter | Data type | Description |
|-----------|-----------|-------------|
| `<variable>` (optional) | LIST | Variable to hold the username of the customer portal admin. |

## Example

```deluge
userName = thisapp.portal.adminUserNames();
```
