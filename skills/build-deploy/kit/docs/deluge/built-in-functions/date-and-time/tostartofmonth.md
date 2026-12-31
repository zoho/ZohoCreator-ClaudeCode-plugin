# toStartOfMonth()

The **toStartOfMonth()** function returns the first date of the month for a given date-time value. The time component is ignored. In Zoho Creator, the result is formatted according to the Application Settings.

**Return type:** DATE-TIME

## Syntax

```
<variable> = <dateTimeValue>.toStartOfMonth();
```

OR

```
<variable> = toStartOfMonth(<dateTimeValue>);
```

| Parameter | Data type | Description |
|-----------|-----------|-------------|
| `<variable>` | DATE-TIME | Variable that will contain the returned date-time value. |
| `<dateTimeValue>` | DATE-TIME | The date-time value for which the starting date of the month is returned. The time component is ignored. Runtime errors occur if: the specified 2-digit date exceeds the number of days in that month; an incorrect month value is specified with 3 or more characters. Returns null if: month value is specified in less than 3 characters; hour, minute, or second values exceed two digits; date value exceeds two digits; year value has more than 4 digits. |

## Examples

```deluge
currentDate = '15-Mar-2019 15:00:00';  
startDate = currentDate.toStartOfMonth();  // returns '01-Mar-2019 00:00:00'
```
