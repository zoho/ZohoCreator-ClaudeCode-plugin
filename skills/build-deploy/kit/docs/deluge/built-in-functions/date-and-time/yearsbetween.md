# yearsBetween()

The **yearsBetween()** function calculates the number of years between two given date-time values, treating a year as exactly 365 days.

**Return type:** NUMBER

## Syntax

```deluge
<variable> = <startDateTimeValue>.yearsBetween(<endDateTimeValue>);
```

OR

```deluge
<variable> = yearsBetween(<startDateTimeValue>, <endDateTimeValue>);
```

| Parameter | Data type | Description |
|-----------|-----------|-------------|
| `<variable>` | NUMBER | Variable to store the returned number of years. |
| `<startDateTimeValue>` | DATE-TIME | The starting date-time value. Runtime errors occur if: hour, minute, or second values exceed two digits; the date exceeds the number of days in the specified month; an incorrect month value is specified; the year value has more than 4 digits. |
| `<endDateTimeValue>` | DATE-TIME | The ending date-time value. |

## Examples

```deluge
startDate = '1-Jan-2019';
endDate = '31-Dec-2019';
newStartDate = '1-Jan-2020';
newEndDate = '31-Dec-2020';

numberOfYears = yearsBetween(startDate, endDate);        // returns 0
numOfYears = yearsBetween(newStartDate, newEndDate);     // returns 1
```
