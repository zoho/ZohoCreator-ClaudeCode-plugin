# nthLargest

The **nthLargest** function retrieves the nth largest numerical value from a collection of numbers. It sorts the collection in descending order and returns the value at the specified position.

**Note:**
- The index argument cannot be greater than the size of the collection.
- The index argument starts from 1.

**Return type:** NUMBER / DECIMAL

## Syntax

```
<variable> = <numberCollection>.nthLargest(<number>);
```

| Parameter          | Data type  | Description                                               |
|--------------------|------------|-----------------------------------------------------------|
| `<variable>`       | NUMBER     | Variable that stores the nth largest value from the collection. |
| `<numberCollection>`| COLLECTION | The collection of numerical values (NUMBER or DECIMAL).   |
| `<number>`         | NUMBER     | The rank of the numerical value to retrieve from the collection. |

## Examples

```
marks = Collection(300, 455, 124, 926, 780);
result = marks.nthLargest(5);
info result; // Returns 124
```
