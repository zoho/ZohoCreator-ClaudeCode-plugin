# intersect()

The **intersect()** function returns a list containing the common elements found in two given lists.

**Return type:** List

## Syntax

```
<variable> = <listVariableOne>.intersect(<listVariableTwo>);
```

| Parameter | Data type | Description |
|-----------|-----------|-------------|
| `<variable>` | LIST | Variable which will contain the returned list. |
| `<listVariableOne>` | LIST | The first list variable from which the common elements will be returned. |
| `<listVariableTwo>` | LIST | The second list variable from which the common elements will be returned. |

## Examples

```deluge
listOne = {"Zoho Creator", "Zoho CRM", "Zoho Projects"};
listTwo = {"Zoho Mail", "Zoho Analytics", "Zoho Creator"};
commonList = listOne.intersect(listTwo);  // returns {"Zoho Creator"}
```
