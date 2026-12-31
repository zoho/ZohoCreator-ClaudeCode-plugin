# nextWeekDay()

The **nextWeekDay()** function returns the next immediate date after a given input date that falls on a specified day of the week. 

**Return type:** TEXT

## Syntax

```
<variable> = <inputDate>.nextWeekDay(<inputDay>);
```

OR

```
<variable> = nextWeekDay(<inputDate>, <inputDay>);
```

| Parameter   | Data type | Description                                                                                                                                                                    |
|-------------|-----------|--------------------------------------------------------------------------------------------------------------------------------------------------------------------------------|
| <variable>  | DATE-TIME | Variable that will contain the returned date.                                                                                                                                  |
| <inputDate> | DATE-TIME | The input start date.                                                                                                                                                          |
| <inputDay>  | TEXT      | The day of the week for which the next date is required. Allowed values: Sunday, Monday, Tuesday, Wednesday, Thursday, Friday, Saturday. <br>**Note:** This function is not limited to business days; it can return any day including weekends. |

## Example

```deluge
info zoho.currentdate.nextWeekDay("Monday"); 
// If current date is 20-Jul-2021 (Tuesday), it returns 26-Jul-2021 (Monday)

inputDate = '20-Jul-2021'; // Tuesday
info inputDate.nextWeekDay("Tuesday"); 
// Returns 27-Jul-2021 (next Tuesday)
```
