# workday()

The **workday()** function adds a specified number of business days to a given date-time value and returns the resulting date. The time component is not considered. The returned date is formatted according to the Application Settings. In Zoho Creator, the input must be a date-time value; in other services, text is also accepted.

**Return type:** DATE-TIME

## Syntax

```
<variable> = <dateTimeValue>.workday(<numberOfBusinessDays>, [<weekends>], [<holidays>]);
```

OR

```
<variable> = workday(<dateTimeValue>, <numberOfBusinessDays>, [<weekends>], [<holidays>]);
```

| Parameter | Data type | Description |
|-----------|-----------|-------------|
| `<variable>` | DATE-TIME | Variable which will contain the returned date value. |
| `<dateTimeValue>` | DATE-TIME | The date-time value to which business days will be added. The time component is not considered. Runtime errors occur if: hour, minute, or second values exceed two digits; the date exceeds the number of days in that month; an incorrect month value is specified; the year has more than 4 digits. |
| `<numberOfBusinessDays>` | NUMBER | The number of business days to add. A negative number returns the original date-time value unchanged. |
| `<weekends>` (optional) | COLLECTION (OF TEXT) | List of weekend days to consider. Default: {"Saturday", "Sunday"}. |
| `<holidays>` (optional) | COLLECTION (OF DATES) | List of holidays to consider. If not provided, any non-weekend day is treated as a working day. |

## Examples

```
currentDate = '15-Mar-2019';
newDate = currentDate.workday(1); // returns '18-Mar-2019'
```

```
newDate = zoho.currentdate.workday(5, {"Sunday"}, {'25-May-2020'});           
// assuming the current date is 23-May-2020, this returns '30-May-2020'
```
