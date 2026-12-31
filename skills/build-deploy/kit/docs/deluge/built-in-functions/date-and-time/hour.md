# hour

The **hour** function extracts the hour component from a given date-time or time value and returns it as a number. It is an alias for [getHour()](gethour.md). The time data type is supported only in Zoho Creator. The **hour()** alias for time values is not available.

**Return type:** NUMBER

## Syntax

```deluge
<variable> = <dateTimeValue / timeValue>.hour();
```

OR

```deluge
<variable> = hour(<dateTimeValue / timeValue>);
```

OR

```deluge
<variable> = <dateTimeValue / timeValue>.getHour();
```

OR

```deluge
<variable> = getHour(<dateTimeValue / timeValue>);
```

| Parameter | Data type | Description |
|-----------|-----------|-------------|
| `<variable>` | NUMBER | Variable which will contain the returned hours value. |
| `<dateTimeValue>` | DATE-TIME | The date-time value from which the hours component will be obtained. If no time is specified, 00:00:00 is assumed. If the hour value is 24 or more, it resets to 00:00:00. Minutes or seconds ≥ 60 reset to 00. Runtime errors occur if: hour, minute, or second values exceed two digits; date exceeds days in the month; invalid month value; year has more than 4 digits. |
| `<timeValue>` | TIME | The time value from which the hours component will be obtained. Supported only in Zoho Creator. Formats: **hh:mm:ss a** (12-hour) or **HH:mm:ss** (24-hour). Runtime errors occur if: time values skip seconds or minutes and seconds parts; time values fall outside the 24-hour range; operations result in values outside the 24-hour range. |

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
