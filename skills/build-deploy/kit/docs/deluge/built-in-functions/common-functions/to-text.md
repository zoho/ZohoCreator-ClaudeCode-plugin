# toText

The **toText** function converts any given expression into its text representation. For date-time or number (milliseconds) expressions, optional **dateTimeFormat** and **timeZone** arguments can be specified to format the output. If the function cannot recognize the date-time value, it returns the given value as plain text. **toString** is an alias for toText and can be used interchangeably.

**Return type:** TEXT

## Syntax

```deluge
<variable> = <expression>.toText(<dateTimeFormat>, <timeZone>);
```

OR

```deluge
<variable> = toText(<expression>, <dateTimeFormat>, <timeZone>);
```

| Parameter              | Data type | Description                                                                                                                                                                     |
|------------------------|-----------|---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------|
| `<variable>`           | TEXT      | Variable that will contain the returned text value.                                                                                                                             |
| `<expression>`         | All       | The expression to be converted to text.                                                                                                                                         |
| `<dateTimeFormat>` (optional) | TEXT | Format string for date-time or millisecond expressions. See Applicable Date-Time Literals below. If omitted, the default application date-time format is used.              |
| `<timeZone>` (optional) | TEXT    | Time zone for date-time or millisecond expressions. Must be a valid [TZ database name](https://en.wikipedia.org/wiki/List_of_tz_database_time_zones). Defaults to the application time zone if omitted. |

## Applicable Date-Time Literals

| Letter | Date and Time Component                                                      |
|--------|------------------------------------------------------------------------------|
| G      | Era designator                                                               |
| y      | Calendar year (e.g., y = 2019, yy = 19)                                     |
| Y      | Week year (e.g., Y = 2019, YY = 19)                                          |
| M      | Month in year (M = 1, MM = 01, MMM = Jan, MMMM = January)                   |
| w      | Week in year                                                                 |
| W      | Week in month                                                                |
| D      | Day in year                                                                  |
| d      | Day in month                                                                 |
| F      | Day of week in month                                                         |
| E      | Day name in week (E = Tue, EEEE = Tuesday)                                   |
| u      | Day number of week                                                           |
| a      | AM/PM marker                                                                 |
| H      | Hour in day (0-23)                                                           |
| k      | Hour in day (1-24)                                                           |
| K      | Hour in AM/PM (0-11)                                                         |
| h      | Hour in AM/PM (1-12)                                                         |
| m      | Minute in hour                                                               |
| s      | Second in minute                                                             |
| S      | Millisecond                                                                  |
| z      | General time zone                                                            |
| Z      | RFC time zone                                                                |
| X      | ISO 8601 time zone                                                           |

*Note:* Text within the format string can be quoted in single quotes to avoid interpretation. If any non-date-time literals are specified without quotes, the function returns null.

## Examples

```deluge
marks = 100;
info toText(marks); // returns "100"
```

```deluge
dateValue = '01-Jan-2019 10:15:30';
info toText(dateValue, "MMM dd, yy 'at' hh:mm:ss, E", "Europe/Moscow"); // returns "Jan 01, 19 at 07:45:30, Fri"
```

```deluge
milliValue = 1596719471334;
info toText(milliValue, "MMM dd, yy 'at' hh:mm:ss, E", "Europe/Moscow"); 
// returns "Aug 06, 20 at 03:41:11, Thu"
```

```deluge
marks = 100;
info toString(marks); // returns "100"
```
