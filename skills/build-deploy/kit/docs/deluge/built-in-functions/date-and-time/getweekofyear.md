# getWeekOfYear()

The **getWeekOfYear()** function returns the week number of the year for a given date-time value. Weeks are numbered from 1 (first week) to 52 (last week). By default, weeks start on Sunday, but this can be customized. Dates from the previous year that fall in the first week of the new year return 1.

**Return type:** NUMBER

## Syntax

```
<variable> = <dateTimeValue>.getWeekOfYear([start_day]);
```

OR

```
<variable> = getWeekOfYear(<dateTimeValue>, [start_day]);
```

| Parameter | Data type | Description |
|-----------|-----------|-------------|
| `<variable>` | NUMBER | Variable that will contain the returned week number. |
| `<dateTimeValue>` | DATE-TIME | The date-time value used to determine the week number. If time is not specified, 00:00:00 is assumed. Runtime errors occur if: the 2-digit date exceeds the number of days in the month; an incorrect month value is specified with 3 or more characters. Returns null if: month value is less than 3 characters; hour, minute, or second values exceed 2 digits; date value exceeds 2 digits; year value has more than 4 digits. |
| `[start_day]` (optional) | TEXT | The day considered as the first day of the week. Defaults to "Sunday" if omitted. |

## Examples

```deluge
currentDate = '7-Feb-2021';
weekNumber = currentDate.getWeekOfYear(); // returns 7 considering "Sunday" as first day of the week

// The following example is applicable only to services other than Zoho Creator
currentDate = '7-Feb-2021';
weekNumber = currentDate.getWeekOfYear("Monday"); // returns 6 considering "Monday" as first day of the week
```
