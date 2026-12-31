# Post to Chat

Posts a message to a specific user's chat window in Zoho Cliq. Applicable to all Zoho services except Zoho Creator.

## Syntax

```
<variable> = zoho.cliq.postToChat(<chat_ID>, <message>, <connection>);
```

All parameters are mandatory.

| Parameter | Data type | Description |
|-----------|-----------|-------------|
| `<variable>` | KEY-VALUE | Holds the response returned by Zoho Cliq. |
| `<chat_ID>` | TEXT or NUMBER | Chat ID of the recipient. |
| `<message>` | TEXT, KEY-VALUE, FILE, or LIST of FILE | Message content to post. |
| `<connection>` | TEXT | Zoho Cliq connection name. |

**Required scopes:** `ZohoCliq.Messages.CREATE`

## Message formats

Text messages support the following formatting syntax:

| Format | Example |
|--------|---------|
| Bold | `"*Hello*"` |
| Italics | `"_Hello_"` |
| Strike | `"~Hello~"` |
| Quote | `` "`Hello`" `` |
| Blockquote | `"!Hello"` |
| Large heading | `"#Hello"` |
| Small heading | `"###Hello"` |
| Link | `"refer [this link](https://www.zoho.com/deluge/help/)"` |
| Horizontal line | `"---"` |
| Text inside box | `"` ``` `Hello` ``` `"` |

## Examples

### Post a text message

```deluge
response = zoho.cliq.postToChat("2230642502702656126", "Hello", "ZohoCliq");
```

Or using key-value format:

```deluge
response = zoho.cliq.postToChat("2230642502702656126", {"text": "Hello"}, "ZohoCliq");
```

### Post a table

```deluge
message = {
    "text": "New interns will be joining these teams from July",
    "slides": [{
        "type": "table",
        "title": "Details",
        "data": {
            "headers": ["Name", "Team"],
            "rows": [
                {"Name": "John", "Team": "Marketing"},
                {"Name": "Charlie", "Team": "Sales"}
            ]
        }
    }]
};
response = zoho.cliq.postToChat("2230642502702656126", message, "ZohoCliq");
```

### Post a list

```deluge
message = {
    "text": "New interns will be joining from July",
    "slides": [{
        "type": "list",
        "title": "Names",
        "data": ["John", "Peter", "Kate", "James", "Hanna"]
    }]
};
response = zoho.cliq.postToChat("2230642502702656126", message, "ZohoCliq");
```

### Post labelled content

```deluge
message = {
    "text": "Books",
    "slides": [{
        "type": "label",
        "data": [
            {"Artemis Fowl": "[Artemis Fowl - PDF](https://www.readingstudios.com/uploads/5/2/4/6/52467441/artemis_fowl.pdf)"},
            {"Charlie and the Chocolate Factory": "[Charlie and the Chocolate Factory - PDF](https://www.readingstudios.com/uploads/5/2/4/6/52467441/charlie_and_the_chocolate_factory.pdf)"}
        ]
    }]
};
response = zoho.cliq.postToChat("2230642502702656126", message, "ZohoCliq");
```

### Post a file

```deluge
file_object = invokeUrl
[
    url: "https://www.readingstudios.com/uploads/5/2/4/6/52467441/artemis_fowl.pdf"
    type: GET
];
response = zoho.cliq.postToChat("2230642502702656126", file_object, "ZohoCliq");
```

### Post buttons

```deluge
message = {
    "text": "Buttons",
    "card": {"theme": "modern-inline"},
    "buttons": [
        {
            "label": "Built-in functions",
            "type": "+",
            "action": {
                "type": "open.url",
                "data": {"web": "https://www.zoho.com/creator/help/"}
            }
        },
        {
            "label": "Invoke Function",
            "type": "+",
            "action": {
                "type": "invoke.function",
                "data": {"name": "TicketStatus", "owner": "shawn@zylker.com"}
            }
        },
        {
            "label": "Click here to chat",
            "type": "+",
            "action": {
                "type": "system.api",
                "data": {"api": "startchat/123456"}
            }
        }
    ]
};
response = zoho.cliq.postToChat("2230642502702656126", message, "ZohoCliq");
```

### Customize sender name and profile picture

```deluge
message = {
    "text": "Good Morning",
    "bot": {
        "name": "Greetings",
        "image": "https://www.zoho.com/sites/default/files/zoho_general_pages/zoho-logo.png"
    }
};
response = zoho.cliq.postToChat("2230642502702656126", message, "ZohoCliq");
```

## Message keys

| Key | Data type | Description |
|-----|-----------|-------------|
| `text` | TEXT | Message text to post. |
| `slides` | LIST | List of attachment objects (table, list, label). |
| `card` | KEY-VALUE | Card theme customization. |
| `buttons` | LIST | List of button objects. |
| `bot` | KEY-VALUE | Customizes the sender's display name and profile picture. |

### slides object keys

| Key | Data type | Description |
|-----|-----------|-------------|
| `type` | TEXT | Attachment type. Accepted values: `table`, `images`, `list`, `label`. |
| `title` | TEXT | Optional title for the attachment. |
| `data` | KEY-VALUE or LIST | Attachment content. Structure depends on `type`. |

### buttons object keys

| Key | Data type | Description |
|-----|-----------|-------------|
| `label` | TEXT | Button display name. |
| `type` | TEXT | Button color. Accepted values: `+` (green), `-` (red). |
| `action` | KEY-VALUE | Action triggered on button click. |

### action keys

| Key | Data type | Description |
|-----|-----------|-------------|
| `type` | TEXT | Action type. Accepted values: `open.url`, `invoke.function`, `system.api`. |
| `data` | KEY-VALUE | Action data. Structure depends on `type`. |

### action data by type

| Action type | Data keys | Description |
|-------------|-----------|-------------|
| `open.url` | `web` | URL to open. |
| `invoke.function` | `name`, `owner` | Function name and owner email to invoke. |
| `system.api` | `api` | System action or ZUID (e.g., `startchat`, `audiocall`, `videocall`, `invite`). |

### bot keys

| Key | Data type | Description |
|-----|-----------|-------------|
| `name` | TEXT | Custom sender display name. |
| `image` | TEXT | URL of the sender's profile picture. |

## Response

Success:
```json
{"status": "success"}
```
