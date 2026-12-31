# ReplaceAllIgnoreCase()

The **replaceAllIgnoreCase()** function performs a case-insensitive search to find all occurrences of a specified text within an input string and replaces them with a given replacement text. If the search text is not found, the original input text is returned unchanged. Each input and output parameter can be up to 300 KB in size.

**Return type:** TEXT

## Syntax

```
<variable> = <inputText>.replaceAllIgnoreCase(<searchText>, <replacementText>, <boolean>);
```

OR

```
<variable> = replaceAllIgnoreCase(<inputText>, <searchText>, <replacementText>, <boolean>);
```

| Parameter         | Data type | Description                                                                                                         |
|-------------------|-----------|---------------------------------------------------------------------------------------------------------------------|
| <variable>        | TEXT      | Variable that will contain the returned text.                                                                       |
| <inputText>       | TEXT      | The text in which all occurrences of **searchText** will be replaced with **replacementText**.                      |
| <searchText>      | TEXT      | All occurrences of this **searchText** will be replaced with **replacementText** in the **inputText**.              |
| <replacementText> | TEXT      | This **replacementText** will replace all occurrences of **searchText** in the **inputText**.                       |
| <boolean>         | TEXT      | Specifies whether to escape the regular expression: `true` to treat special characters literally; `false` to support regular expressions (default). |

## Example

```
inputText = "Zoho Creator, Zoho Desk, Zoho CRM";
newText = replaceAllIgnoreCase(inputText, "ZOHO ", "Z"); // returns "ZCreator, ZDesk, ZCRM"
info newText;
```
