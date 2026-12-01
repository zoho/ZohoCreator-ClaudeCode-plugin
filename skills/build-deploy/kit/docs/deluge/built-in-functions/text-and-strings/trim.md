# trim()

The **trim()** function removes all leading and trailing spaces from a given string.

**Return type:** TEXT

## Syntax

```deluge
<variable> = <string>.trim();
```
OR
```deluge
<variable> = trim(<string>);
```

| Parameter  | Data type | Description                                      |
|------------|-----------|--------------------------------------------------|
| <variable> | TEXT      | Variable which will contain the returned string |
| <string>   | TEXT      | The string from which the leading and trailing spaces will be removed |

## Examples

```deluge
mainString = " Welcome to Zoho Creator ";  
newText = trim(mainString);            
// returns "Welcome to Zoho Creator"
```
