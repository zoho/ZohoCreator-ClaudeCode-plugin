# subHour

The **subHour** function subtracts a specified number of hours from a given date-time or time value and returns the adjusted value. The time data type is supported only in Zoho Creator.

**Return type:** DATE-TIME (for date-time input) / TIME (for time input)

## Syntax

```
<variable> = <dateTimeValue / timeValue>.subHour(<numberOfHours>);
```

OR

```
<variable> = subHour(<dateTimeValue / timeValue>, <numberOfHours>);
```

| Parameter | Data type | Description |
|-----------|-----------|-------------|
| `<variable>` | DATE-TIME / TIME | Variable to store the resulting date-time or time value. |
| `<dateTimeValue>` | DATE-TIME | The date-time value from which hours will be subtracted. If time is omitted, defaults to 00:00:00. If hour ≥ 24, resets to 00:00:00. Minutes ≥ 60 reset mm:ss to 00:00; seconds ≥ 60 reset ss to 00. Runtime errors occur if: hour, minute, or second values exceed two digits; date exceeds days in the month; invalid month; year has more than 4 digits. |
| `<timeValue>` | TIME | The time value from which hours will be subtracted. Supported only in Zoho Creator. Formats: **hh:mm:ss a** (12-hour) and **HH:mm:ss** (24-hour). Runtime errors occur if: time values omit seconds or minutes and seconds; time values fall outside 24-hour range; operations result in values outside 24-hour range. |
| `<numberOfHours>` | NUMBER | Number of hours to subtract. Negative values add hours instead. |

## Examples

### Date-Time Examples

```
currentDate = '02-Jan-2019';
info currentDate.subHour(1); // Returns '01-Jan-2019 23:00:00'
```

```
currentDate = '01-Jan-2019 23:15:10';
info currentDate.subHour(2); // Returns '01-Jan-2019 21:15:10'
```

### Time Examples (Only for Zoho Creator)

```
timeValue = '10:00:00 PM';
info timeValue.subHour(4); // Returns '06:00:00 PM'
```

```
currentTime = '13:15:10';
info currentTime.subHour(1);  // Returns '12:15:10'
```
