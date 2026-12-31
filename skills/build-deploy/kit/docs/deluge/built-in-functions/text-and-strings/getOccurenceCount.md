# getOccurenceCount()

The **getOccurenceCount()** function counts how many times a specified substring appears within a given string. It performs a case-sensitive search and returns the total number of occurrences.

**Return type:** NUMBER

## Syntax

```plaintext
<variable> = <string>.getOccurenceCount(<searchString>);
```

OR

```plaintext
<variable> = getOccurenceCount(<string>, <searchString>);
```

| Parameter        | Data type | Description                                         |
|------------------|-----------|-----------------------------------------------------|
| `<variable>`     | NUMBER    | Variable that will contain the returned count.      |
| `<string>`       | TEXT      | The string in which the count of `searchString` will be calculated. |
| `<searchString>` | TEXT      | The substring whose count will be calculated in the string. |

## Examples

```deluge
text = "Zoho Creator, an online database service, helps you create custom database applications";
count = text.getOccurenceCount("database");  // returns 2
```
