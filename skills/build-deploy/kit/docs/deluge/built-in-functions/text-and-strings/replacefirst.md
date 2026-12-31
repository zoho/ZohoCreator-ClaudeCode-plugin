# replaceFirst()

The **replaceFirst()** function replaces the first occurrence of a specified substring or pattern within a string with a replacement string. It performs a case-sensitive search. If the search string is not found, the original string is returned unchanged.

**Return type:** TEXT

## Syntax

```plaintext
<variable> = <string>.replaceFirst(<searchString>, <replacementString>, <boolean>);
```

OR

```plaintext
<variable> = replaceFirst(<string>, <searchString>, <replacementString>, <boolean>);
```

| Parameter             | Data type | Description                                                                                                         |
|-----------------------|-----------|---------------------------------------------------------------------------------------------------------------------|
| `<variable>`          | TEXT      | Variable which will contain the returned string.                                                                    |
| `<string>`            | TEXT      | The string in which the first occurrence of `searchString` will be replaced with `replacementString`.               |
| `<searchString>`      | TEXT      | The first occurrence of this string or regular expression will be replaced with `replacementString`.                |
| `<replacementString>` | TEXT      | The string that will replace the first occurrence of `searchString` in the original string.                        |
| `<boolean>`           | BOOLEAN   | Indicates whether to escape the regular expression: `true` to treat special characters literally; `false` to support regular expressions (default). |

## Examples

```deluge
mainString = "Create online database applications";
newText = replaceFirst(mainString, "online", "custom");   
// returns "Create custom database applications"

useremail = "nancy@zylker.com";
newdomain_email = replaceFirst(useremail, "\\@[a-z]{6}\\.[a-z]{3}", "@zylkertech.com");
// returns "nancy@zylkertech.com"
```
