# toDate

The **toDate** function converts an expression containing a date-time value into a date format as specified in the application settings. 
**Return type:** DATE-TIME

## Syntax

```
<variable> = <expression>.toDate(<dateTimeMapping>);
```

OR

```
<variable> = toDate(<expression>, <dateTimeMapping>);
```

| Parameter              | Data type                  | Description                                                                                                                                                                                                                             |
|------------------------|----------------------------|-----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------|
| `<variable>`           | DATE-TIME                  | Variable that will contain the returned date value.                                                                                                                                                                                     |
| `<expression>`         | TEXT / NUMBER / DATE-TIME  | The expression containing a valid date-time value. When NUMBER: 1 represents 31-Dec-1969, and every increase/decrease of 1000 adds/subtracts 1 second. The `dateTimeMapping` parameter is ignored for NUMBER. When DATE-TIME, additional parameters are ignored. A runtime error occurs if month or day values are invalid. |
| `<dateTimeMapping>` (optional) | TEXT               | Specifies the format of the date-time components in the expression when it is TEXT. Use date-time literals separated by the same delimiters as in the expression. For numeric months, use "M" or "MM". For textual months, use "MMM" or more Ms. |

### Applicable Date Component Literals

| Literal | Date and Time Component  |
|---------|--------------------------|
| y       | Year                     |
| M       | Month of the year        |
| d       | Day of the month         |

## Examples

```
dateTimeString = "01,11,2019 1:30:00 pm"; 
info toDate(dateTimeString, "MM,d,yyyy"); 
// "MM,d,yyyy" denotes the components in the expression:
// MM = 01 (January), d = 11, yyyy = 2019
// Assuming the application date format is dd-MMM-yyyy, the returned value is 11-Jan-2019
```
