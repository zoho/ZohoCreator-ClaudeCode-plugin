# isEven

The **isEven** function checks whether a given number is even or not. It takes an integer as input and returns a boolean value: `true` if the number is even, and `false` if it is odd. 

**Return type:** BOOLEAN

## Syntax

``` 
<variable> = <number>.isEven();
```

OR

```
<variable> = isEven(<number>);
```

| Parameter | Data type | Description |
|------------|-----------|-----------------------------------------------------|
| `<variable>` | BOOLEAN | Variable that stores the result of the parity check (`true` or `false`) |
| `<number>` | NUMBER / DECIMAL | The number on which the parity check is performed |

## Examples

``` 
1) number = 1234;
result = number.isEven();
info result; // Returns 'true'
```

``` 
2) number = 111;
result = isEven(number);
info result; // Returns 'false'
```
