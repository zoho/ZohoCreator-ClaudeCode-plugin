# find()

The **find()** function searches for the first occurrence of the first character of a given search string within another string. It returns the index of this occurrence, or -1 if the character is not found. The search is case-sensitive and indexing starts at 0. **indexOf()** is an alias of find() and can be used interchangeably.

**Return type:** NUMBER

## Syntax

```plaintext
<variable> = <string>.find(<searchString>);
```

OR

```plaintext
<variable> = find(<string>, <searchString>);
```

| Parameter      | Data type | Description                                                      |
|----------------|-----------|------------------------------------------------------------------|
| <variable>     | NUMBER    | Variable that will contain the returned index number.            |
| <string>       | TEXT      | The string from which the index number will be returned.         |
| <searchString> | TEXT      | The string whose first character's first occurrence is searched. |

## Examples

```deluge
text = "Hello world, welcome to the universe";
firstIndex = text.find("e");      // returns 1
firstIndex = text.indexOf("e");   // returns 1
```
