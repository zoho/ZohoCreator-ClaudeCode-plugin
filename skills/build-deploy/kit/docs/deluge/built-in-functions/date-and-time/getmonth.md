# getMonth()

The **getMonth()** function extracts the numerical value of the month from a given date-time value and returns it as a number. It can also be called using the alias **month()**.

**Return type:** NUMBER

## Syntax

```deluge
<variable> = <dateTimeValue>.getMonth();
```

OR

```deluge
<variable> = getMonth(<dateTimeValue>);
```

OR

```deluge
<variable> = <dateTimeValue>.month();
```

OR

```deluge
<variable> = month(<dateTimeValue>);
```

| Parameter | Data type | Description |
|-----------|-----------|-------------|
| `<variable>` | NUMBER | Variable which will contain the returned month number. |
| `<dateTimeValue>` | DATE-TIME | The date-time value from which the month's numerical value will be returned. Runtime errors occur if: the specified 2-digit date value exceeds the number of days in that month; an incorrect month value is specified in 3 or more characters. Returns null if: the month value is specified in less than 3 characters; hour, minute, or second values exceed two digits; the date value exceeds two digits; the year value has more than 4 digits. |

## Examples

```deluge
currentDate = '08-Jan-2019';  
monthNumber = currentDate.getMonth();       // returns 1
```
