# subMonth()

The **subMonth()** function subtracts a specified number of months from a given date-time value and returns the resulting date-time. The returned value is formatted according to the Application Settings. This function treats subtraction purely in terms of calendar months — for example, subtracting 1 month from 01-Jan-2019 gives 01-Dec-2018, and from 01-Feb-2019 gives 01-Jan-2019, regardless of the number of days in each month.

**Return type:** DATE-TIME

## Syntax

```deluge
<variable> = <dateTimeValue>.subMonth(<numberOfMonths>);
```

OR

```deluge
<variable> = subMonth(<dateTimeValue>, <numberOfMonths>);
```

| Parameter | Data type | Description |
|-----------|-----------|-------------|
| `<variable>` | DATE-TIME | Variable which will contain the returned date-time value. |
| `<dateTimeValue>` | DATE-TIME | The date-time value from which the specified number of months will be subtracted. If no time is specified, 00:00:00 is assumed. If the hour value is 24 or more, time resets to 00:00:00. If minutes are 60 or more, mm:ss resets to 00:00. If seconds are 60 or more, ss resets to 00. Runtime errors occur if: hour, minute, or second values exceed two digits; the date exceeds the number of days in the month; an invalid month is specified; the year has more than 4 digits. |
| `<numberOfMonths>` | NUMBER | The number of months to subtract. A negative number adds months instead. |

## Examples

```deluge
currentDate = '01-Jan-2019';
newDate = currentDate.subMonth(1);         // returns '01-Dec-2018 00:00:00'
```
