# getPrefixIgnoreCase()

The **getPrefixIgnoreCase()** function returns all characters that appear before the first occurrence of a specified search text within an input string, performing a case-insensitive search. If the search text is not found, the function returns null.

**Return type:** TEXT

## Syntax

```
<variable> = <inputText>.getPrefixIgnoreCase(<searchText>);
```

OR

```
<variable> = getPrefixIgnoreCase(<inputText>, <searchText>);
```

| Parameter    | Data type | Description                                                                 |
|--------------|-----------|-----------------------------------------------------------------------------|
| <variable>   | TEXT      | Variable that will contain the returned characters.                         |
| <inputText>  | TEXT      | The text from which all characters preceding the **searchText** will be returned. |
| <searchText> | TEXT      | The text whose occurrence will be searched in the **inputText**.            |

## Example

```
inputText = "Split the text and get prefix of \"and\"";
newText = inputText.getPrefixIgnoreCase("AND");
info newText; // Returns "Split the text"
```
