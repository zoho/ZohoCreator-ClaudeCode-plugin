# acos()

The **acos()** function calculates the inverse cosine (arccosine) of a given number representing a cosine value. It returns the corresponding angle in radians as a decimal.

**Return type:** Decimal

## Syntax

```plaintext
<variable> = <number>.acos();
```
OR
```plaintext
<variable> = acos(<number>);
```

| Parameter  | Data type | Description |
|------------|-----------|-------------|
| <variable> | DECIMAL   | Variable which will contain the returned value. |
| <number>   | NUMBER or DECIMAL | The number whose inverse cosine value is returned. |

## Examples

```deluge
number = 0.5;
acosValue = number.acos();        // returns 1.0471975511965979
```
