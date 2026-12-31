# isValidObject

The **isValidObject** function checks whether a given expression is neither null nor empty. It returns `true` if the expression is valid, and `false` otherwise.

**Return type:** BOOLEAN

## Syntax

```
<variable> = <expression>.isValidObject();
```

| Parameter     | Data type      | Description                                                          |
|---------------|----------------|----------------------------------------------------------------------|
| `<variable>`  | BOOLEAN        | Variable that will contain the result.                               |
| `<expression>`| Any data type  | The value to be validated for null and empty values.                 |

## Examples

```
is_valid = "Zoho".isValidObject(); 
// is_valid will be assigned 'true'

value = '';
isValid = value.isValidObject(); 
// isValid will be assigned 'false', since the value is empty.
```
