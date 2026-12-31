# getAsString

The **getAsString** function retrieves an element from a collection as a text value. This function is useful when you need to extract and work with collection elements in their string form.

## Return Type

- TEXT

## Syntax

```
<variable> = <collection>.getAsString(<index>);
```

| Parameter   | Data type   | Description                                                                                  |
|-------------|-------------|----------------------------------------------------------------------------------------------|
| <variable>  | TEXT        | Variable that will contain the element returned as a text value.                             |
| <collection>| COLLECTION / LIST | The collection from which the element needs to be retrieved as a text value.              |
| <index>     | NUMBER      | The position in the collection from which the element needs to be fetched as a text value.  |

## Examples

```
product_name = Collection();
product_name = "123,456,120,120.46";
index2 = product_name.getAsString(2); // The number 120 gets stored in index2 as a 'text' value
```

