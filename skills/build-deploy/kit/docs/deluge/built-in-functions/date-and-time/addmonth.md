# addMonth()

The **addMonth()** function adds a specified number of months to a given date-time value and returns the resulting date-time. The returned value is formatted according to the Application Settings.

**Return type:** DATE-TIME

## Syntax

```
<variable> = <dateTimeValue>.addMonth(<numberOfMonths>);
```

OR

```
<variable> = addMonth(<dateTimeValue>, <numberOfMonths>);
```

| Parameter | Data type | Description |
|-----------|-----------|-------------|
| `<variable>` | DATE-TIME | Variable which will contain the returned date-time value. |
| `<dateTimeValue>` | DATE-TIME | The date-time value to which the specified number of months will be added. If no time is specified, 00:00:00 is assumed. If the hour value is 24 or more, time resets to 00:00:00. If minutes are 60 or more, mm:ss resets to 00:00. If seconds are 60 or more, ss resets to 00. Runtime errors occur if: hour, minute, or second values exceed two digits; the date exceeds the number of days in the month; an incorrect month value is specified; the year has more than 4 digits. |
| `<numberOfMonths>` | NUMBER | The number of months to add. A negative number subtracts months. |

## Examples

```deluge
currentDate = '01-Jan-2019';
currentDateTime = '01-Jan-2019 15:00:00';

newDate = currentDate.addMonth(11);          // returns '01-Dec-2019 00:00:00'
newDateTime = currentDateTime.addMonth(13); // returns '01-Feb-2020 15:00:00'
```
