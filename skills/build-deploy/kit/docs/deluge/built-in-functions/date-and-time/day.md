# day()

The **day()** function extracts the day component from a given date-time value and returns it as a number. It is an alias for [getDay()](getday.md).

**Return type:** NUMBER

## Syntax

```deluge
<variable> = <dateTimeValue>.day();
```

OR

```deluge
<variable> = day(<dateTimeValue>);
```

OR

```deluge
<variable> = <dateTimeValue>.getDay();
```

OR

```deluge
<variable> = getDay(<dateTimeValue>);
```

| Parameter | Data type | Description |
|-----------|-----------|-------------|
| `<variable>` | NUMBER | Variable which will contain the returned day number. |
| `<dateTimeValue>` | DATE-TIME | The date-time value from which the day value will be returned. Runtime errors occur if: the specified 2-digit date value exceeds the number of days in that month; an incorrect month value is specified in 3 or more characters. Returns null if: the month value is specified in less than 3 characters; hour, minute, or second values are specified with more than 2 digits; the date value is specified with more than 2 digits; the year value has more than 4 digits. |

## Examples

```deluge
currentDate = '01-Jan-2019';  
date = currentDate.day();            // returns 1
```
