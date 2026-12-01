# nthSmallest

The **nthSmallest** function retrieves the nth smallest numerical value from a collection. It sorts the collection in ascending order and returns the value at the specified position, where the index starts at 1.

**Note:**
- The index argument cannot be greater than the size of the collection.
- The index argument starts from 1.

**Return type:** NUMBER / DECIMAL

## Syntax

```
<variable> = <numberCollection>.nthSmallest(<number>);
```

| Parameter          | Data type       | Description                                                  |
|--------------------|-----------------|--------------------------------------------------------------|
| `<variable>`       | NUMBER          | Variable to store the nth smallest value from the collection.|
| `<numberCollection>` | COLLECTION      | Collection of numerical values (NUMBER and DECIMAL).          |
| `<number>`         | NUMBER / DECIMAL| The rank of the numerical value to retrieve from the collection.|

## Examples

```
marks = {300, 455, 124, 926, 780};
result = marks.nthSmallest(2);
info result; // Returns 300
```
