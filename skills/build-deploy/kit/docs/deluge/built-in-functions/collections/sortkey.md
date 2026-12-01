# sortKey

The **sortKey** function is used to sort the keys in a collection containing key-value pairs. It allows sorting in either ascending or descending order based on an optional boolean parameter.

## Syntax

```
<collectionVariable>.sortKey(<booleanValue>);
```

| Parameter           | Data type | Description                                                                                                  |
|---------------------|-----------|--------------------------------------------------------------------------------------------------------------|
| `<collectionVariable>` | COLLECTION | The variable containing key-value pairs to be sorted.                                                        |
| `<booleanValue>` (optional) | BOOLEAN   | Specifies the sort order. `true` sorts keys in ascending order (default), and `false` sorts in descending order. |

In a string list, special characters, uppercase, and lowercase letters are sorted in the following order:

```
! " # $ % & ' ( ) * + , - . / <numerical values> : ; < = > ? @ <capital letters> [ ] ^ _ ` <small letters> { | } ~
```

## Examples

```
productVersion = collection("Creator" : 5, "CRM" : 2, "Mail" : 8);
productVersion.sortKey(); // Collection becomes {"CRM":2,"Creator":5,"Mail":8}
```