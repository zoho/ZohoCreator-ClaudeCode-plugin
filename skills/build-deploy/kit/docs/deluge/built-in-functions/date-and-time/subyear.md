# subYear()

The **subYear()** function subtracts a specified number of years from a given date-time value and returns the resulting date-time. The returned value is formatted according to the Application Settings.

**Return type:** DATE-TIME

## Syntax

```
<variable> = <dateTimeValue>.subYear(<numberOfYears>);
```

OR

```
<variable> = subYear(<dateTimeValue>, <numberOfYears>);
```

| Parameter | Data type | Description |
|-----------|-----------|-------------|
| `<variable>` | DATE-TIME | Variable which will contain the returned date-time value. |
| `<dateTimeValue>` | DATE-TIME | The date-time value from which the specified number of years will be subtracted. If no time is specified, 00:00:00 is assumed. If the hour value is 24 or more, time resets to 00:00:00. If minutes are 60 or more, mm:ss resets to 00:00. If seconds are 60 or more, ss resets to 00. Runtime errors occur if: hour, minute, or second values exceed two digits; the date exceeds the number of days in the month; an incorrect month value is specified; the year value has more than 4 digits. |
| `<numberOfYears>` | NUMBER | The number of years to subtract. A negative number adds years instead. |

## Examples

```deluge
currentDate = '01-Jan-2019';
newDate = currentDate.subYear(1);  // returns '01-Jan-2018 00:00:00'
```
