# Get post by third-party ID

Retrieves a post using the `tpEntityID` assigned when the post was created via the addPost task.

## Syntax

```
<variable> = zoho.connect.getPostByTpId(<scopeID>, <tpEntityID>, <connectionName>);
```

All parameters are mandatory.

| Parameter | Data type | Description |
|-----------|-----------|-------------|
| `<variable>` | KEY-VALUE | Holds the response containing post meta details and entity info. |
| `<scopeID>` | NUMBER | Scope ID of the network. |
| `<tpEntityID>` | TEXT | The `tpEntityID` value used when creating the post. |
| `<connectionName>` | TEXT | Zoho Connect connection name. Required in Zoho Cliq; not applicable in Zoho Creator. |

## Example

```
postDetails = zoho.connect.getPostByTpId(105000017039001, "TPEnt001", "ZohoConnect");
```

## Response

Success:
```json
{
  "posts": [
    "{\"tpMetaDetails\":{},
    \"partitionId\":\"105000207776500\",
    \"plainContent\":\"TP Comment\",
    \"networkName\":\"Trading Corporation\",
    \"richContent\":\"TP Comment\",
    \"isPrivate\":\"false\",
    \"title\":\"\",
    \"partitionType\":\"2\",
    \"url\":\"https://connect.zoho.com/portal/intranet/stream/10500021086412\",
    \"partitionName\":\"Test Group\",
    \"createdBy\": {
      \"profileUrl\":\"https://connect.zoho.com/portal/intranet/profile/664841234\",
      \"isBot\":\"false\",
      \"isGuest\":\"false\",
      \"imageUrl\":\"https://contacts.zoho.com/file?t=user&ID=664841234&fs=thumb\",
      \"name\":\"testuser\",
      \"timeZone\":\"Asia/Kolkata\",
      \"language\":\"en\",
      \"emailId\":\"testuser@zylker.com\",
      \"id\":\"664841234\"},
    \"createdTime\":\"2018-05-10T08:50+0000\",
    \"attachmentCount\":\"0\",
    \"networkId\":\"105000017039123\",
    \"id\":\"105000210868396\",
    \"tpEntityId\":\"TPEnt001\"}"
  ]
}
```

Failure:

| Cause | Response |
|-------|----------|
| Invalid Scope ID | `null` |
| Invalid tpEntityID | `{"posts": []}` |
