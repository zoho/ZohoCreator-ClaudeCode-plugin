# getSuffix()

The **getSuffix()** function extracts and returns all characters that follow the first occurrence of a specified substring. If the specified substring is not found, the function returns null. This function performs a case-sensitive search.

**Return type:** TEXT

## Syntax

```
<variable> = <string>.getSuffix(<searchString>);
```

OR

```
<variable> = getSuffix(<string>, <searchString>);
```

| Parameter      | Data type | Description                                                      |
|----------------|-----------|------------------------------------------------------------------|
| <variable>     | TEXT      | Variable that will contain the returned characters.              |
| <string>       | TEXT      | The string from which characters following the searchString are returned. |
| <searchString> | TEXT      | The substring to search for within the string.                   |

## Examples

```deluge
text = "Create custom apps with Zoho Creator";
newText = text.getSuffix("with");          
// returns " Zoho Creator"
```
