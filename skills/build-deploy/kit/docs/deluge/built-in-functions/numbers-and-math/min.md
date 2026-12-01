# min()

The **min()** function compares two numbers and returns the smaller of the two. 

**Return type:** Decimal

## Syntax

```deluge
<variable> = <numberOne>.min(<numberTwo>);
```

OR

```deluge
<variable> = min(<numberOne>, <numberTwo>);
```

| Parameter | Data type | Description |
|--------------|-----------------|-----------------------------------------------|
| <variable> | DECIMAL | Variable which will contain the returned value. |
| <numberOne> | NUMBER or DECIMAL | The first number to compare. |
| <numberTwo> | NUMBER or DECIMAL | The second number to compare. |

## Examples

```deluge
numOne = 100;
numTwo = 200;
minValue = numOne.min(numTwo);  // returns 100
```
