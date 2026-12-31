# concat

The **concat** function joins two pieces of text into a single string.

**Return type:** TEXT

## Syntax

```
<variable> = <text1>.concat(<text2>);
```

OR

```
<variable> = concat(<text1>, <text2>);
```

| Parameter  | Data type | Description                      |
|------------|-----------|----------------------------------|
| <variable> | TEXT      | Variable which holds the concatenated value |
| <text1>    | TEXT      | Piece of text to be concatenated |
| <text2>    | TEXT      | Piece of text to be concatenated |

## Examples

```
text1 = "Zoho";
text2 = "Deluge";
result = text1.concat(text2);
info concat(text1, text2); // yields "ZohoDeluge"

info result; // yields "ZohoDeluge"
info text1.concat(" ").concat(text2); // yields "Zoho Deluge"
```
