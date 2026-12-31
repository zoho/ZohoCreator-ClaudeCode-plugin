# addBusinessDay()

The **addBusinessDay()** function adds a specified number of business days to a given date-time value and returns the resulting date-time. Business days are Monday through Friday by default, regardless of holidays. The returned date-time value is formatted according to the Application Settings.

**Return type:** DATE-TIME

## Syntax

```
<variable> = <dateTimeValue>.addBusinessDay(<numberOfBusinessDays>, [<weekends>], [<holidays>]);
```

OR

```
<variable> = addBusinessDay(<dateTimeValue>, <numberOfBusinessDays>, [<weekends>], [<holidays>]);
```

| Parameter | Data type | Description |
|-----------|-----------|-------------|
| `<variable>` | DATE-TIME | Variable to store the returned date-time value. |
| `<dateTimeValue>` | DATE-TIME | The date-time value to which business days will be added. If time is omitted, defaults to 00:00:00. Invalid date-time values cause runtime errors. In Zoho Creator, this must be a date-time value; in other services, it can be text or date-time. |
| `<numberOfBusinessDays>` | NUMBER | Number of business days to add. Negative values return the original date-time value unchanged. |
| `<weekends>` (optional) | COLLECTION (OF TEXT) | List of weekend days to consider. Defaults to {"Saturday", "Sunday"}. |
| `<holidays>` (optional) | COLLECTION (OF DATES) | List of holidays to consider as non-working days. If omitted, all non-weekend days are working days. |

## Examples

```deluge
currentDate = '15-Mar-2019';              // Friday
newDate = currentDate.addBusinessDay(1); // returns '18-Mar-2019' (Monday)
```

```deluge
newDate = zoho.currentdate.addBusinessDay(5, {"Sunday"}, {'25-May-2020'});
// Assuming current date is 23-May-2020, returns '30-May-2020'
```
