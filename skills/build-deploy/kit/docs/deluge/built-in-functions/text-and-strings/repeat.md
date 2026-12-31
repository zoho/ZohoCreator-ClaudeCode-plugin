# Repeat()

The **repeat()** function returns a text string with the input text repeated a specified number of times. The size of each input and output parameter can individually be up to 100K characters.

**Return type:** TEXT

## Syntax

```
<variable> = <inputText>.repeat(<repeatCount>);
```

OR

```
<variable> = repeat(<inputText>, <repeatCount>);
```

| Parameter     | Data type | Description                                         |
|---------------|-----------|-----------------------------------------------------|
| <variable>    | TEXT      | Variable which will contain the returned text.      |
| <inputText>   | TEXT      | The text that will be repeated the specified number of times. |
| <repeatCount> | NUMBER    | The number of times the inputText will be repeated. |

## Example

```
inputText = "Zoho";  
outputText = inputText.repeat(3);  
info outputText; // Returns ZohoZohoZoho
```
