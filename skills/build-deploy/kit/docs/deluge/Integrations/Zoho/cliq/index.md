# Zoho Cliq Integration

Deluge tasks for interacting with Zoho Cliq chats, channels, bots, databases, and extensions.

## Available Tasks

| Task | Description |
|------|-------------|
| [post-to-chat.md](post-to-chat.md) | Posts a message to a specific user's chat window. |
| [post-to-chat-as-admin.md](post-to-chat-as-admin.md) | Posts a message as admin to a contact's chat window. |
| [post-to-channel.md](post-to-channel.md) | Posts a message to a Zoho Cliq channel. |
| [post-to-channel-as-admin.md](post-to-channel-as-admin.md) | Posts a message as admin to a Zoho Cliq channel. |
| [post-to-bot.md](post-to-bot.md) | Posts a message to a subscribed Zoho Cliq bot. |
| [post-to-bot-as-admin.md](post-to-bot-as-admin.md) | Posts a message as admin to a subscribed Zoho Cliq bot. |
| [post-to-user.md](post-to-user.md) | Posts a message to a user by email ID or ZUID. |
| [edit-message.md](edit-message.md) | Edits an existing message in a Zoho Cliq chat. |
| [create-record.md](create-record.md) | Adds a new record to a Zoho Cliq database. |
| [get-record-by-id.md](get-record-by-id.md) | Fetches a specific record from a Zoho Cliq database by ID. |
| [get-records.md](get-records.md) | Fetches records from a Zoho Cliq database based on criteria. |
| [update-record.md](update-record.md) | Updates a record in a Zoho Cliq database by ID. |
| [delete-record.md](delete-record.md) | Deletes a record from a Zoho Cliq database by ID. |
| [delete-records.md](delete-records.md) | Deletes records from a Zoho Cliq database based on criteria. |
| [extension-tasks.md](extension-tasks.md) | Gets, sets, and deletes extension properties in Zoho Cliq. |

## Key Attributes

| Attribute | Description | How to obtain |
|-----------|-------------|---------------|
| **Chat ID** | Identifies a specific user's chat. | In a Cliq command script, run `info chat.get("id");` in the target contact's chat window. Returns a value like `2231000000000000000`. |
| **Channel Name** | Unique name of a channel. | Select the channel → click the channel icon → go to the **Connectors** tab → the **API Endpoint** shows the name in the format `.../channelsbyname/<channel_unique_name>/message`. |
| **Bot Name** | Unique name of a bot. | Select the bot → click the **Bot icon** → the **API Endpoint** shows the name in the format `.../bots/<bot_unique_name>/message`. |
| **ZUID** | Zoho User ID of a recipient. | In a Cliq command script, run `info chat.get("members").get(0).get("id");` in the target contact's chat window. Returns a value like `658700000`. |

## Database Unique Names

### Database unique name

1. Click your **display picture** at the top right corner.
2. Select **Bots and Tools**.
3. In the left pane, select the **Databases** tab.
4. Click the name of the desired database.
5. The unique name of the database is displayed.

### Field unique name

1. Click your **display picture** at the top right corner.
2. Select **Bots and Tools**.
3. In the left pane, select the **Databases** tab.
4. Click **Edit Fields** for the desired database.
5. Edit the field whose unique name you want to retrieve.
6. The unique name of the field is displayed.
