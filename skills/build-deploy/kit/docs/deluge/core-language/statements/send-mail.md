# Send mail

The `sendmail` task sends an email to one or more recipients. Supported in all Zoho Creator workflow events.

## Syntax

```
sendmail
[
    from: <from_address>
    to: <to_address>
    cc: <cc_address>
    bcc: <bcc_address>
    reply to: <reply_to_address>
    subject: <subject>
    message: <message>
    content type: <content_type>
    attachments: <attachment>
]
```

## Parameters

| Parameter | Type | Required | Description |
|-----------|------|----------|-------------|
| `from` | TEXT | Yes | Sender address. Must be `zoho.adminuserid`, `zoho.loginuserid`, or a verified email. Display name format accepted: `"Name <email>"`. |
| `to` | TEXT or LIST | Yes | Primary recipient(s). Accepts a single address, comma-separated text, or a list. |
| `cc` | TEXT or LIST | No | Copy recipients. |
| `bcc` | TEXT or LIST | No | Blind-copy recipients. |
| `reply to` | TEXT or LIST | No | Reply-to address(es). Max 20 addresses. |
| `subject` | Any | Yes | Subject line. |
| `message` | Any | Yes | Email body. HTML or plain text. |
| `content type` | TEXT | No | `HTML` (default) or `Plain Text`. |
| `attachments` | FILE | No | See attachment formats below. Max total size: 15 MB. |

## Attachments

| Type | Syntax |
|------|--------|
| File from `invokeUrl` | `file: <file_variable>` |
| File-upload field | `file: input.<field_link_name>` |
| Report (non-pivot) | `view: <Report_link_name> [<criteria>] as PDF\|XLS\|TSV\|CSV` |
| Pivot report | `report: <Report_link_name> as PDF` |
| Record template (workflow) | `template: <template_name> as PDF\|inline` |
| Record template (custom function) | `template: <template_name>: <form_link_name> <record_id_var> as PDF\|inline` |

Multiple attachments can be comma-separated. If attachments exceed 15 MB, the email is delivered without them and the recipient is notified.

## Examples

### Example 1: Basic email

```deluge
sendmail
[
    from: zoho.adminuserid
    to: "shawn@zylker.com"
    cc: "salesmanager@zylker.com"
    reply to: "support@zylker.com"
    subject: "Welcome to Zoho Creator"
    message: "<p>Your registration is successful.</p>"
]
```

### Example 2: Email with report and file attachment

```deluge
fileResp = invokeUrl
[
    url: "https://download.zoho.com/v1/workdrive/download/9sv1b827f33bdcab545b583168f9642eabd29"
    type: GET
    connection: "Workdrive"
];

sendmail
[
    from: zoho.adminuserid
    to: input.customer_email
    subject: "Inventory Report"
    message: "Please find the attached inventory report and offer pamphlet."
    attachments: file: fileResp, view: Medical_Equipment_Report [Availability == "In Stock"] as PDF
]
```

## Related Links

- **Pending template definition**
- **Verified email address**
- **System variables**
