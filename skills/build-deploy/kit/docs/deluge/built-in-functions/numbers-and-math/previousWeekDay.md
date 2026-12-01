# previousWeekDay()

The **previousWeekDay()** function returns the date of the previous week that falls on a specified day, based on a given input date. This function helps retrieve the date of the last occurrence of a particular weekday before the input date, including weekends.

**Return type:** TEXT

## Syntax

```
<variable> = <inputDate>.previousWeekDay(<inputDay>);
```

OR

```
<variable> = previousWeekDay(<inputDate>, <inputDay>);
```

| Parameter    | Data type | Description                                                                                                                                                                              |
|--------------|-----------|------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------|
| `<variable>` | DATE-TIME | Variable which will contain the returned date.                                                                                                                                           |
| `<inputDate>`| DATE-TIME | The input start date.                                                                                                                                                                    |
| `<inputDay>` | TEXT      | The day of the week for which the previous date is required. Allowed values: Sunday, Monday, Tuesday, Wednesday, Thursday, Friday, Saturday. <br>**Note:** This function is not limited to business days; it can return any day including weekends. |

## Example

```deluge
info zoho.currentdate.previousWeekDay("Monday"); 
// Considering current date is 21-Jul-2021 (Wednesday), it returns 19-Jul-2021 (Monday)

inputDate = '21-Jul-2021'; // Is a Wednesday
info inputDate.previousWeekDay("Wednesday"); 
// Returns 14-Jul-2021 (previous Wednesday)
```
