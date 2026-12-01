# log10

The **log10** function calculates the base 10 logarithm of a given number or decimal value. It returns the logarithmic value if the input is greater than zero; otherwise, it returns null.

**Note:**

- The input number must be greater than 0. If the input is less than or equal to zero, the function returns **null**.

**Return type:** DECIMAL

## Syntax

```
<variable> = <number>.log10();
```

OR

```
<variable> = log10(<number>);
```

| Parameter | Data type | Description |
|------------|----------------|--------------------------------------------------|
| <variable> | DECIMAL | Variable that will contain the returned value |
| <number> | DECIMAL/NUMBER | The number whose log10 value needs to be found. Must be greater than 0. |

## Examples

```
number = 81;
info number.log10(); // returns 1.9084850188786497
```
