# toStartOfWeek()

The **toStartOfWeek()** function returns the date-time corresponding to the start of the week for a given date-time value. Sunday is considered the first day of the week. The time component is reset to 00:00:00. In Zoho Creator, the result is formatted according to the Application Settings.

**Return type:** DATE-TIME

## Syntax

```deluge
<variable> = <dateTimeValue>.toStartOfWeek();
```

OR

```deluge
<variable> = toStartOfWeek(<dateTimeValue>);
```

| Parameter | Data type | Description |
|-----------|-----------|-------------|
| `<variable>` | DATE-TIME | Variable that will contain the returned date-time value. |
| `<dateTimeValue>` | DATE-TIME | The date-time value for which the start of the week is calculated. The time component is ignored. Runtime errors occur if: the specified 2-digit date exceeds the number of days in that month; an incorrect month value is specified with 3 or more characters. Returns null if: month value is specified in less than 3 characters; hour, minute, or second values exceed two digits; date value exceeds two digits; year value has more than 4 digits. |

## Examples

```deluge
currentDate = "15-Mar-2019 15:00:00";
startDate = currentDate.toStartOfWeek();  // returns "10-Mar-2019 00:00:00"
```
