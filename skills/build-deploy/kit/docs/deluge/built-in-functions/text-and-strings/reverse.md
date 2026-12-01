# Reverse()

The **reverse()** function takes an input text and returns a new text string with the characters in reverse order. Non-text inputs are converted to text before reversing.

**Return type:** TEXT

## Syntax

```
<variable> = <inputText>.reverse();
```

OR

```
<variable> = reverse(<inputText>);
```

| Parameter   | Data type | Description                                         |
|-------------|-----------|-----------------------------------------------------|
| <variable>  | TEXT      | Variable that will contain the reversed text output. |
| <inputText> | TEXT      | The input text whose characters will be reversed.  |

## Examples

### Example 1

```
inputText = "Zoho Creator";
outputText = reverse(inputText);
info outputText; // Returns "rotaerC ohoZ"
```

### Example 2

When the input is not text, the function converts it to text before reversing.

```
inputList = {1, 2, 13}; // Input is a List datatype
outputText = reverse(inputList); // Returns "31, 2, 1"
info outputText; // Output is of Text datatype
```
