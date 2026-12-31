# monthsDiff()

The **monthsDiff()** function calculates the number of months between two given date-time values using the actual number of days in each month. The time component is ignored when calculating the difference.

**Return type:** NUMBER

## Syntax

```deluge
<variable> = <startDateTimeValue>.monthsDiff(<endDateTimeValue>);
```

OR

```deluge
<variable> = monthsDiff(<startDateTimeValue>, <endDateTimeValue>);
```

| Parameter | Data type | Description |
|-----------|-----------|-------------|
| `<variable>` | NUMBER | Variable that will contain the returned number of months. |
| `<startDateTimeValue>` | DATE-TIME | The starting date-time value. In Zoho Creator, this must be a date-time value. In other services, it can be text or date-time. |
| `<endDateTimeValue>` | DATE-TIME | The ending date-time value. In Zoho Creator, this must be a date-time value. In other services, it can be text or date-time. |

## Examples

```deluge
startDate = '31-Dec-1989';
endDate = '01-Jan-1990';
newEndDate = '01-Feb-1990';

numberOfMonths = monthsDiff(startDate, endDate);          // returns 0
numOfMonths = monthsDiff(startDate, newEndDate);          // returns 1
```

```deluge
startDate = '01-Feb-2020';
endDate = '01-Mar-2020';

info monthsDiff(startDate, endDate);                       // returns 1
```
