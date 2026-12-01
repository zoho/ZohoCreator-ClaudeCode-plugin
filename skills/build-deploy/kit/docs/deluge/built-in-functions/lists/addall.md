# addAll()

The **addAll()** function in Deluge is used to add all elements from one list to another. It appends the elements of the second list to the first list.

## Syntax

```
<listVariableOne>.addAll(<listVariableTwo>);
```

| Parameter | Data type | Description |
|-----------|-----------|-------------|
| `<listVariableOne>` | LIST | The list variable to which the elements will be added. |
| `<listVariableTwo>` | LIST | The list variable whose elements will be added to `<listVariableOne>`. |

## Examples

```deluge
listOne = {"Creator"};
listTwo = {"CRM", "Projects"};
listOne.addAll(listTwo);
// Now listOne will contain {"Creator", "CRM", "Projects"}
```
