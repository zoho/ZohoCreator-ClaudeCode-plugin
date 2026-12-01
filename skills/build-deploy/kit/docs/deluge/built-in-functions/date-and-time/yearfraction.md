# yearFraction

The **yearFraction** function calculates the fraction of a year between two date values by dividing the number of days between them by 365. The time component is considered if provided; if not specified, 00:00:00 is assumed. If the start date is later than the end date, the result is negative.

**Return type:** DECIMAL

## Syntax

```
<variable> = <date1>.yearFraction(<date2>);
```

| Parameter | Data type | Description |
|-----------|-----------|-------------|
| `<variable>` | DECIMAL | Variable that will contain the returned year fraction value. |
| `<date1>` | DATE-TIME | The starting date-time or date value. |
| `<date2>` | DATE-TIME | The ending date-time or date value. |

## Examples

```deluge
date1 = '17-Jan-2019';
date2 = '29-Jan-2019';
yf = date1.yearFraction(date2);
info yf;  // returns 0.03287671232876712
```

```deluge
date3 = '24-Jun-1997';
date4 = '24-Mar-2001 10:10:37';
yearfractionvalue = date3.yearFraction(date4);
info yearfractionvalue;  // returns 3.7519608384069003
```
