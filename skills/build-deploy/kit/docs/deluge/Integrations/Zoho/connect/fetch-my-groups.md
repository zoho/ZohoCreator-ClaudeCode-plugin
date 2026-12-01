# Fetch groups

Retrieves all groups within a specified Zoho Connect network.

## Syntax

```
<variable> = zoho.connect.myGroups(<scopeID>, <connectionName>);
```

All parameters are mandatory.

| Parameter | Data type | Description |
|-----------|-----------|-------------|
| `<variable>` | KEY-VALUE | Holds the response containing group names and their Partition IDs. |
| `<scopeID>` | NUMBER | Scope ID of the network. |
| `<connectionName>` | TEXT | Zoho Connect connection name. Required in Zoho Cliq; not applicable in Zoho Creator. |

## Example

```
groupDetails = zoho.connect.myGroups(105000017039001, "ZohoConnect");
```

## Response

Success:
```json
{
  "groups": [
    "{\"name\":\"Deluge\",\"id\":\"23412000000002002\"}",
    "{\"name\":\"DRE\",\"id\":\"23425000000002002\"}",
    "{\"name\":\"Test Group\",\"id\":\"32890000000002002\"}"
  ]
}
```

Failure:

| Cause | Response |
|-------|----------|
| Invalid Scope ID | `null` |
