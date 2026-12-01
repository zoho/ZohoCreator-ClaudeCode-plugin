# getPrefix()

The **getPrefix()** function extracts all characters that appear before the first occurrence of a specified search string. If the search string is not found, the function returns null. This function performs a case-sensitive search.

**Return type:** TEXT

## Syntax

```plaintext
<variable> = <string>.getPrefix(<searchString>);
```

OR

```plaintext
<variable> = getPrefix(<string>, <searchString>);
```

| Parameter        | Data type | Description                                                      |
|------------------|-----------|------------------------------------------------------------------|
| `<variable>`     | TEXT      | Variable that will contain the returned characters.              |
| `<string>`       | TEXT      | The string from which characters preceding the searchString are returned. |
| `<searchString>` | TEXT      | The string whose first occurrence is searched within `<string>`. |

## Examples

```deluge
text = "Zoho Creator is an online database service, which helps you create custom applications";
newText = text.getPrefix(",");             
// returns "Zoho Creator is an online database service"
```
