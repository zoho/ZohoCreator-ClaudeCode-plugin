# totalYears()

The **totalYears()** function calculates the number of complete years between two given date-time values, accounting for leap years. Unlike **yearsBetween()**, which treats a year as exactly 365 days, **totalYears()** uses the actual number of days per year — for example, if the start date is 02-Jan-2020 and the end date is 01-Jan-2021, **yearsBetween()** returns 1 (365-day assumption), while **totalYears()** returns 0 (2020 is a leap year with 366 days).

**Return type:** NUMBER

## Syntax

```deluge
<variable> = <startDateTimeValue>.totalYears(<endDateTimeValue>);
```

OR

```deluge
<variable> = totalYears(<startDateTimeValue>, <endDateTimeValue>);
```

| Parameter | Data type | Description |
|-----------|-----------|-------------|
| `<variable>` | NUMBER | Variable to store the returned number of years. |
| `<startDateTimeValue>` | DATE-TIME | The starting date-time value. Runtime errors occur if: the date exceeds the number of days in the specified month; an incorrect month value is specified; the year value has more than 4 digits. |
| `<endDateTimeValue>` | DATE-TIME | The ending date-time value. |

## Examples

```deluge
startDate = '1-Jan-2019';
endDate = '31-Dec-2019';
newStartDate = '1-Jan-2019';
newEndDate = '1-Jan-2020';

numberOfYears = totalYears(startDate, endDate);      // returns 0
numOfYears = totalYears(newStartDate, newEndDate);  // returns 1
```
