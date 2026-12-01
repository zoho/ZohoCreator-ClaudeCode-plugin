# getDateTime

The **getDateTime** function formats a given date-time value into a readable date-time string and returns it as a text value. It allows customization of the time format and whether to display seconds.

**Return type:** TEXT

## Syntax

```
<variable> = <dateTimeValue>.getDateTime([<format>], [<show_seconds>]);
```

OR

```
<variable> = getDateTime(<dateTimeValue>, [<format>], [<show_seconds>]);
```

| Parameter | Data type | Description |
|-----------|-----------|-------------|
| `<variable>` | TEXT | Variable which will contain the formatted date-time value. |
| `<dateTimeValue>` | DATE-TIME / TEXT | The value to be formatted. In Zoho Creator, this must be a date-time value. In other services, it can be text or date-time. |
| `<format>` (optional) | NUMBER | Time format: `12` for 12-hour, `24` for 24-hour. Defaults to 12-hour format if omitted. |
| `<show_seconds>` (optional) | BOOLEAN | Whether to display seconds. `true` to show, `false` to hide. Defaults to `false` if omitted. |

## Examples

```
currentDate = '17-Jan-2018 10:10:37';
info currentDate.getDateTime(12, true); // Returns 17th January 2018,10:10:37 AM
```

```
currentDate = '17-Jan-2018 09:00:59';
info currentDate.getDateTime(); // Returns 17th January 2018,09:00 AM
```
