# notContains()

The **notContains()** function checks whether a given input value does not contain a specified search value. It returns **true** if the search value is not found, and **false** if it is found. This function performs a case-sensitive search.

**Return type:** BOOLEAN

## Syntax

```
<variable> = <inputValue>.notContains(<searchValue>);
```

| Parameter       | Data type                      | Description                                      |
|-----------------|--------------------------------|--------------------------------------------------|
| `<variable>`    | BOOLEAN                        | Variable to store the boolean result (true/false) |
| `<inputValue>`  | TEXT / LIST / MAP / COLLECTION | The value to be searched within                  |
| `<searchValue>` | Any datatype                   | The value to search for inside the inputValue  |

## Examples

```deluge
/* TEXT - case-sensitive search */
products = "Zoho Creator";
boolVal = products.notContains("Creator");   // returns false
boolVal = products.notContains("CREATOR");   // returns true

/* LIST */
products = {"Creator", "CRM", "Cliq"};
boolVal = products.notContains("Books");     // returns true

/* MAP */
product_details = {"product":"Creator", "subscription":"yearly"};
boolVal = product_details.notContains("price");  // returns true

/* index-value Collection */
products = Collection();
products.insert("Creator");
products.insert("CRM");
boolVal = products.notContains("Cliq");      // returns true

/* key-value Collection */
product_details = Collection();
product_details.insert("product", "Creator");
product_details.insert("subscription", "yearly");
boolVal = product_details.notContains("subscription");  // returns false
```
