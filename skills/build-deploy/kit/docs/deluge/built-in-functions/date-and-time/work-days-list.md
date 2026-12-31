# workDaysList

The **workDaysList** function returns a collection of workdays between two specified dates. Weekends and holidays can be customized. If the end date is earlier than the start date, an empty collection is returned. In Zoho Creator, both date parameters must be date-time values; in other services, text values are also accepted.

**Return type:** COLLECTION

## Syntax

```
<variable> = <start_date>.workDaysList(<end_date>, <weekends_list>, <holiday_list>);
```

| Parameter | Data type | Description |
|-----------|-----------|-------------|
| `<variable>` | COLLECTION | Variable to store the collection of workdays. |
| `<start_date>` | DATE-TIME / TEXT | The starting date from which to calculate workdays. |
| `<end_date>` | DATE-TIME / TEXT | The ending date until which to calculate workdays. Must be greater than or equal to `<start_date>`. |
| `<weekends_list>` (optional) | COLLECTION | List of weekend days to exclude. Defaults to {"Saturday", "Sunday"}. |
| `<holiday_list>` (optional) | COLLECTION | List of holidays to exclude. If omitted, only weekends are excluded. |

## Examples

```
start_date = "1-Jan-2020";
end_date = "6-Jan-2020";
work_days = start_date.workDaysList(end_date, {"Saturday", "Sunday"}, {"02-Jan-2020", "03-Jan-2020"});
// work_days contains: Wed Jan 01 00:00:00 PST 2020, Mon Jan 06 00:00:00 PST 2020, Tue Jan 07 00:00:00 PST 2020
```
