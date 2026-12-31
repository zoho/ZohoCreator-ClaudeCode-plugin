# getDayOfWeek

The **getDayOfWeek** function returns a number representing the day of the week for a given date-time value. Numbering starts at 1 for Sunday and ends at 7 for Saturday. It can also be called using the alias **weekday()**.

**Return type:** NUMBER

## Syntax

```deluge
<variable> = <dateTimeValue>.getDayOfWeek();
```

OR

```deluge
<variable> = getDayOfWeek(<dateTimeValue>);
```

OR

```deluge
<variable> = <dateTimeValue>.weekday();
```

OR

```deluge
<variable> = weekday(<dateTimeValue>);
```

| Parameter | Data type | Description |
|-----------|-----------|-------------|
| `<variable>` | NUMBER | Variable that will contain the returned number (1 = Sunday, 2 = Monday, ..., 7 = Saturday). |
| `<dateTimeValue>` | DATE-TIME | The date-time value used to determine the day of the week. The time portion is ignored. Runtime errors occur if: the specified 2-digit date exceeds the number of days in the month; an incorrect month value is specified with 3 or more characters. Returns null if: the month value is specified with fewer than 3 characters; hour, minute, or second values are specified with more than 2 digits; the date value is specified with more than 2 digits; the year value has more than 4 digits. |

## Examples

```deluge
currentDate = '15-Mar-2019';  
dayNumber = currentDate.getDayOfWeek();  // returns 6 (meaning Friday)
```
