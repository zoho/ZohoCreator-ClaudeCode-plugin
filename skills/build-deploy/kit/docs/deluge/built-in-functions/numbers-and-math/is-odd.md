# isOdd

The **isOdd** function checks whether a given number is odd or not. It returns a boolean value: `true` if the number is odd, and `false` if it is even. 

**Return type:** BOOLEAN

## Syntax

``` 
<variable> = <number>.isOdd();
```

OR

```
<variable> = isOdd(<number>);
```

| Parameter | Data type | Description |
|------------|-----------|--------------------------------------------------|
| <variable> | BOOLEAN | Variable that stores the result of the parity check (`true` or `false`) |
| <number> | NUMBER / DECIMAL | The number on which the odd parity check is performed |

## Examples

``` 
1) number = 1234;
result = number.isOdd();
info result; // Returns 'false'
```

``` 
2) number = 111;
result = isOdd(number);
info result; // Returns 'true'
```
