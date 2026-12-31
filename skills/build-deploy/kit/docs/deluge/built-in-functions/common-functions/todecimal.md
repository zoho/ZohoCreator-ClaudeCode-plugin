# toDecimal

The **toDecimal** function converts a given expression into a decimal value.

**Return type:** DECIMAL

## Syntax

```
<variable> = <expression>.toDecimal();
```

OR

```
<variable> = toDecimal(<expression>);
```

| Parameter      | Data type                    | Description                                                                                                    |
|----------------|------------------------------|----------------------------------------------------------------------------------------------------------------|
| `<variable>`   | DECIMAL                      | Variable that will store the converted decimal value.                                                          |
| `<expression>` | DECIMAL / NUMBER / TEXT      | The expression to be converted to decimal format. Empty text values will cause a runtime error. Text must contain only numeric characters. |

## Examples

```
marks = 99.9;
marks_text = "100";

info toDecimal(marks);       // Returns 99.9
info toDecimal(marks_text);  // Returns 100
```
