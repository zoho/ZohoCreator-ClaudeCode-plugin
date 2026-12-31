# size

The **size** function returns the number of elements present in a collection. It is used to determine the count of items stored within a collection variable.

## Return Type

- NUMBER

## Syntax

```
<variable> = <collectionVariable>.size();
```

| Parameter           | Data type  | Description                          |
|---------------------|------------|------------------------------------|
| <variable>          | NUMBER     | Variable which will hold the returned value. |
| <collectionVariable> | COLLECTION | The variable whose size will be returned.      |

## Examples

```
productVersion = collection("Creator" : 5, "CRM" : 2, "Mail" : 8);
info productVersion.size(); // Returns 3
```

```
products = collection("Creator", "CRM", "Mail");
info products.size(); // Returns 3
```