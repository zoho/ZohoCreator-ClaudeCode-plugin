# lastIndexOf()

The **lastIndexOf()** function finds the last occurrence index of the first character of a given search string within another string. It returns the index of this occurrence or -1 if the character is not found. The search is case-sensitive and indexing starts at 0.

**Return type:** NUMBER

## Syntax

```plaintext
<variable> = <string>.lastIndexOf(<searchString>);
```

OR

```plaintext
<variable> = lastIndexOf(<string>, <searchString>);
```

| Parameter      | Data type | Description                                                      |
|----------------|-----------|------------------------------------------------------------------|
| <variable>     | NUMBER    | Variable that will contain the returned index number.            |
| <string>       | TEXT      | The string from which the index number will be returned.         |
| <searchString> | TEXT      | The string whose first character's last occurrence will be found.|

## Examples

```deluge
text = "Hello world, welcome to the universe";
lastIndex = text.lastIndexOf("e");    // returns 35
```
