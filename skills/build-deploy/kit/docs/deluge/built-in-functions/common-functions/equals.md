# equals

The **equals** function compares two values and returns `true` if they are equal, or `false` otherwise. Both expressions must be of the same data type; a type mismatch returns **false** even if the values appear similar.

**Return type:** BOOLEAN

## Syntax

```
<variable> = <expression1>.equals(<expression2>);
```

| Parameter       | Data type      | Description                                             |
|-----------------|----------------|---------------------------------------------------------|
| `<variable>`    | BOOLEAN        | Variable that will contain the result.                  |
| `<expression1>` | Primitive data types  | The first value to be compared.                         |
| `<expression2>` |  Primitive data types  | The second value to be compared with the first.         |

## Examples

```
date_equals = '01/01/2017'.equals('01-Jan-2017'); // returns true
text_equals = "Zoho".equals("zoho"); // returns false
```
