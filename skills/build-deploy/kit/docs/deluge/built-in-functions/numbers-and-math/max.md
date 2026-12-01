# max()

The **max()** function compares two numbers and returns the larger of the two. 

**Return type:** Decimal

## Syntax

```deluge
<variable> = <numberOne>.max(<numberTwo>);
```

OR

```deluge
<variable> = max(<numberOne>, <numberTwo>);
```

| Parameter | Data type | Description |
|--------------|-----------------|------------------------------------------|
| <variable> | DECIMAL | Variable which will contain the returned value. |
| <numberOne> | NUMBER or DECIMAL | The first number to compare. |
| <numberTwo> | NUMBER or DECIMAL | The second number to compare. |

## Examples

```deluge
numOne = 100;
numTwo = 200;
maxValue = numOne.max(numTwo);  // returns 200
```
