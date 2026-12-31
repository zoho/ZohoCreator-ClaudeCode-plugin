# ceil()

The **ceil()** function returns the smallest integer greater than or equal to a given decimal value. It is used to round up decimal numbers to the nearest larger integer.

**Return type:** Number

## Syntax

```plaintext
<variable> = <decimalValue>.ceil();
```
OR
```plaintext
<variable> = ceil(<decimalValue>);
```

| Parameter      | Data type | Description                                      |
|----------------|-----------|--------------------------------------------------|
| <variable>     | NUMBER    | Variable which will contain the returned value   |
| <decimalValue> | DECIMAL   | The value to be rounded up                       |

## Examples

```deluge
number = 10.1;
ceilValue = number.ceil();    // returns 11
```
