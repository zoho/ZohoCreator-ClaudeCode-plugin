# isAscii()

The **isAscii()** function checks whether all characters in a given text are ASCII characters. It returns **True** if every character is ASCII, and **False** otherwise. Applying this function on an empty text returns **True**. 

**Return type:** BOOLEAN

## Syntax

``` 
<variable> = <inputText>.isAscii();
```

OR

```
<variable> = isAscii(<inputText>);
```

| Parameter   | Data type | Description                                                                                  |
|-------------|-----------|----------------------------------------------------------------------------------------------|
| <variable>  | BOOLEAN   | The variable that will contain the result of the ASCII check (true/false).                   |
| <inputText> | TEXT      | The text on which the ASCII check will be performed.                                        |

## Examples

```
inputText = "Hello$World123";
info inputText.isAscii(); // Returns true

inputText = "";
info inputText.isAscii(); // Returns true

inputText = "ß";
info inputText.isAscii(); // Returns false
```
