# Sign Document

Sends a Zoho Writer document to specified recipients for signature collection via Zoho Sign.

> **Note:** Two versions are available. `zoho.writer.signDocument` (v1) is supported in Zoho Creator. `zoho.writer.v2.signDocument` (v2) is **not** supported in Zoho Creator.

---

## zoho.writer.signDocument (v1)

### Syntax

```
<variable> = zoho.writer.signDocument(<document_id>, <service>, <recipients>, <signed_document_name>, <input_map>, <connection>);
```

All parameters are mandatory.

| Parameter | Data type | Description |
|-----------|-----------|-------------|
| `<variable>` | KEY-VALUE | Holds the response returned by Zoho Writer with signing status and URL. |
| `<document_id>` | TEXT | ID of the document. Obtain from the document URL: `https://writer.zoho.com/writer/open/<document_id>`. |
| `<service>` | TEXT | Sign service to use. Allowed value: `"zohosign"`. |
| `<recipients>` | TEXT / LIST | Email address(es) of the recipients. Use a LIST for multiple recipients with roles. |
| `<signed_document_name>` | TEXT | Name for the signed document. |
| `<input_map>` | KEY-VALUE | Additional details for the signing request. |
| `<connection>` | TEXT | Zoho Writer connection name. |

### Example

```deluge
response = zoho.writer.signDocument("rrxzk387b5db17dd343f5335cd440", "zohosign", [{"recipient_1": "shawn@zylker.com", "recipient_name": "Shawn", "action_type": "sign"}, {"recipient_2": "kate@zylker.com", "recipient_name": "Kate", "action_type": "approve"}, {"recipient_3": "robin@zylker.com", "recipient_name": "Robin", "action_type": "view"}], "Signed NDA Agreement", {"subject": "Document to sign", "message": "Please verify and sign the document"}, "writer_oauth_connection");
```

### Response

Success:
```json
{
  "sign_status_url": "https://sign.zoho.com/zs#/request/details/<request_id>",
  "status": "success"
}
```

Failure:

| Cause | Error Code | Message |
|-------|------------|---------|
| Unauthorized or incorrect document ID | `R5010` | Permission denied. You are not authorized to perform this operation. |
| Missing mandatory parameter | `R6001` | One or more mandatory parameters are missing. Please try again with all required parameters. |

---

## zoho.writer.v2.signDocument (v2)

Supports additional action types, per-recipient language settings, attachments, sequential signing, and expiry configuration.

### Syntax

```
<variable> = zoho.writer.v2.signDocument(<document_id>, <recipients_list>, <signed_document_name>, <optional_settings>, <connection>);
```

All parameters are mandatory.

| Parameter | Data type | Description |
|-----------|-----------|-------------|
| `<variable>` | KEY-VALUE | Holds the response returned by Zoho Writer with signing status and URL. |
| `<document_id>` | TEXT | ID of the document. Obtain from the document URL: `https://writer.zoho.com/writer/open/<document_id>`. |
| `<recipients_list>` | LIST | Recipients for signature. Each entry is a KEY-VALUE with recipient details. |
| `<signed_document_name>` | TEXT | Name for the signed document. |
| `<optional_settings>` | KEY-VALUE | Additional settings. Pass `Map()` if not used. |
| `<connection>` | TEXT | Zoho Writer connection name. |

### Example

```deluge
attachment1 = invokeurl[url: "https://example.com/sample.pdf" type: GET];
attachment2 = invokeurl[url: "https://example.com/sample.pdf" type: GET];

response = zoho.writer.v2.signDocument("rrxzk387b5db17dd343f5335cd440", [{"recipient_1": "john@zylker.com", "recipient_name": "John", "action_type": "approve", "language": "en"}], "Signed NDA Agreement", {"subject": "Document Sign Request", "message": "Please find the document to be signed here", "attachments": {attachment1, attachment2}, "is_sequential": "true", "reminder_period": "3", "expire_in": "14"}, "writer_oauth_connection");
```

### Response

Success:
```json
{
  "status": "success",
  "sign_status_url": "https://sign.zoho.com/zs#/request/details/<request_id>"
}
```
