# toDateTimeString

The **toDateTimeString** function converts a Unix epoch timestamp (in milliseconds) into a formatted date-time string and supports timezone conversion. Daylight saving time (DST) is automatically accounted for. The output components (month, timezone, day) are always in English regardless of user locale.

**Return type:** TEXT

## Syntax

```
<result> = <input_data>.toDateTimeString(<dateTimeFormat>, <timeZone>);
```

OR

```
<result> = toDateTimeString(<input_data>, <dateTimeFormat>, <timeZone>);
```

| Parameter | Data type | Description |
|-----------|-----------|-------------|
| `<result>` | TEXT | The resulting date-time string formatted as specified. |
| `<input_data>` | NUMBER | Unix epoch timestamp in milliseconds. The value 0 corresponds to 01-Jan-1970 UTC; each increment of 1000 adds one second. |
| `<dateTimeFormat>` | TEXT | Format string specifying how the date-time should be returned. If omitted, the application's default format is used. Only date-time literals are allowed. |
| `<timeZone>` | TEXT | The timezone for the returned date-time, specified using the TZ database name. |

## Applicable Date-Time Literals

| Letter | Date and Time Component |
|--------|------------------------|
| G | Era designator |
| y | Calendar year (e.g., y = 2019, yy = 19, yyy = 2019) |
| Y | Week year (e.g., Y = 2019, YY = 19, YYY = 2019) |
| M | Month in year (M = 1, MM = 01, MMM = Jan, MMMM = January) |
| w | Week in year |
| W | Week in month |
| D | Day in year |
| d | Day in month |
| F | Day of week in month |
| E | Day name in week (E = Tue, EEEE = Tuesday) |
| u | Day number of week |
| a | am/pm marker |
| H | Hour in day (0–23) |
| k | Hour in day (1–24) |
| K | Hour in am/pm (0–11) |
| h | Hour in am/pm (1–12) |
| m | Minute in hour |
| s | Second in minute |
| S | Millisecond |
| z | General time zone |
| Z | RFC time zone |
| X | ISO 8601 time zone |

## Examples

```deluge
ctime = 1693905560373; // Unix epoch timestamp in milliseconds
info toDateTimeString(ctime, "MMM dd, yy 'at' hh:mm:ss z, E", "IST");
// Returns: Sep 05, 23 at 02:49:20 IST, Tue
```
