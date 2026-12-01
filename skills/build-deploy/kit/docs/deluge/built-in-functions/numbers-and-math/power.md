# power()

The **power()** function calculates the result of raising a base number to a specified exponent. It takes two arguments: the base number and the power number, and returns the base number raised to the power of the power number as a decimal value.

**Return type:** Decimal

## Syntax

``` 
<variable> = <baseNumber>.power(<powerNumber>);
```

OR

```
<variable> = power(<baseNumber>, <powerNumber>);
```

| Parameter     | Data type         | Description                                |
|---------------|-------------------|--------------------------------------------|
| <variable>    | DECIMAL           | Variable which will contain the returned value. |
| <baseNumber>  | NUMBER or DECIMAL | Value to be raised to powerNumber.         |
| <powerNumber> | NUMBER or DECIMAL | The power to which the baseNumber will be raised. |

## Examples

``` 
numOne = 3;
numTwo = 2;
newValue = numOne.power(numTwo);       // returns 9
```
