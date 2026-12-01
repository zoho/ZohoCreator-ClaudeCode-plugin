# Add a post

Posts a status update, event, or task to a Zoho Connect group.

## Syntax

```
<variable> = zoho.connect.addPost(<type>, <scopeID>, <partitionID>, <contentMap>, <connectionName>);
```

All parameters are mandatory.

| Parameter | Data type | Description |
|-----------|-----------|-------------|
| `<variable>` | KEY-VALUE | Holds the response containing the message status and Stream ID. |
| `<type>` | TEXT | Type of post. Accepted values: `status`, `event`, `task`. |
| `<scopeID>` | NUMBER | Scope ID of the network. |
| `<partitionID>` | NUMBER | Partition ID of the group. |
| `<contentMap>` | KEY-VALUE | Content of the post. Keys depend on post type — see below. |
| `<connectionName>` | TEXT | Zoho Connect connection name. Required in Zoho Cliq; not applicable in Zoho Creator. |

### contentMap keys — status

| Key | Data type | Required | Max length | Description |
|-----|-----------|----------|------------|-------------|
| `message` | TEXT (HTML) | Yes | 25,000 | Post content. Supports basic HTML tags. |
| `title` | TEXT | No | 300 | Title of the status. |
| `linkUrl` | TEXT | No | 500 | URL to attach as link info. |

### contentMap keys — event

| Key | Data type | Required | Max length | Description |
|-----|-----------|----------|------------|-------------|
| `eventTitle` | TEXT | Yes | 250 | Title of the event. |
| `startDate` | TEXT | Yes | 100 | Start date in `yyyy-MM-dd HH:mm` format. |
| `endDate` | TEXT | Yes | 100 | End date in `yyyy-MM-dd HH:mm` format. |
| `eventDesc` | TEXT | No | 1000 | Description of the event. |
| `eventLocation` | TEXT | No | 250 | Location of the event. |
| `invitedUsers` | TEXT | No | 2000 | Comma-separated user email IDs to invite. |
| `invitedUserIds` | JSONArray | No | 2000 | JSON array of user ZUIDs to invite. |
| `invitedGroupIds` | JSONArray | No | 2000 | JSON array of partition IDs to invite groups. |
| `allDay` | Boolean | No | — | Whether the event is all-day. |

### contentMap keys — task

**Note:** Tasks can only be created inside a board.

| Key | Data type | Required | Max length | Description |
|-----|-----------|----------|------------|-------------|
| `taskTitle` | TEXT | Yes | 250 | Title of the task. |
| `taskDesc` | TEXT | No | 500 | Description of the task. |
| `sectionId` | NUMBER | No | — | ID of the section inside a board. |
| `priority` | Enum | No | — | Task priority. Accepted values: `None`, `Low`, `Medium`, `High`. |
| `assignedUsers` | TEXT | No | 2000 | Comma-separated user email IDs to assign. Defaults to task creator if empty. |
| `assignedUserIds` | JSONArray | No | 2000 | JSON array of user ZUIDs to assign. Defaults to task creator if empty. |
| `dueDate` | TEXT | No | 200 | Due date in `yyyy-MM-dd` format. |
| `clearDueDate` | Boolean | No | — | Set to `true` to remove due date. |
| `frequency` | NUMBER | No | — | Repetition frequency. Accepted values: `0` (Daily), `1` (Weekly), `2` (Monthly), `3` (Yearly). |
| `howOftenRepetition` | NUMBER | No | — | Number of repetitions (1–30). |
| `dayOfWeek` | NUMBER | No | — | Required for weekly repetition. Accepted values: `1`–`7` (Sunday=1, Saturday=7). Multiple days comma-separated. |
| `dayOfMonth` | NUMBER | No | — | Required for monthly and yearly repetition. Accepted values: `1`–`31`. |
| `monthOfYear` | NUMBER | No | — | Used in yearly repetition. Accepted values: `0` (January)–`11` (December). |
| `repeatEndDate` | TEXT | No | 200 | Repetition end date in `yyyy-MM-dd` format. |
| `clearRepetition` | Boolean | No | — | Set to `true` to stop repetition. |
| `reminderTime` | TEXT | No | 200 | Reminder time in `yyyy-MM-dd HH:mm` format. |
| `remindAll` | Boolean | No | — | `true` to remind all users; `false` for current user only. |
| `clearReminder` | Boolean | No | — | Set to `true` to remove reminder. |

### contentMap keys — third-party entity mapping

| Key | Data type | Required | Max length | Description |
|-----|-----------|----------|------------|-------------|
| `tpEntityId` | TEXT | No | 250 | Third-party entity ID (e.g., a task ID from Trello). |
| `tpMetaDetails` | JSONObject | No | 5000 | Third-party metadata details. |

## Examples

### Post a status

```deluge
contentMap = {"message": "This is a test message", "title": "This is a test title"};
postDetails = zoho.connect.addPost("status", 105000017039001, 105000207776548, contentMap, "ZohoConnect");
```

### Post with third-party entity mapping

```deluge
metaDetails = {"Charts": "4", "Books": "10"};
contentMap = {"message": "Stock Details", "title": "Stationery Store", "tpEntityId": "TPEntity001", "tpMetaDetails": metaDetails};
postDetails = zoho.connect.addPost("status", 105000017039001, 105000207776548, contentMap, "ZohoConnect");
```

## Response

Success:
```json
{"id": "105000209424697", "status": "success"}
```

Failure:

| Cause | Response |
|-------|----------|
| Invalid Scope ID | `null` |
| Invalid Partition ID | `{"reason": "Something went wrong. Please try after sometime.", "status": "failure"}` |
| Missing message content | `{"reason": "Post content should not be empty.", "status": "failure"}` |
