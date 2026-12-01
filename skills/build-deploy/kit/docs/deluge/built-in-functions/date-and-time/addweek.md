# addWeek()

The **addWeek()** function adds a specified number of weeks to a given date-time value and returns the resulting date-time. The returned value is formatted according to the Application Settings.

**Return type:** DATE-TIME

## Syntax

```
<variable> = <dateTimeValue>.addWeek(<numberOfWeeks>);
```

OR

```
<variable> = addWeek(<dateTimeValue>, <numberOfWeeks>);
```

| Parameter | Data type | Description |
|-----------|-----------|-------------|
| `<variable>` | DATE-TIME | Variable which will contain the returned date-time value. |
| `<dateTimeValue>` | DATE-TIME | The date-time value to which the specified number of weeks will be added. If no time is specified, 00:00:00 is assumed. If the hour value is 24 or more, time resets to 00:00:00. If minutes are 60 or more, mm:ss resets to 00:00. If seconds are 60 or more, ss resets to 00. Runtime errors occur if: hour, minute, or second values exceed two digits; the date value exceeds the number of days in that month; the year value has more than 4 digits. |
| `<numberOfWeeks>` | NUMBER | The number of weeks to add. A negative number subtracts weeks. |

## Examples

```deluge
currentDate = '01-Jan-2019';  
currentDateTime = '01-Jan-2019 15:00:00';  

newDate = currentDate.addWeek(10);          // returns '12-Mar-2019 00:00:00'  
newDateTime = currentDateTime.addWeek(55); // returns '21-Jan-2020 15:00:00'  
```
