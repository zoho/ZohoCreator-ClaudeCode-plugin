# median()

The **median()** function calculates the median value from a list of numbers. It sorts the list in ascending order and returns the middle value. If the list has an even number of elements, it returns the average of the two middle values.

**Return type:** Decimal

## Syntax

```plaintext
<variable> = <numberList>.median();
```
or
```plaintext
<variable> = median(<numberList>);
```

| Parameter | Data type | Description |
|--------------|---------------------|-----------------------------------------------------|
| <variable> | DECIMAL | Variable to store the returned median value. |
| <numberList> | NUMBER LIST or DECIMAL LIST | List of numbers from which the median is calculated. Numerical values can be specified in double quotes. |

## Examples

```deluge
numberList = {1, 5, 2, 3};
medianValue = numberList.median();  // returns 2.5
```
