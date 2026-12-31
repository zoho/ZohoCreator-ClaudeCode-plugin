# largest()

The **largest()** function returns the largest number from a given list of numbers.

**Return type:** Decimal

## Syntax

```deluge
<variable> = <numberList>.largest();
```
OR
```deluge
<variable> = largest(<numberList>);
```

| Parameter | Data type | Description |
|--------------|---------------------|-----------------------------------------------------|
| <variable> | DECIMAL | Variable which will contain the returned value. |
| <numberList> | NUMBER LIST or DECIMAL LIST | The list from which the largest value will be returned. Numerical values can be specified in double quotes. |

## Examples

```deluge
numberList = {1, 5, 2, 3};
largestValue = numberList.largest();  // returns 5
```
