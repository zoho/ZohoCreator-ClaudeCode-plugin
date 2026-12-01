# Share Document

Shares a Zoho Writer document that you own or co-own with other users.

**Note:** It typically takes about a minute to index a document after creation or update. Sharing before indexing completes may not yield the expected result.

## Syntax

```
<variable> = zoho.writer.shareDocument(<document_id>, <email_id>, <role>, <type>, <connection>);
```

All parameters are mandatory.

| Parameter | Data type | Description |
|-----------|-----------|-------------|
| `<variable>` | KEY-VALUE | Holds the response returned by Zoho Writer with sharing status per user. |
| `<document_id>` | TEXT | ID of the document. Obtain from the document URL: `https://writer.zoho.com/writer/open/<document_id>`. |
| `<email_id>` | TEXT / LIST | Email address(es) of the user(s) to share with. Maximum 10 addresses. |
| `<role>` | TEXT | Access role. Allowed values: `"viewer"`, `"commenter"`, `"editor"`, `"co_owner"`. |
| `<type>` | TEXT | Document visibility. Allowed value: `"personal"` (visible to collaborators only). |
| `<connection>` | TEXT | Zoho Writer connection name. |

## Example 1: Share with one user

```deluge
response = zoho.writer.shareDocument("rrxzk387b5db17dd343f5335cd440", "shawn@zylker.com", "co_owner", "personal", "writer_oauth_connection");
```

## Example 2: Share with multiple users

```deluge
response = zoho.writer.shareDocument("rrxzk387b5db17dd343f5335cd440", ["shawn@zylker.com", "amelia@zylker.com"], "viewer", "personal", "writer_oauth_connection");
```

## Response

Success:
```json
{
  "success": [
    {
      "email_id": "shawn@zylker.com",
      "role": "viewer",
      "user_id": "53XXXX53",
      "type": "personal",
      "status": true
    }
  ],
  "failure": []
}
```

Failure:

| Cause | Error Code | Message |
|-------|------------|---------|
| Invalid document ID | `R2008` | Request URL not configured properly. Please check and try again. |
| Not owner or co-owner | `R5010` | Permission denied. You are not authorized to perform this operation. |
| More than 10 users | `R2004` | You seem to have used the supported parameters multiple times. |
