# toNumber

The **toNumber** function converts an expression into a number by truncating any decimal fractions. It supports inputs of type number, decimal, date-time, or text. Date-time values are converted to the number of milliseconds elapsed since '31-Dec-1969 16:00:00'. **toLong** is an alias for toNumber and can be used interchangeably.

**Note:**
- Decimals passed to toNumber will lose their fractional parts. Use [toDecimal](/deluge/help/functions/common/todecimal.html) to retain decimals.
- If the text contains alphanumeric characters (e.g., "1000abc"), toNumber will throw an error.
- Empty text values cause a runtime error.

**Return type:** NUMBER

## Syntax

```
<variable> = <expression>.toNumber();
```

OR

```
<variable> = toNumber(<expression>);
```


| Parameter      | Data type                           | Description                                                                                                      |
|----------------|-------------------------------------|------------------------------------------------------------------------------------------------------------------|
| `<variable>`   | NUMBER                              | Variable that will contain the converted number.                                                                 |
| `<expression>` | NUMBER / DECIMAL / DATE-TIME / TEXT | The expression to convert. Date-time values convert to milliseconds since '31-Dec-1969 16:00:00' (0). For example, `'31-Dec-1969 16:00:01'.toNumber()` returns `1000`. |

## Examples

```
decimal = 123.25;
info decimal.toNumber(); // Converts the decimal into a number and returns 123
```

```
num_text = "1234";
info num_text.toNumber(); // Returns 1234
```

```
alpha_text = "134A123B";
info alpha_text.toNumber(); // Throws an error
```

```
decimal = 123.25;
info decimal.toLong(); // Returns 123
```
