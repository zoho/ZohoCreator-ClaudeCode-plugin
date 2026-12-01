# convertToPDF

The **convertToPDF** function converts HTML content or a publicly accessible URL into a PDF file, preserving text, images, styles, and page formatting. It supports multi-page documents and page breaks.

**Return Type:** FILE (PDF)

> **Note:**
> - The maximum allowed length for HTML content is 12,000,000 characters.
> - The maximum length for a URL to be converted is 25,000 characters.
> - The maximum processing time for a conversion request is 301 seconds.

## Syntax

```
zoho.file.convertToPDF(<content_or_url>);
```

| Parameter | Data Type | Description |
|-----------|-----------|-------------|
| `<content_or_url>` | STRING | A string containing valid HTML markup to convert, **or** a publicly accessible URL pointing to the file or webpage to be converted. |


## Examples

### Convert HTML to PDF

```deluge
content = "<html><body>HTML Content on page One <div style='page-break-after:always'></div> HTML Content on page Two </body></html>";

file = zoho.file.convertToPDF(content);
```

### Convert a URL to PDF and rename the file

```deluge
url = "https://www.zoho.com/deluge/";
file = zoho.file.convertToPDF(url);
file.setFileName("CRMAccounts");
```

## Failure Response

When the URL exceeds the maximum allowed length:

```json
{"Message":"Unable to process your request","details":{"param name":"url","Error":"More than maximum length","StatusCode":400}}
```
