# isNumber()

The **isNumber()** function checks whether a given expression is a valid numerical value. It returns `true` if the expression is a number, and `false` otherwise. Valid numerical values enclosed in single or double quotes also return `true`. If the expression is of List or Key-value data type, the function returns `null`.

**Return type:** BOOLEAN

## Syntax

```
<variable> = isNumber(<expression>);
```

or

```
<variable> = <expression>.isNumber();
```

| Parameter     | Data type | Description                                           |
|---------------|-----------|-------------------------------------------------------|
| `<variable>`  | BOOLEAN   | Variable to store the returned boolean value.         |
| `<expression>`| Any data type         | The expression to be checked.                         |

## Examples

```
numValue = isNumber("12.3");        // returns true
numValue = "1".isNumber();          // returns true
numValue = 24.isNumber();           // returns true
numValue = (24/2*10).isNumber();    // returns true
numValue = "24/2*10".isNumber();    // returns false
```
