# getDay()

The **getDay()** function extracts the day (date) component from a given date-time value and returns it as a number. The time portion is ignored. It can also be called using the alias **day()**.

**Return type:** NUMBER

## Syntax

```
<variable> = <dateTimeValue>.getDay();
```

OR

```
<variable> = getDay(<dateTimeValue>);
```

OR

```
<variable> = <dateTimeValue>.day();
```

OR

```
<variable> = day(<dateTimeValue>);
```

| Parameter | Data type | Description |
|-----------|-----------|-------------|
| `<variable>` | NUMBER | Variable which will contain the returned day number. |
| `<dateTimeValue>` | DATE-TIME | The date-time value from which the day value will be extracted. The time portion is ignored. Runtime errors occur if: the specified 2-digit date value exceeds the number of days in that month; an incorrect month value is specified with 3 or more characters. Returns null if: the month value is specified with fewer than 3 characters; hour, minute, or second values are specified with more than 2 digits; the date value is specified with more than 2 digits; the year value has more than 4 digits. |

## Examples

```deluge
currentDate = '08-Jan-2019';  
date = currentDate.getDay();  // returns 8
```
