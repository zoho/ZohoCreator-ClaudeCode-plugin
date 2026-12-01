# toTime

The **toTime** function converts an expression representing a date-time value into date-time format, adjusted to the time zone specified in the application settings. It accepts an optional **dateTimeMapping** to specify the format of the input expression and an optional **timeZone** to indicate which time zone the input value is in.

**Note:**
- The **dateTimeMapping** parameter specifies which parts of the expression correspond to which date-time components (applies when expression is TEXT).
- The **timeZone** parameter denotes the time zone in which the given date-time value falls. If unrecognized, GMT is used.

**Return type:** DATE-TIME

## Syntax

```
<variable> = <expression>.toTime(<dateTimeMapping>, <timeZone>);
```

| Parameter              | Data type              | Description                                                                                                                                                                                                                                                 |
|------------------------|------------------------|-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------|
| `<variable>`           | DATE-TIME              | Variable that will contain the formatted date-time value.                                                                                                                                                                                                   |
| `<expression>`         | TEXT / NUMBER / DATE-TIME | The expression containing a valid date-time value. If NUMBER: 1 represents 31-Dec-1969; every increase of 1000 adds 1 second; decrease subtracts 1 second. The **dateTimeMapping** parameter is ignored. If DATE-TIME: additional parameters are ignored. A runtime error occurs if month or day values are invalid. |
| `<dateTimeMapping>` (optional) | DATE-TIME      | Format specifying how the date-time value is represented in the expression (applies when expression is TEXT). Use date-time literals separated by the same delimiters as in the expression. For numeric months, use "M" or "MM"; for textual months, use "MMM" or more Ms. |
| `<timeZone>` (optional) | TEXT                  | Time zone in which the given date-time value is interpreted (applies when expression is TEXT). Must match the TZ database name (e.g., "Europe/Moscow"). If unrecognized, GMT is used.                                                                       |

### Applicable Date-Time Literals

| Literal | Date and Time Component  |
|---------|--------------------------|
| y       | Year                     |
| M       | Month in year            |
| d       | Day in month             |
| a       | am/pm marker             |
| H       | Hour in day (0-23)       |
| h       | Hour in am/pm (1-12)     |
| m       | Minute in hour           |
| s       | Second in minute         |

## Examples

```deluge
// Assuming the date-time format set in application settings is dd-MMM-yyyy
// and the time zone set in application settings is Indian Standard Time (2 hours and 30 minutes ahead of Moscow)
dateTimeString = "01,11,19 1:30:00 pm"; 
info toTime(dateTimeString, "MM,d,yyyy hh:mm:ss a", "Europe/Moscow"); // returns 11-Jan-0019 16:00:00
```
