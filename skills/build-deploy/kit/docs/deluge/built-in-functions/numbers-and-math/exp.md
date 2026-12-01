# exp()

The **exp()** function calculates the exponential value of a given number, which is the mathematical constant **e** (approximately 2.71828182845904) raised to the power of that number. This function is useful for exponential growth calculations and other mathematical operations involving exponentials.

**Return type:** Decimal

## Syntax

```plaintext
<variable> = <number>.exp();
```
OR
```plaintext
<variable> = exp(<number>);
```

| Parameter  | Data type         | Description                                    |
|------------|-------------------|------------------------------------------------|
| <variable> | NUMBER            | Variable that will contain the returned value  |
| <number>   | NUMBER or DECIMAL | The number whose exponential value is returned |

## Examples

```deluge
number = 1;
expValue = number.exp();     // returns 2.718281828459045
```
