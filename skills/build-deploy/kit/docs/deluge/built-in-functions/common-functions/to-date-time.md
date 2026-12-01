# toDateTime

The **toDateTime** function converts an expression containing a date-time value into the date format specified in the application settings.

**Return type:** DATE-TIME

## Syntax

```
<variable> = <expression>.toDateTime(<dateTimeMapping>);
```

| Parameter              | Data type                  | Description                                                                                                                                                                                                                             |
|------------------------|----------------------------|-----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------|
| `<variable>`           | DATE-TIME                  | Variable that will contain the returned date-time value.                                                                                                                                                                                |
| `<expression>`         | TEXT / NUMBER / DATE-TIME  | The expression containing a valid date-time value. When NUMBER: 1 corresponds to 31-Dec-1969, and every increase or decrease of 1000 adds or subtracts 1 second. The `dateTimeMapping` parameter is ignored for NUMBER. When DATE-TIME, additional parameters are ignored. A runtime error occurs if month or day values are invalid. |
| `<dateTimeMapping>` (optional) | TEXT               | Specifies the format of the date-time components in the expression when it is TEXT. Use date-time literals separated by the same delimiters as in the expression. For numeric months, use "M" or "MM". For textual months, use "MMM" or more "M"s. |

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

```
currentTime = "01-11-2019 13:30:00"; // Assuming application date-time format is dd-MMM-yyyy.
formatted_date = toDateTime(currentTime, "MM-d-yy"); // formatted_date is assigned '11-Jan-2019 13:30:00'
```
