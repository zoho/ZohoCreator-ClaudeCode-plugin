# days360()

The **days360()** function calculates the number of days between two given date-time values based on a 360-day year (each month standardized to 30 days).

**Return type:** NUMBER

## Syntax

```deluge
<variable> = <startDateTimeValue>.days360(<endDateTimeValue>);
```

OR

```deluge
<variable> = days360(<startDateTimeValue>, <endDateTimeValue>);
```

| Parameter | Data type | Description |
|-----------|-----------|-------------|
| `<variable>` | NUMBER | Variable to store the returned number of days. |
| `<startDateTimeValue>` | DATE-TIME | The starting date-time value. Runtime errors occur if: hour, minute, or second values exceed two digits; the date exceeds the number of days in the specified month; an incorrect month value is specified; the year value has more than 4 digits. |
| `<endDateTimeValue>` | DATE-TIME | The ending date-time value. |

## Examples

```deluge
startDate = '31-Dec-1989';
endDate = '01-Jan-1990';
numberOfDays = days360(startDate, endDate);  // returns 1
```
