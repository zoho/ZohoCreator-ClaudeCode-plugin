# eomonth()

The **eomonth()** function adds a specified number of months to a given date-time value and returns the last date of the resulting month. The time component is ignored. In Zoho Creator, the returned value is formatted according to the Application Settings.

**Return type:** DATE-TIME

## Syntax

```
<variable> = <dateTimeValue>.eomonth(<numberOfMonths>);
```

OR

```
<variable> = eomonth(<dateTimeValue>, <numberOfMonths>);
```

| Parameter | Data type | Description |
|-----------|-----------|-------------|
| `<variable>` | DATE-TIME | Variable which will contain the returned date-time value. |
| `<dateTimeValue>` | DATE-TIME | The date-time value to which the specified number of months will be added. Returns the last date of the resulting month. The time component is ignored. Runtime errors occur if: the date value exceeds the number of days in that month; an incorrect month value is specified; hour, minute, or second values exceed two digits; the year value has more than four digits. |
| `<numberOfMonths>` | NUMBER | The number of months to add. A negative number subtracts months. |

## Examples

```deluge
currentDate = '01-Jan-2019';
newDate = currentDate.eomonth(1);    // returns '28-Feb-2019'
```
