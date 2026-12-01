# isDate()

The **isDate()** function checks whether a given expression represents a valid date-time value. It returns `true` if the expression is a valid date-time, and `false` otherwise.

**Return type:** BOOLEAN

## Syntax

```deluge
<variable> = isDate(<expression>);
```

or

```deluge
<variable> = <expression>.isDate();
```

| Parameter     | Data type | Description                                                                                                                                                          |
|---------------|-----------|----------------------------------------------------------------------------------------------------------------------------------------------------------------------|
| `<variable>`  | BOOLEAN   | Variable that will contain the returned boolean value.                                                                                                               |
| `<expression>`| Any data type        | The expression to be checked. Text values containing a valid date-time value return `true`. Expressions without a valid date-time value return `false`. List and key-value data types return `null`. |

## Examples

```deluge
dateString = "01-Jan-2019";
dateValue = "01-Jun-2020";
numValue = 100;

boolValOne = isDate(dateString);    // returns true
boolValTwo = isDate(numValue);      // returns false
boolValThree = dateValue.isDate();  // returns true
```
