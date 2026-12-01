# addBusinessHour

The **addBusinessHour** function adds or subtracts a specified number of business hours to or from a given date-time value. It supports customization of weekends, holidays, and business hours to accurately calculate the resulting date-time based on your organization's working schedule.

**Return type:** DATE-TIME

## Syntax

```
<variable> = <dateTimeValue>.addBusinessHour(<no_of_hours>, <weekends_list>, <holiday_list>, <business_hours>);
```

| Parameter | Data type | Description |
|-----------|-----------|-------------|
| `<variable>` | DATE-TIME | Variable which will contain the returned date-time value. |
| `<dateTimeValue>` | DATE-TIME / TEXT | The date-time value to which business hours will be added or subtracted. |
| `<no_of_hours>` | NUMBER / DECIMAL | The number of business hours to add or subtract. To subtract, supply a negative value (e.g., -1). To add or subtract business minutes, supply a decimal value (e.g., 0.1 for 6 minutes). |
| `<weekends_list>` (optional) | COLLECTION (OF TEXT) | The list of weekend days to consider. Default: {"Saturday", "Sunday"} |
| `<holidays_list>` (optional) | COLLECTION (OF DATES) | The list of holidays to consider. If not provided, any non-weekend day is treated as a working day. |
| `<business_hours>` (optional) | COLLECTION | The business hours to consider. Format: {"start":\<start_hour\>, "end":\<end_hour\>}. Default: 9 AM (9) to 5 PM (17) in 24-hour format. |

## Examples

```
meeting_time = "1-Jan-2020 16:00:00".addBusinessHour(2, {"Saturday", "Sunday"}, {'2-Jan-2020','3-Jan-2020'}, {"start":"10","end":"17"});
// meeting_time gets the value '06-Jan-2020 11:00:00' assigned to it.
```
