# subSeconds

The **subSeconds** function subtracts a specified number of seconds from a given date-time or time value and returns the resulting value. The time data type is supported only in Zoho Creator.

**Return type:** DATE-TIME (for date-time input) / TIME (for time input)

## Syntax

```
<variable> = <dateTimeValue / timeValue>.subSeconds(<numberOfSecs>);
```

OR

```
<variable> = subSeconds(<dateTimeValue / timeValue>, <numberOfSecs>);
```

| Parameter | Data type | Description |
|-----------|-----------|-------------|
| `<variable>` | DATE-TIME / TIME | Variable to store the resulting date-time or time value. |
| `<dateTimeValue>` | DATE-TIME | The date-time value from which seconds will be subtracted. If time is omitted, defaults to 00:00:00. Hour values ≥ 24 reset to 00:00:00. Minutes or seconds ≥ 60 reset to 00. Runtime errors occur if: hour, minute, or second values exceed two digits; date exceeds days in the month; invalid month value; year has more than 4 digits. |
| `<timeValue>` | TIME | The time value from which seconds will be subtracted. Supported only in Zoho Creator. Formats: **hh:mm:ss a** (12-hour) and **HH:mm:ss** (24-hour). Runtime errors occur if: seconds or minutes parts are missing; time values fall outside the 24-hour range; operations result in values outside the 24-hour range. |
| `<numberOfSecs>` | NUMBER | Number of seconds to subtract. Negative values add seconds instead. |

## Examples

### Date-Time Examples

```
currentDate = '02-Jan-2019';
info currentDate.subSeconds(70); // Returns '01-Jan-2019 23:58:50'
```

```
currentDate = '01-Jan-2019 23:15:10';
info currentDate.subSeconds(2); // Returns '01-Jan-2019 23:15:08'
```

### Time Examples (Only for Zoho Creator)

```
timeValue = '10:00:00 PM';
info timeValue.subSeconds(4); // Returns '09:59:56 PM'
```

```
currentTime = '13:15:10';
info currentTime.subSeconds(1000);  // Returns '12:58:30'
```
