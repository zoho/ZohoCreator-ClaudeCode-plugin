# subWeek()

The **subWeek()** function subtracts a specified number of weeks from a given date-time value and returns the resulting date-time. The returned value is formatted according to the Application Settings.

**Return type:** DATE-TIME

## Syntax

```
<variable> = <dateTimeValue>.subWeek(<numberOfWeeks>);
```

OR

```
<variable> = subWeek(<dateTimeValue>, <numberOfWeeks>);
```

| Parameter | Data type | Description |
|-----------|-----------|-------------|
| `<variable>` | DATE-TIME | Variable that will contain the returned date-time value. |
| `<dateTimeValue>` | DATE-TIME | The date-time value from which the specified number of weeks will be subtracted. If no time is specified, 00:00:00 is assumed. If the hour value is 24 or more, time resets to 00:00:00. If minutes or seconds exceed their normal ranges, they reset to 00. Runtime errors occur if: hour, minute, or second values exceed two digits; the date exceeds the days in the month; the month is invalid; the year has more than 4 digits. |
| `<numberOfWeeks>` | NUMBER | The number of weeks to subtract. A negative number adds weeks instead. |

## Examples

```deluge
currentDate = '01-May-2019';
newDate = currentDate.subWeek(4);       // returns '03-Apr-2019 00:00:00'
```
