# hoursBetween

The **hoursBetween** function calculates the number of whole hours between two date-time values. Minutes and seconds are not considered. If the start date-time is later than the end date-time, the result is negative.

**Return type:** NUMBER

## Syntax

```
<variable> = <startDateTimeValue>.hoursBetween(<endDateTimeValue>);
```

OR

```
<variable> = hoursBetween(<startDateTimeValue>, <endDateTimeValue>);
```

| Parameter | Data type | Description |
|-----------|-----------|-------------|
| `<variable>` | NUMBER | The number of hours between the specified start and end date-time values. |
| `<startDateTimeValue>` | DATE-TIME | The starting date-time value. Runtime errors occur if: the date value exceeds the number of days in the specified month; an invalid month value is specified; an invalid year value is specified. |
| `<endDateTimeValue>` | DATE-TIME | The ending date-time value. |

## Examples

```
start_time = '18-Dec-2019 09:00:00'; 
end_time = '19-Dec-2019 10:00:00'; 
total_hours = hoursBetween(start_time, end_time); 
// The value of total_hours is 25
```

```
// Minutes and seconds are not considered; returns whole hours only
start_time = '18-Dec-2019 07:00:00'; 
end_time = '18-Dec-2019 08:59:59'; 
total_hours = hoursBetween(start_time, end_time); 
// The value of total_hours is 1
```
