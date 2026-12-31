# unixEpoch

The **unixEpoch** function returns the number of milliseconds elapsed since 00:00:00 UTC on 1 January 1970 for a given date-time text value. The input must be in text format; otherwise a runtime error occurs. If the function cannot recognize the date-time value, it returns the original text. Leap seconds are not included in the calculation. Time zone conversion is applied based on the provided time zone — if none or an invalid time zone is given, GMT is used by default.

**Return type:** NUMBER

## Syntax

```
<variable> = <dateText>.unixEpoch([<timeZone>]);
```

| Parameter | Data type | Description |
|-----------|-----------|-------------|
| `<variable>` | NUMBER | Variable to store the returned Unix epoch time in milliseconds. |
| `<dateText>` | TEXT | Date-time expression in text format to be converted. |
| `<timeZone>` (optional) | TEXT | Time zone for the calculation, specified using the TZ database name. Defaults to GMT if omitted or invalid. |

## Applicable Date-Time Literals

| Letter | Date and Time Component |
|--------|------------------------|
| G | Era designator |
| y | Calendar year (e.g., y = 2019, yy = 19, yyy = 2019) |
| Y | Week year (e.g., Y = 2019, YY = 19, YYY = 2019) |
| M | Month in year (M = 1, MM = 01, MMM = January) |
| w | Week in year |
| W | Week in month |
| D | Day in year |
| d | Day in month |
| F | Day of week in month |
| E | Day name in week (E = Tue, EEEE = Tuesday) |
| u | Day number of week |
| a | am/pm marker |
| H | Hour in day (0–23) |
| k | Hour in day (1–24) |
| K | Hour in am/pm (0–11) |
| h | Hour in am/pm (1–12) |
| m | Minute in hour |
| s | Second in minute |
| S | Millisecond |
| z | General time zone |
| Z | RFC time zone |
| X | ISO 8601 time zone |

## Examples

```deluge
currentDate = "03-Feb-2020 03:48:12";
indiaTime  =  currentDate.unixEpoch("Asia/Calcutta"); // 1580681892000
gmtMinus8  =  currentDate.unixEpoch("GMT-8");        // 1580730492000
default    =  currentDate.unixEpoch();                // 1580730492000 (uses application timezone or GMT)
utcPlus8   =  currentDate.unixEpoch("UTC+8");         // 1580701692000
gmt        =  currentDate.unixEpoch("GMT");            // 1580701692000
indiaGMT   =  currentDate.unixEpoch("GMT+5:30");       // 1580681892000
est        =  currentDate.unixEpoch("EST");             // 1580719692000
sst        =  currentDate.unixEpoch("SST");             // 1580662092000
invalidTZ  =  currentDate.unixEpoch("Hello");           // Invalid timezone, defaults to GMT: 1580701692000
invalidType = '03-Feb-2020 03:48:12'.unixEpoch("GMT");  // Run-time error (input not a variable)
```
