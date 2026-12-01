# toUpperCase()

The **toUpperCase()** function converts all the letters in a given string to uppercase. **upper()** is an alias of toUpperCase() and can be used interchangeably.

**Return type:** TEXT

## Syntax

```plaintext
<variable> = <string>.toUpperCase();
```
OR
```plaintext
<variable> = toUpperCase(<string>);
```

| Parameter  | Data type | Description                                      |
|------------|-----------|--------------------------------------------------|
| <variable> | TEXT      | Variable which will contain the returned string. |
| <string>   | TEXT      | The string whose letters will be converted to uppercase. |

## Examples

```deluge
mainString = "Create online database applications";
newText = mainString.toUpperCase();  // returns "CREATE ONLINE DATABASE APPLICATIONS"
newText = upper(mainString);         // returns "CREATE ONLINE DATABASE APPLICATIONS"
```
