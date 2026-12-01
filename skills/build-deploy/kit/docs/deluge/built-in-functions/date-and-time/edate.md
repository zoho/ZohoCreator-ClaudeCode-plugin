# edate()

The **edate()** function adds a specified number of months to a given date-time value and returns the resulting date. The time component of the input is ignored, and the output date is formatted according to the Application Settings.

**Return type:** DATE-TIME

## Syntax

```
<variable> = <dateTimeValue>.edate(<numberOfMonths>);
```

OR

```
<variable> = edate(<dateTimeValue>, <numberOfMonths>);
```

| Parameter | Data type | Description |
|-----------|-----------|-------------|
| `<variable>` | DATE-TIME | Variable that will contain the returned date-time value. |
| `<dateTimeValue>` | DATE-TIME | The date-time value to which the specified number of months will be added. The time component is ignored. Runtime errors occur if: the date exceeds the number of days in the resulting month; an invalid month value is specified; hour, minute, or second values exceed two digits; the year value has more than four digits. |
| `<numberOfMonths>` | NUMBER | Number of months to add. Negative values subtract months. |

## Examples

```deluge
currentDate = '01-Jan-2019';
currentDateTime = '01-Jan-2019 15:00:00';

newDate = currentDate.edate(11);          // returns '01-Dec-2019'
newDateTime = currentDateTime.edate(13); // returns '01-Feb-2020'
```
