# subText

The **subText** function extracts a substring from a given source text based on specified start and end indices. It returns characters from the **start_index** (inclusive) up to, but not including, the **end_index**. Indexing starts from 0. If **start_index** and **end_index** are the same, an empty string is returned. Both indices must not exceed the length of **source_text**, and **end_index** must be greater than or equal to **start_index**; otherwise a runtime error occurs. **subString()** and **mid()** are aliases of subText() and can be used interchangeably.

**Return type:** TEXT

## Syntax

```
<variable> = <source_text>.subText(<start_index>, [<end_index>]);
```

OR

```
<variable> = subText(<source_text>, <start_index>, [<end_index>]);
```

| Parameter       | Data type         | Description                                                                                  |
|-----------------|-------------------|----------------------------------------------------------------------------------------------|
| `<variable>`    | TEXT              | Variable that stores the returned substring.                                                |
| `<source_text>` | TEXT              | The original text from which the substring is extracted.                                   |
| `<start_index>` | NUMBER            | The starting index (0-based) from which characters are returned.                           |
| `<end_index>`   | NUMBER (optional) | The ending index (0-based) up to which characters are returned (excluding this index). If omitted or negative, the substring from the start index to the end of the text is returned. |

## Examples

```
product_name = "Zoho Deluge";
result = product_name.subText(5, -12); // Negative end index
info result; // Negative end index is ignored; returns text from index 5: " Deluge"
```

```
product_name = "Zoho Deluge";
result = product_name.subText(0, 4);
info result; // Returns "Zoho" (does not include the character at index 4)
```

```
product_name = "Zoho Deluge";
result = product_name.subText(6, 4);
info result; // Throws error because end index is less than start index
```

```
product_name = "Zoho Deluge";
result = product_name.subString(0, 4);
info result; // Returns "Zoho"
```

```
product_name = "Zoho Deluge";
result = product_name.mid(5, 11);
info result; // Returns "Deluge"
```
