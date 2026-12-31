# average()

The **average()** function calculates the mean value of the numbers present in a given list. It accepts a list of numbers as input and returns the average as a decimal value.

**Return type:** Decimal

## Syntax

```deluge
<variable> = <numberList>.average();
```
OR
```deluge
<variable> = average(<numberList>);
```

| Parameter  | Data type                   | Description                                                                                                  |
|------------|-----------------------------|--------------------------------------------------------------------------------------------------------------|
| <variable> | DECIMAL                     | Variable which will contain the returned value.                                                              |
| <number>   | NUMBER LIST or DECIMAL LIST | The list from which the average value will be returned. Numerical values can be specified in double quotes. |

## Examples

```deluge
numberList = {1, 5, 2, 3};
averageValue = numberList.average();  // returns 2.75
```
