# getHour

The **getHour** function extracts the hour component from a given date-time or time value and returns it as a number. The time data type is supported only in Zoho Creator. The **hour()** alias for time values is not available.

**Return type:** NUMBER

## Syntax

```deluge
<variable> = <dateTimeValue / timeValue>.getHour();
```

OR

```deluge
<variable> = getHour(<dateTimeValue / timeValue>);
```

OR

```deluge
<variable> = <dateTimeValue / timeValue>.hour();
```

OR

```deluge
<variable> = hour(<dateTimeValue / timeValue>);
```

| Parameter | Data type | Description |
|-----------|-----------|-------------|
| `<variable>` | NUMBER | Variable that will contain the returned hour value. |
| `<dateTimeValue>` | DATE-TIME | The date-time value from which the hour component will be obtained. If no time is specified, 00:00:00 is assumed. If the hour value is 24 or more, the date-time resets to 00:00:00. If minutes or seconds are 60 or more, they reset to 00. Runtime errors occur if: hour, minute, or second values exceed two digits; the date exceeds the number of days in the month; an incorrect month value is specified; the year has more than 4 digits. |
| `<timeValue>` | TIME | The time value from which the hour component will be obtained. Supported only in Zoho Creator. Formats: `hh:mm:ss a` (12-hour) and `HH:mm:ss` (24-hour). Runtime errors occur if: time values skip seconds or minutes and seconds parts; time values fall outside the 24-hour range; operations on TIME values result in values outside the 24-hour range. |

## Examples

### Date-Time Examples

```deluge
currentDate = '01-Jan-2019';
info currentDate.getHour(); // Returns 0
```

```deluge
currentDate = '01-Jan-2019 23:15:10';
info currentDate.hour(); // Returns 23
```

### Time Examples (Only for Zoho Creator)

```deluge
timeValue = '10:00:00 PM';
info timeValue.getHour(); // Returns 10
```

```deluge
currentTime = '13:15:10';
info currentTime.getHour();  // Returns 13
```
