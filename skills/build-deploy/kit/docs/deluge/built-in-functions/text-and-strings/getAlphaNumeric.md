# getAlphaNumeric()

The **getAlphaNumeric()** function extracts and returns only the alphanumeric characters from a given string. It removes all special characters and spaces.

**Return type:** TEXT

## Syntax

```plaintext
<variable> = <string>.getAlphaNumeric();
```
OR
```plaintext
<variable> = getAlphaNumeric(<string>);
```

| Parameter  | Data type | Description                                         |
|------------|-----------|-----------------------------------------------------|
| <variable> | TEXT      | Variable which will contain the returned alphanumeric characters. |
| <string>   | TEXT      | The string from which the alphanumeric characters will be returned. |

## Examples

```deluge
Subject = "Your joining date is 25-01-2019";
chars = getAlphaNumeric(Subject);  // returns "Yourjoiningdateis25012019"
```
