# toList

The **toList** function converts a given source text into a list by splitting it based on a specified separator. If no separator is provided or the separator does not appear in the source text, the entire source text is returned as a single-element list. Consecutive separators result in empty elements in the list.

**Return type:** LIST

## Syntax

```
<variable> = <source_text>.toList(<separator>);
```

| Parameter       | Data type | Description                                                  |
|-----------------|-----------|--------------------------------------------------------------|
| `<variable>`    | LIST      | Variable to store the returned list.                         |
| `<source_text>` | TEXT      | The text string to be split into a list.                    |
| `<separator>`   | TEXT      | The delimiter used to split the source text into elements. |

## Examples

```
products = "ZohoCreator/ZohoCRM";
productList = products.toList("/");
info productList; // Returns ZohoCreator,ZohoCRM
```
