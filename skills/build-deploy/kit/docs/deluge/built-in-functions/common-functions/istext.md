# isText()

The **isText()** function checks whether a given expression is a valid text value. It returns `true` if the expression is text, and `false` otherwise.

**Return type:** BOOLEAN

## Syntax

```
<variable> = isText(<expression>);
```

| Parameter     | Data type | Description                                                                                                                                                                                                                          |
|---------------|-----------|--------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------|
| `<variable>`  | BOOLEAN   | Variable that will contain the returned boolean value.                                                                                                                                                                               |
| `<expression>`| Any data type         | The expression to be checked. Empty double quotes (with or without spaces) return `true`. Numerical values in double quotes return `false` unless accompanied by letters. List, key-value, and boolean data types return `null`. Empty single quotes (date and time values) return `null`. |

## Examples

```deluge
textValue = isText("Hello");        // returns true
numberText = isText("123");         // returns false
dateText = '01-02-2020'.isText();   // returns false
empty = isText("");                 // returns true
```
