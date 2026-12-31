# subMinutes

The **subMinutes** function subtracts a specified number of minutes from a given date-time or time value and returns the resulting value. The time data type is supported only in Zoho Creator.

**Return type:** DATE-TIME (for date-time input) / TIME (for time input)

## Syntax

```deluge
<variable> = <dateTimeValue / timeValue>.subMinutes(<numberOfMins>);
```

OR

```deluge
<variable> = subMinutes(<dateTimeValue / timeValue>, <numberOfMins>);
```

| Parameter | Data type | Description |
|-----------|-----------|-------------|
| `<variable>` | DATE-TIME / TIME | Variable to store the resulting date-time or time value. |
| `<dateTimeValue>` | DATE-TIME | The date-time value from which minutes will be subtracted. If time is omitted, defaults to 00:00:00. Hour values ≥ 24 reset to 00:00:00. Minutes or seconds ≥ 60 reset to 00. Runtime errors occur if: hour, minute, or second values exceed two digits; date exceeds days in the month; invalid month value; year has more than 4 digits. |
| `<timeValue>` | TIME | The time value from which minutes will be subtracted. Supported only in Zoho Creator. Formats: **hh:mm:ss a** (12-hour) and **HH:mm:ss** (24-hour). Runtime errors occur if: time values skip seconds or minutes parts; time values fall outside the 24-hour range; operations result in time outside 24-hour range. |
| `<numberOfMins>` | NUMBER | Number of minutes to subtract. Negative values add minutes instead. |

## Examples

### Date-Time Examples

```deluge
currentDate = '02-Jan-2019';
info currentDate.subMinutes(1); // Returns '01-Jan-2019 23:59:00'
```

```deluge
currentDate = '01-Jan-2019 23:59:10';
info currentDate.subMinutes(2); // Returns '01-Jan-2019 23:57:10'
```

### Time Examples (Zoho Creator only)

```deluge
timeValue = '00:00:00';
info timeValue.subMinutes(-4); // Returns '00:04:00'
```

```deluge
currentTime = '13:15:10';
info currentTime.subMinutes(1);  // Returns '13:14:10'
```
