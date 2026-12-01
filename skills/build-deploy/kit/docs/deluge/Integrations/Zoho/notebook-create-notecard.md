# Create Notecard

Creates a notecard in Zoho Notebook with text, HTML, or file content.

## Syntax

```
<response> = zoho.notebook.createNotecard(<content>, <type>, <values>, <connection>);
```

All parameters are mandatory.

| Parameter | Data type | Description |
|-----------|-----------|-------------|
| `<response>` | KEY-VALUE | Holds the response returned by Zoho Notebook with details of the created notecard. |
| `<content>` | TEXT / FILE | Content of the notecard. Plain text, HTML string, image file, or PDF file depending on `<type>`. |
| `<type>` | TEXT | Content type. Allowed values: `text` (plain text), `html` (HTML tags rendered), `resource` (image or PDF file). |
| `<values>` | KEY-VALUE | Additional parameters for the notecard. See the `values` keys table below. |
| `<connection>` | TEXT | Zoho Notebook connection name. |

### values keys

| Key | Data type | Required | Description |
|-----|-----------|----------|-------------|
| `version_notes` | KEY-VALUE | Yes | Map with `appName` (TEXT) and `deviceName` (TEXT) identifying the source app and device. |

## Example 1: Text notecard

```deluge
response = zoho.notebook.createNotecard("Meeting summary for Q2 review", "text", {"version_notes": {"appName": "Zoho CRM", "deviceName": "Shawn's iPhone"}}, "notebook_connection");
```

## Example 2: HTML notecard

```deluge
html_content = "<h1>Q2 Review</h1><p>Key action items from the meeting.</p>";
response = zoho.notebook.createNotecard(html_content, "html", {"version_notes": {"appName": "Zoho CRM", "deviceName": "Shawn's iPhone"}}, "notebook_connection");
```

## Example 3: Image notecard

```deluge
image_file = invokeurl[url: "https://example.com/sample-image.png" type: GET];
response = zoho.notebook.createNotecard(image_file, "resource", {"version_notes": {"appName": "Zoho CRM", "deviceName": "Shawn's iPhone"}}, "notebook_connection");
```

## Response

Success:
```json
{
  "notecard_id": "2cbocab12cd34ef56gh78ij90klc504b",
  "notebook_id": "1cbkkab12cd34ef56gh78ij90klee120",
  "created_time": "2024-03-15T10:30:00-0700",
  "type": "note/mixed",
  "status": "Success",
  "message": "Notecard created successfully"
}
```

Failure:

| Cause | Error Code | Message |
|-------|------------|---------|
| Incorrect parameter value | `1901` | upload is not configured for the parameter attachment |
| Missing version_notes | `1018` | version_notes should be present at least once |
