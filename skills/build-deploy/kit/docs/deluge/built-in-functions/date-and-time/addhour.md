# addHour

The **addHour** function adds a specified number of hours to a given date-time or time value and returns the updated value. The time data type is supported only in Zoho Creator.

**Return type:** DATE-TIME (for date-time input) / TIME (for time input)

## Syntax

```
<variable> = <dateTimeValue / timeValue>.addHour(<numberOfHours>);
```

OR

```
<variable> = addHour(<dateTimeValue / timeValue>, <numberOfHours>);
```

| Parameter | Data type | Description |
|-----------|-----------|-------------|
| `<variable>` | DATE-TIME / TIME | Variable to store the resulting date-time or time value. |
| `<dateTimeValue>` | DATE-TIME | The date-time value to which hours will be added. If time is omitted, defaults to 00:00:00. If hour ≥ 24, resets to 00:00:00. Minutes or seconds ≥ 60 reset to 00. Runtime errors occur if: hour, minute, or second values exceed two digits; date exceeds days in month; invalid month; year has more than 4 digits. |
| `<timeValue>` | TIME | The time value to which hours will be added. Supported only in Zoho Creator. Formats: **hh:mm:ss a** (12-hour) and **HH:mm:ss** (24-hour). Runtime errors occur if: time format is invalid; time values fall outside 24-hour range; operations result in values outside 24-hour range. |
| `<numberOfHours>` | NUMBER | Number of hours to add. Negative values subtract hours. |

## Examples

### Date-Time Examples

```deluge
currentDate = '01-Jan-2019';
info currentDate.addHour(1); // Returns '01-Jan-2019 01:00:00'
```

```deluge
currentDate = '01-Jan-2019 23:15:10';
info currentDate.addHour(2); // Returns '02-Jan-2019 01:15:10'
```

### Time Examples (Only for Zoho Creator)

```deluge
// Adding hours beyond 24-hour range throws an error
timeValue = '10:00:00 PM';
info timeValue.addHour(4); // Error: "Invalid Operation. Value outside 24 hour range"
```

```deluge
currentTime = '13:15:10';
info currentTime.addHour(1);  // Returns '14:15:10'
```
