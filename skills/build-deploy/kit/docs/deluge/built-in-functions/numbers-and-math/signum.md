# signum

The **signum** function is used to determine the sign of a given numeric input. It returns **1.0** if the input is positive, **-1.0** if negative, and **0.0** if the input is zero.

**Return type:** DECIMAL

## Syntax

```
<variable> = <number>.signum();
```

or

```
<variable> = signum(<number>);
```

| Parameter  | Data type       | Description                          |
|------------|-----------------|----------------------------------|
| <variable> | DECIMAL         | Variable that will hold the output value. |
| <number>   | DECIMAL/NUMBER  | Variable that holds the input decimal value. |

## Examples

```
number = 25.125432;
info number.signum(); // Returns 1.0

number = -12;
info signum(number); // Returns -1.0

number = 0;
info number.signum(); // Returns 0.0
```
