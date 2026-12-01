# getDayOfYear

The **getDayOfYear** function returns the day number within the year for a given date-time value. It outputs a number from 1 to 365 for regular years and 1 to 366 for leap years.

**Return type:** NUMBER

## Syntax

```
<variable> = <dateTimeValue>.getDayOfYear();
```

| Parameter | Data type | Description |
|-----------|-----------|-------------|
| `<variable>` | NUMBER | Variable that will contain the returned day number of the year. |
| `<dateTimeValue>` | DATE-TIME | The date-time value used to calculate the day number. If time is omitted, 00:00:00 is assumed. Runtime errors occur if: the specified 2-digit date exceeds the number of days in the month; an incorrect month value is specified with 3 or more characters. Returns null if: the month value is specified with fewer than 3 characters; hour, minute, or second values exceed two digits; the date value is specified with more than 2 digits; the year value has more than 4 digits. |

## Examples

```deluge
currentDate = '31-Dec-2020';
dayNumber = currentDate.getDayOfYear();  // returns 366
```
