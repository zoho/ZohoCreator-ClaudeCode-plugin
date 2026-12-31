# sqrt()

The **sqrt()** function calculates the square root of a given number. It accepts a number as input and returns its square root as a decimal value. If the input number is negative, the function returns null.

**Return type:** Decimal

## Syntax

```deluge
<variable> = <number>.sqrt();
```

OR

```deluge
<variable> = sqrt(<number>);
```

| Parameter  | Data type       | Description                                      |
|------------|-----------------|------------------------------------------------|
| <variable> | DECIMAL         | Variable which will contain the returned value |
| <number>   | NUMBER or DECIMAL | The number whose square root will be returned. Values below 0 will return null. |

## Examples

```deluge
number = 9;
sqrtValue = number.sqrt();         // returns 3.0
```
