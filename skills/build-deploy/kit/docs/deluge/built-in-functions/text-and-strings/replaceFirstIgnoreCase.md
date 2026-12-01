# ReplaceFirstIgnoreCase()

The **replaceFirstIgnoreCase()** function searches for the first occurrence of a specified text within an input string and replaces it with a given replacement text, ignoring case differences. If the search text is not found, the original input text is returned unchanged.
**Return type:** TEXT

## Syntax

```
<variable> = <inputText>.replaceFirstIgnoreCase(<searchText>, <replacementText>, <boolean>);
```

OR

```
<variable> = replaceFirstIgnoreCase(<inputText>, <searchText>, <replacementText>, <boolean>);
```

| Parameter           | Data type | Description                                                                                                         |
|---------------------|-----------|---------------------------------------------------------------------------------------------------------------------|
| `<variable>`        | TEXT      | Variable that will contain the returned text.                                                                       |
| `<inputText>`       | TEXT      | The text in which the first occurrence of **searchText** will be replaced with **replacementText**.                 |
| `<searchText>`      | TEXT      | The first occurrence of this text in the **inputText** will be replaced.                                            |
| `<replacementText>` | TEXT      | The text that will replace the first occurrence of **searchText** in the **inputText**.                             |
| `<boolean>`         | TEXT      | Indicates whether to escape regular expressions: `true` to treat special characters literally; `false` to support regular expressions (default). |

## Example

```
inputText = "Zoho Creator, Zoho Desk, Zoho CRM";
newText = replaceFirstIgnoreCase(inputText, "ZOHO ", "Z"); // returns "ZCreator, Zoho Desk, Zoho CRM"
info newText;
```
