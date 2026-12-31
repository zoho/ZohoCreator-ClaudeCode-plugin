# addSeconds

The **addSeconds** function adds a specified number of seconds to a given date-time or time value and returns the updated value. The time data type is supported only in Zoho Creator.

**Return type:** DATE-TIME (for date-time input) / TIME (for time input)

## Syntax

```
<variable> = <dateTimeValue / timeValue>.addSeconds(<numberOfSecs>);
```

OR

```
<variable> = addSeconds(<dateTimeValue / timeValue>, <numberOfSecs>);
```


| Parameter | Data type | Description |
|-----------|-----------|-------------|
| `<variable>` | DATE-TIME / TIME | Variable to store the resulting date-time or time value. |
| `<dateTimeValue>` | DATE-TIME | The date-time value to which seconds will be added. If time is omitted, defaults to 00:00:00. Hour values ≥ 24 reset to 00:00:00. Minutes or seconds ≥ 60 reset to 00. Runtime errors occur if: hour, minute, or second values exceed two digits; date exceeds days in the month; invalid month; year has more than 4 digits. |
| `<timeValue>` | TIME | The time value to which seconds will be added. Supported only in Zoho Creator. Formats: **hh:mm:ss a** (12-hour) and **HH:mm:ss** (24-hour). Runtime errors occur if: time format is invalid or missing seconds; time values fall outside 24-hour range; operations result in values outside 24-hour range. |
| `<numberOfSecs>` | NUMBER | Number of seconds to add. Negative values subtract seconds. |

## Examples

### Date-Time Examples

```
currentDate = '01-Jan-2019';
info currentDate.addSeconds(70); // Returns '01-Jan-2019 00:01:10'
```

```
currentDate = '01-Jan-2019 23:15:10';
info currentDate.addSeconds(2); // Returns '01-Jan-2019 23:15:12'
```

### Time Examples (Only for Zoho Creator)

```
timeValue = '10:00:00 PM';
info timeValue.addSeconds(4); // Returns '10:00:04 PM'
```

```
currentTime = '13:15:10';
info currentTime.addSeconds(1000);  // Returns '13:31:50'
```
