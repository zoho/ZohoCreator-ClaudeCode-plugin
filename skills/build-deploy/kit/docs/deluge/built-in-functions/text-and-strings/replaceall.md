# replaceAll()

The **replaceAll()** function replaces all occurrences of a specified substring within a string with a new substring. It performs a case-sensitive search. If the search string is not found, the original string is returned unchanged.

**Return type:** TEXT

## Syntax

```plaintext
<variable> = <string>.replaceAll(<searchString>, <replacementString>, <boolean>);
```

OR

```plaintext
<variable> = replaceAll(<string>, <searchString>, <replacementString>, <boolean>);
```

| Parameter             | Data type | Description                                                                                                         |
|-----------------------|-----------|---------------------------------------------------------------------------------------------------------------------|
| `<variable>`          | TEXT      | Variable that will contain the returned string.                                                                     |
| `<string>`            | TEXT      | The string in which all occurrences of `<searchString>` will be replaced with `<replacementString>`.                |
| `<searchString>`      | TEXT      | The substring to be replaced in the original string.                                                                |
| `<replacementString>` | TEXT      | The string that will replace all occurrences of `<searchString>`.                                                  |
| `<boolean>`           | BOOLEAN   | Indicates whether to escape the regular expression: `true` to treat special characters literally; `false` to support regular expressions (default). |

## Examples

```deluge
mainString = "Create online database applications";
newText = replaceAll(mainString, "online", "custom");
// returns "Create custom database applications"
```
