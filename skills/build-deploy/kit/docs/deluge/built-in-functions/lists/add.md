# add()

The **add()** function in Deluge is used to add an element to an existing list variable. It appends the specified element to the end of the list. If a list is added as an element, it is treated as a single element within the parent list.

## Syntax

```
<listVariable>.add(<addElement>);
```

| Parameter | Data type | Description |
|-----------|-----------|-------------|
| `<listVariable>` | LIST | The list variable to which the element will be added. |
| `<addElement>` | Any datatype | The element to be added to the list. Can be a single element or a list. If a list is added, it is treated as a single element within the parent list. **Note:** Ensure the value's data type matches the declared type of the list. |

## Examples

```deluge
Products = List();
Products.add("Creator");
Products.add({"CRM", "Projects"});
// Now the list will contain {"Creator", {"CRM", "Projects"}}
```
