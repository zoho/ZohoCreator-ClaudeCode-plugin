# Get Folders

Retrieves the list of all folders from Zoho Mail. Applicable to all Zoho services except Zoho Creator.

**Required scope:** `ZohoMail.folders.READ`

## Syntax

```
<variable> = zoho.mail.getFolders(<connection>);
```

All parameters are mandatory.

| Parameter | Data type | Description |
|-----------|-----------|-------------|
| `<variable>` | KEY-VALUE | Holds the response returned by Zoho Mail. |
| `<connection>` | TEXT | Zoho Mail connection name. |

## Example

```deluge
response = zoho.mail.getFolders("mail_oauth_connection");
```

## Response

Success:
```json
[
  {
    "ID": "6012326000000008019",
    "TYPE": "Inbox",
    "NAME": "Inbox",
    "CHILDREN": [
      {
        "ID": "094480000000011003",
        "TYPE": "Inbox",
        "NAME": "folder1"
      }
    ]
  },
  {
    "PID": "6729326000000008013",
    "ID": "6729326000000008015",
    "TYPE": "Drafts",
    "NAME": "Drafts"
  },
  {
    "PID": "6729326000000008019",
    "ID": "6729326000000008021",
    "TYPE": "Spam",
    "NAME": "Spam"
  }
]
```
