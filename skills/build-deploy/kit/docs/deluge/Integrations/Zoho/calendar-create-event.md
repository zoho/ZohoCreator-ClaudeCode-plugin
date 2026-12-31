# Create event in Zoho Calendar

Creates an event in a specified Zoho Calendar.

**Required scopes:** `ZohoCalendar.event.CREATE` or `ZohoCalendar.event.ALL`. Add `ZohoMeeting.meeting.ALL` if adding a meeting to the event.

## Syntax

```
<variable> = zoho.calendar.createEvent(<calendar_uid>, <event_details_map>, <connection>);
```

All parameters are mandatory.

| Parameter | Data type | Description |
|-----------|-----------|-------------|
| `<variable>` | KEY-VALUE | Holds the response returned by Zoho Calendar. |
| `<calendar_uid>` | TEXT | Unique identifier of the calendar in which the event is created. |
| `<event_details_map>` | KEY-VALUE | Details of the event. Must contain an `eventdata` key whose value is a map of event fields — see below. |
| `<connection>` | TEXT | Zoho Calendar connection name. |

### Get your Calendar UID

1. Navigate to the **Setup** icon on the top right corner.
2. Click **My Calendars** under Calendars.
3. Click the name of the calendar whose UID you want to fetch.
4. Click the **Calendar UID** button.
5. The Calendar UID is displayed.

### eventdata keys

| Key | Data type | Required | Description |
|-----|-----------|----------|-------------|
| `title` | TEXT | No | Title of the event. |
| `dateandtime` | KEY-VALUE | Yes | Start/end times and timezone — see sub-keys below. |
| `isallday` | Boolean | No | Whether the event spans the entire day. |
| `isprivate` | Boolean | No | Whether the event is private. |
| `description` | TEXT | No | Event description visible to attendees. Max 10,000 characters. |
| `richtext_description` | TEXT | No | Rich-text (HTML) description. Max 12,000 characters. |
| `location` | TEXT | No | Event location. Max 255 characters. |
| `url` | TEXT | No | URL to share with the event. |
| `color` | TEXT | No | Hex color code for the event (e.g., `#E574B0`). |
| `attendees` | LIST | No | List of attendee objects — see sub-keys below. |
| `group_attendees` | LIST | No | List of group attendee objects. Each object requires `zid` (group Zoho ID). |
| `reminders` | LIST | No | List of reminder objects — see sub-keys below. |
| `calendar_alarm` | Boolean | No | Enable or disable the calendar alarm. |
| `notify_attendee` | NUMBER | No | Notify attendees. Accepted values: `0` (None), `1` (Attendees only), `2` (Attendees and organizer). |
| `transparency` | NUMBER | No | Free/busy visibility. Accepted values: `0` (Add to schedule), `1` (Show as free). |
| `conference` | TEXT | No | Conference option. Accepted values: `zmeeting`, `none`. |
| `allowForwarding` | Boolean | No | Whether attendees can forward the event. |
| `rrule` | TEXT | No | Recurrence rule in iCalendar format. Use either `rrule` or `repeat`, not both. |
| `repeat` | LIST | No | Recurrence configuration as an alternative to `rrule`. |

### dateandtime sub-keys

| Key | Data type | Required | Description |
|-----|-----------|----------|-------------|
| `start` | TEXT | Yes | Event start time. Format: `yyyyMMdd'T'HHmmss'Z'` for timed events; `yyyyMMdd` for all-day events. |
| `end` | TEXT | Yes | Event end time. Same format as `start`. |
| `timezone` | TEXT | No | Timezone for the event (e.g., `Asia/Calcutta`). |

### attendees sub-keys

| Key | Data type | Required | Description |
|-----|-----------|----------|-------------|
| `email` | TEXT | Yes | Attendee email address. |
| `zid` | NUMBER | No | Attendee Zoho ID. |
| `permission` | NUMBER | No | Attendee permission. Accepted values: `0` (Guest), `1` (View), `2` (Invite), `3` (Edit). |
| `attendance` | NUMBER | No | Attendance requirement. Accepted values: `0` (Non-participant), `1` (Required), `2` (Optional). |

### reminders sub-keys

| Key | Data type | Required | Description |
|-----|-----------|----------|-------------|
| `minutes` | NUMBER | Yes | Minutes before the event to trigger the reminder. |
| `action` | TEXT | No | Reminder type. Accepted values: `email`, `popup`, `notification`. |

## Example

```deluge
reminder = {"action": "popup", "minutes": -60};
reminders_list = List();
reminders_list.add(reminder);

dateandtime_map = {"timezone": "Asia/Calcutta", "start": '20260601T100000+0530', "end": '20260601T110000+0530'};

attendee1 = {"email": "shawn@zylker.com", "permission": 1, "attendance": 1};
attendees_list = List();
attendees_list.add(attendee1);

eventDetails = {"title": "Zylker Quarterly Review", "dateandtime": dateandtime_map, "isallday": false, "isprivate": false, "description": "Quarterly business review meeting.", "location": "Zoho HQ, Chennai", "color": "#E574B0", "attendees": attendees_list, "reminders": reminders_list, "notify_attendee": 1, "transparency": 0, "allowForwarding": true};

event = {"eventdata": eventDetails};

response = zoho.calendar.createEvent("18027611702d41af8942935faab5e986", event, "ZohoCalendar");
```

## Response

Success:
```json
{
  "events": [
    {
      "id": 34888000000006019,
      "uid": "172835038a0f4c7b8aea094688e700ad@zoho.com",
      "caluid": "18027611702d41af8942935faab5e986",
      "calid": "34888000000002003",
      "title": "Zylker Quarterly Review",
      "estatus": "added",
      "dateandtime": {
        "timezone": "Asia/Calcutta",
        "start": "20260601T100000+0530",
        "end": "20260601T110000+0530"
      },
      "isallday": false,
      "isprivate": false,
      "role": "organizer",
      "organizer": "hanna@zylker.com",
      "attendees": [
        {
          "email": "shawn@zylker.com",
          "privilege": 1,
          "attendance": 1,
          "status": "NEEDS-ACTION"
        }
      ],
      "reminders": [
        {
          "action": "popup",
          "minutes": "-60"
        }
      ],
      "createdtime": "20260601T104840Z",
      "lastmodifiedtime": "20260601T104840Z"
    }
  ]
}
```

Failure:

| Cause | Code | Response |
|-------|------|----------|
| Invalid Calendar UID | `CALENDAR_NOTFOUND` | `{"error": [{"description": "Calendar not found"}]}` |
