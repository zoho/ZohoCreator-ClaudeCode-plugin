# remove()

The **remove()** function removes a specified substring from a given string. If the search string is not found, the original string is returned unchanged. This function performs a case-sensitive search.

**Return type:** TEXT

## Syntax

```plaintext
<variable> = <string>.remove(<searchString>);
```

OR

```plaintext
<variable> = remove(<string>, <searchString>);
```

| Parameter      | Data type | Description                                      |
|----------------|-----------|--------------------------------------------------|
| <variable>     | TEXT      | Variable which will contain the returned string. |
| <string>       | TEXT      | The string from which the searchString will be removed. |
| <searchString> | TEXT      | The searchString which will be removed from the string. |

## Examples

```deluge
Product = "Zoho Creator";
newText = Product.remove("Creator");  // returns "Zoho "
```
