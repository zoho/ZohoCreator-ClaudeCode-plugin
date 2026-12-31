# removeFirstOccurence()

The **removeFirstOccurence()** function removes the first occurrence of a specified substring from a given string. If the substring is not found, the original string is returned unchanged. This function performs a case-sensitive search.

**Return type:** TEXT

## Syntax

```plaintext
<variable> = <string>.removeFirstOccurence(<searchString>);
```

OR

```plaintext
<variable> = removeFirstOccurence(<string>, <searchString>);
```

| Parameter      | Data type | Description                                               |
|----------------|-----------|-----------------------------------------------------------|
| <variable>     | TEXT      | Variable which will contain the returned string.          |
| <string>       | TEXT      | The string from which the first occurrence of searchString will be removed. |
| <searchString> | TEXT      | The substring whose first occurrence will be removed from the string. |

## Examples

```deluge
Product = "Zoho Creator 5";
newText = Product.removeFirstOccurence("5");
// returns "Zoho Creator "
```
