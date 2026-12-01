# Get Fillable Templates

Retrieves a list of fillable templates created by the user in Zoho Writer. Not applicable to Zoho Creator.

## Syntax

```
<variable> = zoho.writer.getFillableTemplates(<optional_settings>, <connection>);
```

All parameters are mandatory.

| Parameter | Data type | Description |
|-----------|-----------|-------------|
| `<variable>` | KEY-VALUE | Holds the response returned by Zoho Writer, including the list of fillable templates. |
| `<optional_settings>` | KEY-VALUE | Pagination and sort parameters. Pass `Map()` if not used. |
| `<connection>` | TEXT | Zoho Writer connection name. |

## Example

```deluge
response = zoho.writer.getFillableTemplates({"offset": "0", "limit": "5", "sortby": "modified_time", "sort_order_by": "descending", "category": "all"}, "writer_oauth_connection");
```

## Response

Success:
```json
{
  "documents": [
    {
      "document_id": "rrxzk387b5db17dd343f5335cd440",
      "document_name": "Service Request Form",
      "type": "document",
      "created_by": "Amelia",
      "created_time": "2024-05-01T08:46:40Z",
      "modified_time": "2024-05-10T10:13:11Z",
      "open_url": "https://writer.zoho.com/writer/open/rrxzk387b5db17dd343f5335cd440"
    }
  ]
}
```
