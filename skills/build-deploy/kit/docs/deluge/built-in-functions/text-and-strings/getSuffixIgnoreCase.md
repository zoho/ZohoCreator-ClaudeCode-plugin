# getSuffixIgnoreCase()

The **getSuffixIgnoreCase()** function returns all characters that follow the first occurrence of a specified search text within the input text, performing a case-insensitive search. If the search text is not found, the function returns null.

**Return type:** TEXT

## Syntax

```
<variable> = <inputText>.getSuffixIgnoreCase(<searchText>);
```

OR

```
<variable> = getSuffixIgnoreCase(<inputText>, <searchText>);
```

| Parameter    | Data type | Description                                                      |
|--------------|-----------|------------------------------------------------------------------|
| <variable>   | TEXT      | Variable to store the returned suffix characters.                |
| <inputText>  | TEXT      | The text to search within.                                       |
| <searchText> | TEXT      | The text to find within **inputText** (case-insensitive).       |

## Example

```
inputText = "Split the text and get suffix of \"and\"" ; 
newText = inputText.getSuffixIgnoreCase("AND");             
info newText; // Returns "get suffix of "and""
```
