# toLowerCase()

The **toLowerCase()** function converts all letters in a given string to lower case. **lower()** is an alias of toLowerCase() and can be used interchangeably.

**Return type:** TEXT

## Syntax

```plaintext
<variable> = <string>.toLowerCase();

OR

<variable> = toLowerCase(<string>);
```

| Parameter  | Data type | Description                                      |
|------------|-----------|--------------------------------------------------|
| <variable> | TEXT      | Variable which will contain the returned string. |
| <string>   | TEXT      | The string whose letters will be converted to lower case. |

## Examples

```deluge
mainString = "Create online database applications";

newText = mainString.toLowerCase();  // returns "create online database applications"
newText = lower(mainString);         // returns "create online database applications"
```
