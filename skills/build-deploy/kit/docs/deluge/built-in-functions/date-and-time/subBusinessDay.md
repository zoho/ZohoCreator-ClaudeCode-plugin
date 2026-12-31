# subBusinessDay()

The **subBusinessDay()** function subtracts a specified number of business days from a given date-time value. Business days are Monday through Friday by default, regardless of holidays. The returned date-time value is formatted according to the Application Settings.

**Return type:** DATE-TIME

## Syntax

```deluge
<variable> = <dateTimeValue>.subBusinessDay(<numberOfBusinessDays>, [<weekends>], [<holidays>]);
```

OR

```deluge
<variable> = subBusinessDay(<dateTimeValue>, <numberOfBusinessDays>, [<weekends>], [<holidays>]);
```

| Parameter | Data type | Description |
|-----------|-----------|-------------|
| `<variable>` | DATE-TIME | Variable to store the returned date-time value. |
| `<dateTimeValue>` | DATE-TIME | The date-time value from which business days will be subtracted. If time is omitted, defaults to 00:00:00. Runtime errors occur for invalid date-time formats or values. |
| `<numberOfBusinessDays>` | NUMBER | Number of business days to subtract. Negative values return the original date-time value unchanged. Maximum allowed is 365. |
| `<weekends>` (optional) | COLLECTION (OF TEXT) | List of weekend days to consider. Defaults to {"Saturday", "Sunday"} if not specified. |
| `<holidays>` (optional) | COLLECTION (OF DATES) | List of holidays to consider as non-business days. If omitted, only weekends are excluded. |

## Examples

```deluge
info '21-Jul-2021'.subBusinessDay(5, {"Sunday"}, {'20-Jul-2021', '19-Jul-2021'}); 
// Returns 13-Jul-2021

info '21-Jul-2021'.subBusinessDay(5); 
// Returns 14-Jul-2021 considering Saturday and Sunday as weekends

info zoho.currentdate.subBusinessDay(5, {"Sunday"}, {'20-Jul-2021', '19-Jul-2021'}); 
// Assuming current date is 21-Jul-2021, returns 13-Jul-2021

info zoho.currenttime.subBusinessDay(5, {"Sunday"}, {'20-Jul-2021', '19-Jul-2021'}); 
// Assuming current date is 21-Jul-2021, returns 13-Jul-2021
```
