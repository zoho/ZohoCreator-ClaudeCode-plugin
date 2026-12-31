# truncate

The **truncate** function returns a decimal number truncated to a specified number of digits either to the left or right of the decimal point. It allows precise control over the decimal places or integer part of a number by removing unwanted digits without rounding.

**Return type:** DECIMAL

## Syntax

```
<variable> = <number>.truncate(<digits>);
```

| Parameter  | Data type | Description                                                                                      |
|------------|-----------|--------------------------------------------------------------------------------------------------|
| <variable> | DECIMAL   | Variable that will hold the truncated value.                                                     |
| <number>   | DECIMAL   | Variable that holds the input decimal value.                                                     |
| <digits>   | NUMBER    | Number of digits to truncate: <br> - If positive, truncates digits to the right of the decimal point. <br> - If zero, discards the decimal part and returns the integer value. <br> - If negative, truncates digits to the left of the decimal point, replacing those digits with zeros. |

## Examples

```
number = 25.125432;
info number.truncate(2); // returns 25.12

number = 9789.852;
info number.truncate(0); // returns 9789

number = 9789.852;
info number.truncate(-2); // returns 9700
```
