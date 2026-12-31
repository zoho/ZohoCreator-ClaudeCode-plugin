# totalMonths()

The **totalMonths()** function calculates the number of months between two given date-time values using the actual number of days in each month. The time component is ignored.

**Return type:** NUMBER

## Syntax

```deluge
<variable> = <startDateTimeValue>.totalMonths(<endDateTimeValue>);
```

OR

```deluge
<variable> = totalMonths(<startDateTimeValue>, <endDateTimeValue>);
```

| Parameter | Data type | Description |
|-----------|-----------|-------------|
| `<variable>` | NUMBER | Variable to store the result. |
| `<startDateTimeValue>` | DATE-TIME | The starting date-time value. |
| `<endDateTimeValue>` | DATE-TIME | The ending date-time value. |

## Examples

```deluge
startDate = '31-Dec-1989'; 
endDate = '01-Jan-1990'; 
newEndDate = '01-Feb-1990'; 

numberOfMonths = totalMonths(startDate, endDate);          // returns 0
numOfMonths = totalMonths(startDate, newEndDate);          // returns 1

startDate = '01-Feb-2020'; 
endDate = '01-Mar-2020'; 

info totalMonths(startDate, endDate);                       // returns 1
```
