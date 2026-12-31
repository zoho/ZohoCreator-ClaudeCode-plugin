# daysBetween

The **daysBetween** function calculates the number of days between two given dates and returns the difference as a number.

**Return type:** NUMBER

## Syntax

```deluge
<variable> = <startDateValue>.daysBetween(<endDateValue>);
```

OR

```deluge
<variable> = daysBetween(<startDateValue>, <endDateValue>);
```

| Parameter | Data type | Description |
|-----------|-----------|-------------|
| `<variable>` | NUMBER | Variable that will contain the number of days between the given start and end dates. |
| `<startDateValue>` | DATE-TIME | The starting date. Runtime errors occur if: hour, minute, or second values exceed two digits; the date exceeds the number of days in the specified month; an incorrect month value is specified; the year value has more than 4 digits. |
| `<endDateValue>` | DATE-TIME | The ending date. |

## Examples

```deluge
startDate = '1-Jan-2019';
endDate = '31-Dec-2019';
numberOfDays = daysBetween(startDate, endDate); // returns 364

newStartDate = '1-Jan-2020';
newEndDate = '31-Dec-2020';
numOfDays = daysBetween(newStartDate, newEndDate); // returns 365
```
