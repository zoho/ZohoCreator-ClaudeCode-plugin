# toCollection

The **toCollection** function converts a given expression into a collection data type. It can handle text containing key-value pairs or simple values, and it can also convert existing map or list datatypes into collections.

## Return Type

- COLLECTION

## Syntax

```
<variable> = <expression>.toCollection();
```

| Parameter   | Data type | Description                                                                                          |
|-------------|-----------|--------------------------------------------------------------------------------------------------|
| <variable>  | COLLECTION| The variable which will contain the converted collection.                                         |
| <expression>| TEXT      | The text that needs to be converted to a collection.                                             |

**Note:**  
- If the text contains key-value pairs, the collection behaves like a map.  
- If the text contains values other than key-value pairs, the collection behaves like a list.  
- This function can also act on map and list datatypes and convert them into a collection.

## Examples

```deluge
products = "{company:Zoho, product:Deluge}";
info products.toCollection(); // Returns the collection as a key-value pair - {"product":"Deluge","company":"Zoho"}
```

```deluge
products = "{company, Zoho, product, Deluge}";
info products.toCollection(); // Returns the collection as a list - "company,Zoho,product,Deluge"
```