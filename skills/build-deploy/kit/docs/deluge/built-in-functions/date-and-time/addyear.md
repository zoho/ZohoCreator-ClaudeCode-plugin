# addYear()

The **addYear()** function adds a specified number of years to a given date-time value and returns the resulting date-time. The returned value follows the date-time format set in the Application Settings.

**Return type:** DATE-TIME

## Syntax

```
<variable> = <dateTimeValue>.addYear(<numberOfYears>);
```

OR

```
<variable> = addYear(<dateTimeValue>, <numberOfYears>);
```

| Parameter | Data type | Description |
|-----------|-----------|-------------|
| `<variable>` | DATE-TIME | Variable that will contain the returned date-time value. |
| `<dateTimeValue>` | DATE-TIME | The date-time value to which the specified number of years will be added. If no time is specified, 00:00:00 is assumed. If the hour value is 24 or more, time resets to 00:00:00. If minutes are 60 or more, mm:ss resets to 00:00. If seconds are 60 or more, ss resets to 00. Runtime errors occur if: hour, minute, or second values exceed two digits; the date exceeds the days in the month; the month is invalid; the year has more than 4 digits. |
| `<numberOfYears>` | NUMBER | The number of years to add. Negative numbers subtract years. |

## Examples

```deluge
currentDate = '01-Jan-2019';
currentDateTime = '01-Jan-2019 15:00:00';

newDate = currentDate.addYear(100);          // returns '01-Jan-2119 00:00:00'
newDateTime = currentDateTime.addYear(10);  // returns '01-Jan-2029 15:00:00'
```
