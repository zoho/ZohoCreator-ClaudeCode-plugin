# workDaysBetween

The **workDaysBetween** function calculates the number of workdays between two specified dates. The start date is excluded from the count. If the end date is earlier than the start date, the result is negative. Weekends and holidays can be customized.

**Return type:** NUMBER

## Syntax

```
<variable> = <start_date>.workDaysBetween(<end_date>, <weekends_list>, <holiday_list>);
```

| Parameter | Data type | Description |
|-----------|-----------|-------------|
| `<variable>` | NUMBER | Variable to store the number of workdays between the two dates. |
| `<start_date>` | DATE-TIME / TEXT | The date after which workdays are counted. |
| `<end_date>` | DATE-TIME / TEXT | The date until which workdays are counted. Returns a negative value if earlier than `<start_date>`. |
| `<weekends_list>` (optional) | COLLECTION | List of weekend days to exclude. Defaults to {"Saturday", "Sunday"}. |
| `<holiday_list>` (optional) | COLLECTION | List of holidays to exclude. If omitted, only weekends are excluded. |

## Examples

```
start_date = '1-Jan-2020';
end_date = '6-Jan-2020';
num_work_days = start_date.workDaysBetween(end_date, {"Saturday", "Sunday"}, {'02-Jan-2020', '03-Jan-2020'});
// num_work_days is assigned the value 1
```
