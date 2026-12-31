# log()

The **log()** function calculates the natural logarithm (base e) of a given number. It returns the logarithmic value as a decimal. If the input number is less than or equal to zero, the function returns null.

**Return type:** Decimal

## Syntax

```deluge
<variable> = <number>.log();
```

OR

```deluge
<variable> = log(<number>);
```

| Parameter | Data type | Description |
|------------|-------------------|------------------------------------------------------------------|
| <variable> | DECIMAL | Variable which will contain the returned value. |
| <number> | NUMBER or DECIMAL | The number whose natural logarithm value will be returned. Values equal to or below 0 will return null. |

## Examples

```deluge
number = 90;
logValue = number.log();  // returns 4.499809670330265
```
