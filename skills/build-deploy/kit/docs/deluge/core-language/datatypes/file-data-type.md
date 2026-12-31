# File data type

A `FILE` value holds a file object that can be passed to integration tasks, attached to mail, or written to Creator file-type fields.

## Sources

A `FILE` is produced by:

1. **`invokeUrl` / `getUrl`** — fetching a file from any HTTP source (web or third-party cloud).
2. **Integration tasks** that return a file — e.g. `zoho.writer.mergeAndDownload`, `zoho.sign.downloadDocument`.
3. **Zoho Creator file-type form fields** — `file upload`, `image`, `video`, `audio`, `signature`. Values uploaded into these fields are treated as files and can be referenced via `input.<field>` or by fetching the field value from a record.

## Constraints

- Files must be **online**; offline / local-disk files are not supported.
- Values obtained from Creator form fields (source #3) can be **passed to** integration tasks, `sendmail` attachments, or other Creator file fields — but the standalone file-manipulation functions (`getFileName`, `getFileContent`, etc.) only operate on `FILE` objects produced by sources #1 and #2.

## Example

```deluge
// 1. Fetch a file over HTTP
img = invokeUrl
[
    url: "https://example.com/sample.png"
    type: GET
];

// 2. Download from a Zoho integration
doc = zoho.sign.downloadDocument(2131000000002069);

// 3. Read a Creator file-upload field
attachment = input.Resume_File;
```

## See also

- [file-operations/file-functions/index.md](../../file-operations/file-functions/index.md) — built-in file functions
- [webhook/invokeurl-task.md](../../webhook/invokeurl-task.md) — `invokeUrl` for fetching files
- [forms/fields/image.md](../../../forms/fields/image.md), [forms/fields/media.md](../../../forms/fields/media.md) — Creator file-type fields
