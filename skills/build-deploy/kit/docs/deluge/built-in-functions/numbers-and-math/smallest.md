# smallest()

The **smallest()** function returns the smallest number from a given list of numbers. 

**Return type:** Decimal

## Syntax

```deluge
<variable> = <numberList>.smallest();
```
OR
```deluge
<variable> = smallest(<numberList>);
```

| Parameter    | Data type          | Description                                         |
|--------------|--------------------|-----------------------------------------------------|
| `<variable>` | DECIMAL            | Variable which will contain the returned value.     |
| `<numberList>` | NUMBER LIST or DECIMAL LIST | The list from which the smallest value will be returned. Numerical values can be specified in double quotes. |

## Examples

```deluge
numberList = {1, 5, 2, 3};
smallestValue = numberList.smallest();  // returns 1
```
