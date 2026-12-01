# Fetch email address of portal admin

This Deluge task fetches the email address of the customer portal admin in Zoho Creator. This task is applicable for all workflow events.

**Return type:** LIST

## Syntax

```
<variable> = thisapp.portal.adminEmailIds();
```

| Parameter | Data type | Description |
|-----------|-----------|-------------|
| `<variable>` (optional) | LIST | Variable to hold the email address of the customer portal admin. |

## Example

```deluge
emailID = thisapp.portal.AdminEmailIds();
```
