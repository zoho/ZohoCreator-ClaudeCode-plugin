# toHex()

The **toHex()** function converts a given number into its hexadecimal string representation. This is useful for formatting numbers in base-16 notation.

**Return type:** TEXT

## Syntax

```plaintext
<variable> = <number>.toHex();
```

OR

```plaintext
variable = toHex(<number>);
```

| Parameter  | Data type | Description                                                  |
|------------|-----------|--------------------------------------------------------------|
| <variable> | TEXT      | Variable which will contain the returned value.              |
| <number>   | NUMBER    | The number whose hexadecimal value will be returned.         |

## Examples

```plaintext
number = 100;
hexValue = number.toHex();  // returns "64"
```
