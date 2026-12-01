# round

The **round** function rounds a numerical expression to a specified precision. It can round to a certain number of decimal places or to positions left of the decimal point, depending on the precision value provided.

**Return type:** DECIMAL

**Note:**
- **Positive precision** — rounds to the specified digits to the right of the decimal point. Digits after the rounding position are dropped; the rounding digit increments if the next digit is ≥ 5.
- **Negative precision** — rounds to the specified digits to the left of the decimal point. Result has no decimal digits; if the absolute precision ≥ number of digits before the decimal, the result is 0.
- **Precedence** — `round()` applies to the immediately preceding number. Use parentheses to round an expression: `1.3 + 2.7.round(0)` → `4.3` (only 2.7 rounded); `(1.3 + 2.7).round(0)` → `4` (sum rounded).

## Syntax

```
<variable> = <numericalExpression>.round(<roundingPrecision>);
```

| Parameter           | Data type | Description                                                                                  |
|---------------------|-----------|----------------------------------------------------------------------------------------------|
| `<variable>`        | DECIMAL   | The variable that will contain the rounded value.                                           |
| `<numericalExpression>` | DECIMAL/NUMBER | The value to be rounded to the given precision.                                            |
| `<roundingPrecision>` | NUMBER    | The precision (number of digits) to which the number is rounded.                            |

## Examples

```deluge
number1 = -218.4.round(0);    // -218 (0 decimal places, .4 dropped)
number2 = 218.5.round(0);     // 219 (rounded up)
number3 = 218.49.round(1);    // 218.5 (rounded to 1 decimal place)
number4 = 218.44.round(1);    // 218.4 (rounded down)
number5 = 214.2.round(-1);    // 210 (rounded to nearest 10)
number6 = 218.2.round(-1);    // 220 (rounded to nearest 10)
number7 = 218.2.round(-2);    // 200 (rounded to nearest 100)
number8 = 294.2.round(-2);    // 300 (rounded to nearest 100)
number9 = 218.222.round(-3);  // 0   (rounded to nearest 1000)
number10 = -150.55.round(-2); // -200 (rounded to nearest 100)
number11 = -192.66.round(-1); // -190 (rounded to nearest 10)
number12 = 1.4 + 3.6.round(0);    // 5.4 (3.6 rounded first, then added)
number13 = (1.4 + 3.6).round(0);  // 5   (sum rounded)
```

