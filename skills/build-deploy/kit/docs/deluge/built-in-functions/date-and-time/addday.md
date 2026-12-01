# addDay()

The **addDay()** function adds a specified number of days to a given date-time value and returns the resulting date-time. If the input date-time does not include a time, the default time of 00:00:00 is assumed. The returned value is formatted according to the Application Settings.

**Return type:** DATE-TIME

## Syntax

```
<variable> = <dateTimeValue>.addDay(<numberOfDays>);
```

OR

```
<variable> = addDay(<dateTimeValue>, <numberOfDays>);
```

| Parameter | Data type | Description |
|-----------|-----------|-------------|
| `<variable>` | DATE-TIME | Variable that will contain the returned date-time value. |
| `<dateTimeValue>` | DATE-TIME | The date-time value to which the specified number of days will be added. If no time is specified, 00:00:00 is assumed. If the hour value is 24 or more, time resets to 00:00:00. If minutes are 60 or more, mm:ss resets to 00:00. If seconds are 60 or more, ss resets to 00. Runtime errors occur if: hour, minute, or second values exceed two digits; the date exceeds the number of days in the month; or an invalid month is specified. |
| `<numberOfDays>` | NUMBER | The number of days to add. Negative values subtract days. |

## Examples

```deluge
currentDate = '01-Jan-2019';
currentDateTime = '01-Jan-2019 15:00:00';

newDate = currentDate.addDay(11);          // returns '12-Jan-2019 00:00:00'
newDateTime = currentDateTime.addDay(40); // returns '10-Feb-2019 15:00:00'
```
