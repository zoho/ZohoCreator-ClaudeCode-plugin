# Fetch networks

Retrieves the list of Zoho Connect networks associated with the user.

## Syntax

```
<variable> = zoho.connect.myNetworks(<connectionName>);
```

All parameters are mandatory.

| Parameter | Data type | Description |
|-----------|-----------|-------------|
| `<variable>` | KEY-VALUE | Holds the response containing network names and Scope IDs. |
| `<connectionName>` | TEXT | Zoho Connect connection name. Required in Zoho Cliq; not applicable in Zoho Creator. |

## Example

```
networkDetails = zoho.connect.myNetworks("ZohoConnect");
```

## Response

Success:
```json
{
  "networks": [
    "{\"name\":\"ManageEngine PitStop\",\"id\":\"12913000000002002\"}",
    "{\"name\":\"Creator Certified Developers\",\"id\":\"23392000000002002\"}"
  ],
  "emailId": "testuser@zylker.com"
}
```
