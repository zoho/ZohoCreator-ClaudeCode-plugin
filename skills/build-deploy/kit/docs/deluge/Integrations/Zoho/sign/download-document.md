# Download Document

Downloads a document from Zoho Sign using its request ID.

## Syntax

```
<response> = zoho.sign.downloadDocument(<request_id>, <connection>);
```

All parameters are mandatory.

| Parameter | Data type | Description |
|-----------|-----------|-------------|
| `<response>` | FILE | The downloaded file object returned by Zoho Sign. |
| `<request_id>` | NUMBER | Request ID of the document. Obtain from the Zoho Sign request URL: `https://sign.zoho.com/zs#/request/new/<request_id>`. |
| `<connection>` | TEXT | Zoho Sign connection name. Not applicable in Zoho Creator; mandatory in Zoho Cliq. |

## Example

```deluge
response = zoho.sign.downloadDocument(2131000000002069, "sign_oauth_connection");
```
