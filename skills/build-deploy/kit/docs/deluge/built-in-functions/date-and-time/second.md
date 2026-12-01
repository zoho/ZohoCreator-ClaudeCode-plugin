# second

The **second** function extracts the seconds component from a given date-time or time value and returns it as a number. It is an alias for [getSeconds()](getseconds.md). The time data type is supported only in Zoho Creator. The **second()** alias for time values is not available.

**Return type:** NUMBER

## Syntax

```deluge
<variable> = <dateTimeValue / timeValue>.second();
```

OR

```deluge
<variable> = second(<dateTimeValue / timeValue>);
```

OR

```deluge
<variable> = <dateTimeValue / timeValue>.getSeconds();
```

OR

```deluge
<variable> = getSeconds(<dateTimeValue / timeValue>);
```

| Parameter | Data type | Description |
|-----------|-----------|-------------|
| `<variable>` | NUMBER | Variable that will contain the returned seconds value. |
| `<dateTimeValue>` | DATE-TIME | The date-time value from which the seconds component will be obtained. If no time is specified, 00:00:00 is assumed. If the hour value is 24 or more, the date-time resets to 00:00:00. If minutes or seconds are 60 or more, they reset to 00. Runtime errors occur if: hour, minute, or second values exceed two digits; date exceeds the number of days in the month; incorrect month value; year has more than 4 digits. |
| `<timeValue>` | TIME | The time value from which the seconds component will be obtained. Supported only in Zoho Creator. Formats: `hh:mm:ss a` (12-hour) and `HH:mm:ss` (24-hour). Runtime errors occur if: time values skip the seconds part or both minutes and seconds; time values fall outside the 24-hour range; operations on TIME values result in values outside the 24-hour range. |

## Examples

### Date-Time Examples

```deluge
currentDate = '01-Jan-2019';
info currentDate.getSeconds(); // Returns 0
```

```deluge
currentDate = '01-Jan-2019 23:15:10';
info currentDate.second(); // Returns 10
```

### Time Examples (Only for Zoho Creator)

```deluge
timeValue = '10:00:00 PM';
info timeValue.getSeconds(); // Returns 0
```

```deluge
currentTime = '13:15:10';
info currentTime.getSeconds();  // Returns 10
```
