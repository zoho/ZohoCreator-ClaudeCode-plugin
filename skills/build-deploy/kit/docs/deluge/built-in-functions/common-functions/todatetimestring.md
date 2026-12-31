# toDateTimeString

The **toDateTimeString** function converts Unix epoch timestamps (in milliseconds) into formatted date-time strings. It also supports adjusting date-time values to various formats and converting between time zones.

**Note:**
- Daylight saving time (DST) is automatically accounted for in the returned date.
- The output components (such as month, timezone, or day) are always in English, regardless of user locale.

**Return type:** TEXT

## Syntax

```
<result> = <input_data>.toDateTimeString(<dateTimeFormat>, <timeZone>);
```

or

```
<result> = toDateTimeString(<input_data>, <dateTimeFormat>, <timeZone>);
```

| Parameter          | Data type | Description                                                                                                                                                              |
|--------------------|-----------|--------------------------------------------------------------------------------------------------------------------------------------------------------------------------|
| `<result>`         | TEXT      | The resulting date-time string formatted as specified.                                                                                                                   |
| `<input_data>`     | NUMBER    | Unix epoch timestamp in milliseconds. The numeric value 0 corresponds to 01-Jan-1970 UTC. Each increment or decrement of 1000 adds or subtracts one second.              |
| `<dateTimeFormat>` | TEXT      | The format string specifying how the date-time should be returned. If omitted, the default application format is used. Only date-time literals are allowed.              |
| `<timeZone>`       | TEXT      | The time zone in which the date-time value will be returned. Must be specified exactly as per the [TZ database name](https://en.wikipedia.org/wiki/List_of_tz_database_time_zones). |

## Applicable Date-Time Literals

| Letter | Date and Time Component  | Examples / Notes                                                                                  |
|--------|--------------------------|---------------------------------------------------------------------------------------------------|
| G      | Era designator           |                                                                                                   |
| y      | Calendar year            | `y` - 2019, `yy` - 19, `yyy` - 2019                                                              |
| Y      | Week year                | `Y` - 2019, `YY` - 19, `YYY` - 2019                                                              |
| M      | Month in year            | `M` - 1, `MM` - 01, `MMM` - Jan, `MMMM` - January                                               |
| w      | Week in year             |                                                                                                   |
| W      | Week in month            |                                                                                                   |
| D      | Day in year              |                                                                                                   |
| d      | Day in month             |                                                                                                   |
| F      | Day of week in month     |                                                                                                   |
| E      | Day name in week         | `E` - Tue, `EEEE` - Tuesday                                                                       |
| u      | Day number of week       |                                                                                                   |
| a      | am/pm marker             |                                                                                                   |
| H      | Hour in day (0-23)       |                                                                                                   |
| k      | Hour in day (1-24)       |                                                                                                   |
| K      | Hour in am/pm (0-11)     |                                                                                                   |
| h      | Hour in am/pm (1-12)     |                                                                                                   |
| m      | Minute in hour           |                                                                                                   |
| s      | Second in minute         |                                                                                                   |
| S      | Millisecond              |                                                                                                   |
| z      | General time zone        |                                                                                                   |
| Z      | RFC time zone            |                                                                                                   |
| X      | ISO 8601 time zone       |                                                                                                   |

## Examples

```deluge
ctime = 1693905560373; // Unix time in milliseconds
info toDateTimeString(ctime, "MMM dd, yy 'at' hh:mm:ss z, E", "IST");
// Returns: Sep 05, 23 at 02:49:20 IST, Tue
```
