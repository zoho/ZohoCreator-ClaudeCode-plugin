# getYear()

The **getYear()** function extracts the year component from a given date-time value and returns it as a number. The time portion is ignored. It can also be called using the alias **year()**.

**Return type:** NUMBER

## Syntax

```deluge
<variable> = <dateTimeValue>.getYear();
```

OR

```deluge
<variable> = getYear(<dateTimeValue>);
```

OR

```deluge
<variable> = <dateTimeValue>.year();
```

OR

```deluge
<variable> = year(<dateTimeValue>);
```

| Parameter | Data type | Description |
|-----------|-----------|-------------|
| `<variable>` | NUMBER | Variable which will contain the returned year number. |
| `<dateTimeValue>` | DATE-TIME | The date-time value from which the year will be returned. The time portion is not considered. Runtime errors occur if: the specified 2-digit date value exceeds the number of days in that month; an incorrect month value is specified in 3 or more characters. Returns null if: the month value is specified in less than 3 characters; hour, minute, or second values exceed two digits; the date value exceeds two digits; the year value has more than 4 digits. |

## Examples

```deluge
currentDate = '01-Jan-2019';  
year = currentDate.getYear();          // returns 2019
```
