# minute

The **minute** function extracts the minute component from a given date-time or time value and returns it as a number. It is an alias for [getMinutes()](getminutes.md). The time data type is supported only in Zoho Creator. The **minute()** alias for time values is not available.

**Return type:** NUMBER

## Syntax

```deluge
<variable> = <dateTimeValue / timeValue>.minute();
```

OR

```deluge
<variable> = minute(<dateTimeValue / timeValue>);
```

OR

```deluge
<variable> = <dateTimeValue / timeValue>.getMinutes();
```

OR

```deluge
<variable> = getMinutes(<dateTimeValue / timeValue>);
```

| Parameter | Data type | Description |
|-----------|-----------|-------------|
| `<variable>` | NUMBER | Variable which will contain the returned minutes value. |
| `<dateTimeValue>` | DATE-TIME | The date-time value from which the minutes component will be obtained. If no time is specified, 00:00:00 is assumed. If the hour value is 24 or more, the date-time resets to 00:00:00. If minutes or seconds are 60 or more, they reset to 00. Runtime errors occur if: hour, minute, or second values exceed two digits; date exceeds days in the month; invalid month value; year has more than 4 digits. |
| `<timeValue>` | TIME | The time value from which the minutes component will be obtained. Supported only in Zoho Creator. Formats: **hh:mm:ss a** (12-hour) or **HH:mm:ss** (24-hour). Runtime errors occur if: time values skip seconds or minutes and seconds parts; time values fall outside the 24-hour range; operations result in time outside 24-hour range. |

## Examples

### Date-Time Examples

```deluge
currentDate = '01-Jan-2019';
info currentDate.getMinutes(); // Returns 0
```

```deluge
currentDate = '01-Jan-2019 23:15:10';
info currentDate.minute(); // Returns 15
```

### Time Examples (Only for Zoho Creator)

```deluge
timeValue = '10:00:00 PM';
info timeValue.getMinutes(); // Returns 0
```

```deluge
currentTime = '13:15:10';
info currentTime.getMinutes();  // Returns 15
```
