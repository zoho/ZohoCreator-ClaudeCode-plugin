# sort

The **sort** function in Deluge is used to arrange elements or key-value pairs within a collection. It allows sorting in ascending or descending order based on the values in the collection.

## Syntax

```
<collectionVariable>.sort(<booleanValue>);
```

| Parameter           | Data type | Description                                                                                          |
|---------------------|-----------|--------------------------------------------------------------------------------------------------|
| `<collectionVariable>` | COLLECTION | The variable containing elements or key-value pairs to be sorted.                                 |
| `<booleanValue>` (optional) | BOOLEAN   | `true` sorts in ascending order (default), `false` sorts in descending order.                    |

In a string list, sorting order for special characters, uppercase, and lowercase letters is as follows:

```
! " # $ % & ' ( ) * + , - . / <numerical values> : ; < = > ? @ <capital letters> [ ] ^ _ ` <small letters> { | } ~
```

## Examples

```deluge
productVersion1 = collection("Creator" : 5, "CRM" : 2, "Mail" : 8);
productVersion1.sort(); // collection becomes {"CRM":2,"Creator":5,"Mail":8}
```

```deluge
productVersion2 = collection("Creator", "CRM", "Mail");
productVersion2.sort(false); // collection becomes {"Mail", "Creator", "CRM"}
```