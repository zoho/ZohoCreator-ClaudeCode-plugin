# abs()

The **abs()** function returns the absolute value of a given number, effectively removing any negative sign. This function is useful when you need to work with the magnitude of a number regardless of its sign.

**Return type:** Decimal

## Syntax

``` 
<variable> = <number>.abs();
```
OR
```
<variable> = abs(<number>);
```

| Parameter  | Data type | Description |
|------------|-----------|-------------|
| <variable> | DECIMAL   | Variable which will contain the returned value. |
| <number>   | NUMBER or DECIMAL | The number whose absolute value will be returned. |

## Examples

```
number = -15.50;
absValue = number.abs();        // returns 15.50
```
