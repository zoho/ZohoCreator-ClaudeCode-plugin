# timeBetween

The **timeBetween** function calculates the time difference between two given date-time values and returns it as a text string. The result is formatted as **HH:mm:ss** (if only hours, **HH:**; if hours and minutes, **HH:mm:**). If the difference exceeds one day, it is converted into total elapsed hours (e.g., 1 day and 10 hours is returned as 34 hours). The end time must be greater than the start time. This function is not supported for time fields.

**Return type:** TEXT

## Syntax

```
<variable> = <start_time>.timeBetween(<end_time>);
```

| Parameter | Data type | Description |
|-----------|-----------|-------------|
| `<variable>` | TEXT | Variable to store the time difference as text. |
| `<start_time>` | DATE-TIME / TEXT | The starting time. Hour (HH) must be 0–23; Minute (mm) must be 0–59; Second (ss) must be 0–59 — values outside these ranges default to 0. |
| `<end_time>` | DATE-TIME / TEXT | The ending time. Must be greater than `<start_time>`. |

## Examples

```deluge
start = "6-Jan-2020 10:10:12";
end = "7-Jan-2020 11:20:12";
difference = start.timeBetween(end); // difference is assigned the value '25:10:2'
```

**Note:** In Zoho Creator, both parameters must be date-time values. In other Zoho services, text values are also accepted.
