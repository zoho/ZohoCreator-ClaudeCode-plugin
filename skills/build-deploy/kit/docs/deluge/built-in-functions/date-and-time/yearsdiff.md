# yearsDiff()

The **yearsDiff()** function calculates the number of years between two given date-time values using the actual number of days per year.
**Return type:** NUMBER

## Syntax

```deluge
<variable> = <startDateTimeValue>.yearsDiff(<endDateTimeValue>);
```

OR

```deluge
<variable> = yearsDiff(<startDateTimeValue>, <endDateTimeValue>);
```

| Parameter | Data type | Description |
|-----------|-----------|-------------|
| `<variable>` | NUMBER | Variable that will contain the returned number. |
| `<startDateTimeValue>` | DATE-TIME | The starting date-time value. In Zoho Creator, this must be a date-time value. In other services, text is also accepted. Runtime errors occur if: the date exceeds the number of days in the specified month; an incorrect month value is specified; the year value has more than 4 digits. |
| `<endDateTimeValue>` | DATE-TIME | The ending date-time value. In Zoho Creator, this must be a date-time value. In other services, text is also accepted. |

## Examples

```deluge
startDate = '1-Jan-2019';
endDate = '31-Dec-2019';
newStartDate = '1-Jan-2019';
newEndDate = '1-Jan-2020';

numberOfYears = yearsDiff(startDate, endDate);        // returns 0
numOfYears = yearsDiff(newStartDate, newEndDate);     // returns 1
```
