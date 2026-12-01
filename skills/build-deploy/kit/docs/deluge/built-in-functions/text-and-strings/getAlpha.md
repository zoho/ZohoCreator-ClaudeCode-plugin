# getAlpha()

The **getAlpha()** function extracts and returns only the alphabetic characters from a given string, ignoring all other characters including spaces, numbers, and symbols.

**Return type:** TEXT

## Syntax

```plaintext
<variable> = <string>.getAlpha();
```
OR
```plaintext
<variable> = getAlpha(<string>);
```

| Parameter  | Data type | Description                                  |
|------------|-----------|----------------------------------------------|
| <variable> | TEXT      | Variable which will contain the returned letters. |
| <string>   | TEXT      | The string from which the letters will be returned. |

## Examples

```deluge
Subject = "Your joining date is January 25th, 2019";
letters = getAlpha(Subject);  // returns "YourjoiningdateisJanuaryth"
```
