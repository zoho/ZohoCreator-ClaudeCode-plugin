# getTime

The **getTime** function formats a given date-time value into a readable time string and returns it as a text value. It allows customization of the time format (12-hour or 24-hour) and whether to display seconds.

**Return type:** TEXT

## Syntax

```
<variable> = <dateTimeValue>.getTime([<format>], [<show_seconds>]);
```

OR

```
<variable> = getTime(<dateTimeValue>, [<format>], [<show_seconds>]);
```

| Parameter | Data type | Description |
|-----------|-----------|-------------|
| `<variable>` | TEXT | Variable that will contain the formatted time value. |
| `<dateTimeValue>` | DATE-TIME / TEXT | The value to be formatted. In Zoho Creator, this must be a date-time value. In other services, it can be text or date-time. |
| `<format>` (optional) | NUMBER | Time format: 12 for 12-hour, 24 for 24-hour. Defaults to 12-hour if not specified. |
| `<show_seconds>` (optional) | BOOLEAN | If true, displays seconds (if present). If false, hides seconds. Defaults to false if not specified. |

## Examples

```
currentDate = '17-Jan-2018 10:10:37';
info currentDate.getTime(12, true); // Returns 10:10:37 AM
```

```
currentDate = '17-Jan-2018 09:00:59';
info currentDate.getTime(); // Returns 09:00 AM
```
