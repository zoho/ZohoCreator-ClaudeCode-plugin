# removeLastOccurence()

The **removeLastOccurence()** function removes the last occurrence of a specified substring from a given string. If the substring is not found, the original string is returned unchanged. This function performs a case-sensitive search.

**Return type:** TEXT

## Syntax

```plaintext
<variable> = <string>.removeLastOccurence(<searchString>);
```

OR

```plaintext
<variable> = removeLastOccurence(<string>, <searchString>);
```

| Parameter      | Data type | Description                                               |
|----------------|-----------|-----------------------------------------------------------|
| <variable>     | TEXT      | Variable which will contain the returned string.          |
| <string>       | TEXT      | The string from which the last occurrence of searchString will be removed. |
| <searchString> | TEXT      | The substring whose last occurrence will be removed from the string. |

## Examples

```deluge
Product = "Create an app using Zoho Creator app builder";

newText = Product.removeLastOccurence("app");           
// returns "Create an app using Zoho Creator builder"
```
