# sort()

The **sort()** function sorts the elements of a list in ascending or descending order. If the boolean value is `true` or not specified, the list is sorted in ascending order. If `false`, it is sorted in descending order. If the list contains elements of different data types, the function returns null. When sorting strings, uppercase letters are sorted before lowercase letters, following this order:

```
! " # $ % & ' ( ) * + , - . / : ; < = > ? @ <capital letters> [ ] ^ _ ` <small letters> { | } ~
```

**Return type:** List

## Syntax

```
<variable> = <listVariable>.sort(<booleanValue>);
```

| Parameter | Data type | Description |
|-----------|-----------|-------------|
| `<variable>` (optional) | LIST | Variable to store the sorted list. |
| `<listVariable>` | LIST | The list to be sorted. |
| `<booleanValue>` (optional) | BOOLEAN | Sort order: `true` for ascending (default), `false` for descending. |

## Examples

```deluge
listVar = {"Creator", "crm", "Zoho Creator"};
sortOrder = listVar.sort(true);  // returns {"Creator", "Zoho Creator", "crm"}
```
