# subDay()

The **subDay()** function subtracts a specified number of days from a given date-time value and returns the resulting date-time. The returned value is formatted according to the Application Settings.

**Return type:** DATE-TIME

## Syntax

```
<variable> = <dateTimeValue>.subDay(<numberOfDays>);
```

OR

```
<variable> = subDay(<dateTimeValue>, <numberOfDays>);
```

| Parameter | Data type | Description |
|-----------|-----------|-------------|
| `<variable>` | DATE-TIME | Variable which will contain the returned date-time value. |
| `<dateTimeValue>` | DATE-TIME | The date-time value from which the specified number of days will be subtracted. If no time is specified, 00:00:00 is assumed. If the hour value is 24 or more, time resets to 00:00:00. If minutes are 60 or more, mm:ss resets to 00:00. If seconds are 60 or more, ss resets to 00. Runtime errors occur if: hour, minute, or second values exceed two digits; the date exceeds the number of days in the month; an invalid month is specified; the year has more than 4 digits. |
| `<numberOfDays>` | NUMBER | The number of days to subtract. A negative number adds days instead. |

## Examples

```
currentDate = '01-Jan-2019';
newDate = currentDate.subDay(1);          // returns '31-Dec-2018 00:00:00'
```
