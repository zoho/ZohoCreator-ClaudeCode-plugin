# frac()

The **frac()** function extracts and returns the fractional part of a decimal number. For example, given the number 2.50, it returns 0.50, representing the fraction after the decimal point.

**Return type:** Number

## Syntax

``` 
<variable> = <inputNumber>.frac();
```

OR

```
<variable> = frac(<inputNumber>);
```

| Parameter       | Data type | Description                                          |
|-----------------|-----------|------------------------------------------------------|
| `<variable>`    | NUMBER    | Variable that will contain the returned value.       |
| `<inputNumber>` | NUMBER    | The input number whose fractional part is required.  |

## Examples

```
inputNumber = 24.6;
info inputNumber.frac(); // Returns 0.6

inputNumber = -25.1;
info frac(inputNumber); // Returns -0.1
```
