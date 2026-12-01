# addMinutes

The **addMinutes** function adds a specified number of minutes to a given date-time or time value and returns the updated value. The time data type is supported only in Zoho Creator.

**Return type:** DATE-TIME (for date-time input) / TIME (for time input)

## Syntax

```
<variable> = <dateTimeValue / timeValue>.addMinutes(<numberOfMins>);
```

OR

```
<variable> = addMinutes(<dateTimeValue / timeValue>, <numberOfMins>);
```

| Parameter | Data type | Description |
|-----------|-----------|-------------|
| `<variable>` | DATE-TIME / TIME | Variable to store the resulting date-time or time value. |
| `<dateTimeValue>` | DATE-TIME | The date-time value to which minutes will be added. If time is omitted, defaults to 00:00:00. Hour values ≥ 24 reset to 00:00:00. Minutes ≥ 60 reset mm:ss to 00:00. Seconds ≥ 60 reset ss to 00. Runtime errors occur if: hour, minute, or second values exceed two digits; date exceeds days in month; invalid month; year has more than 4 digits. |
| `<timeValue>` | TIME | The time value to which minutes will be added. Supported only in Zoho Creator. Formats: **hh:mm:ss a** (12-hour) or **HH:mm:ss** (24-hour). Runtime errors occur if: time format is invalid; time values fall outside 24-hour range; operations result in values outside 24-hour range. |
| `<numberOfMins>` | NUMBER | Number of minutes to add. Negative values subtract minutes. |

## Examples

### Date-Time Examples

```
currentDate = '01-Jan-2019';
info currentDate.addMinutes(1); // Returns '01-Jan-2019 00:01:00'
```

```
currentDate = '01-Jan-2019 23:59:10';
info currentDate.addMinutes(2); // Returns '02-Jan-2019 00:01:10'
```

### Time Examples (Zoho Creator only)

```
// Adding minutes resulting in a time outside 24-hour range throws an error
timeValue = '00:00:00';
info timeValue.addMinutes(-4); // Error: "Invalid Operation. Value outside 24 hour range"
```

```
currentTime = '13:15:10';
info currentTime.addMinutes(1);  // Returns '13:16:10'
```
