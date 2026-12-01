# monthsBetween()

The **monthsBetween()** function calculates the number of months between two given date-time values. It treats each month as exactly 30 days. The time component is ignored when calculating the difference.

**Return type:** NUMBER

## Syntax

```deluge
<variable> = <startDateTimeValue>.monthsBetween(<endDateTimeValue>);
```

OR

```deluge
<variable> = monthsBetween(<startDateTimeValue>, <endDateTimeValue>);
```

| Parameter | Data type | Description |
|-----------|-----------|-------------|
| `<variable>` | NUMBER | Variable to store the returned number of months. |
| `<startDateTimeValue>` | DATE-TIME | The starting date-time value. Runtime errors occur if: hour, minute, or second values exceed two digits; the date value exceeds the number of days in the specified month; an invalid month value is provided; the year value contains more than four digits. |
| `<endDateTimeValue>` | DATE-TIME | The ending date-time value. |

## Examples

```deluge
startDate = '31-Dec-1989';
endDate = '01-Jan-1990';
newEndDate = '01-Feb-1990';

numberOfMonths = monthsBetween(startDate, endDate);      // returns 0
numOfMonths = monthsBetween(startDate, newEndDate);      // returns 1

startDate = '01-Feb-2020';
endDate = '01-Mar-2020';

info monthsBetween(startDate, endDate);                   // returns 0
```
