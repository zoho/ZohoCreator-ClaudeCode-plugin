# rightpad()

The **rightpad()** function appends white spaces to the right side of a given text string and returns the padded string.

**Return type:** TEXT

## Syntax

```plaintext
<variable> = <text>.rightpad(<whitespaces>);
```

OR

```plaintext
<variable> = rightpad(<text>, <whitespaces>);
```

| Parameter     | Data type | Description                                                                                  |
|---------------|-----------|----------------------------------------------------------------------------------------------|
| <variable>    | TEXT      | Variable which will contain the returned text.                                               |
| <text>        | TEXT      | The text which will be right-padded with white spaces.                                      |
| <whitespaces> | NUMBER    | Total number of white spaces to be padded. A negative value returns the string unchanged. Maximum value: 100,000. |

## Examples

```deluge
text = "Right";  
newText = text.rightpad(6);    // returns "Right "
```
