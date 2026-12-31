# rank

The **rank** function determines the position of a specified numerical value within a collection of numbers. By default, it sorts the collection in descending order and returns the rank of the given element. You can optionally specify ascending order for ranking.

**Return type:** NUMBER / DECIMAL

## Syntax

```
<variable> = <collection>.rank(<number>, [<sort_order>]);
```

| Parameter       | Data type       | Description                                                                                   |
|-----------------|-----------------|-----------------------------------------------------------------------------------------------|
| `<variable>`    | NUMBER          | Variable which contains the rank of the requested element.                                   |
| `<collection>`  | COLLECTION      | The collection of numerical values.                                                          |
| `<number>`      | NUMBER / DECIMAL| The numerical value for which the rank has to be determined.                                 |
| `<sort_order>` (optional) | TEXT    | Determines sorting order. Defaults to descending. Use `"asc"` (case-insensitive) for ascending order. |

## Examples

```
marks = Collection(300,455,124,926,780);
order = marks.rank(300); // order is 4

marks = Collection(120.12,65,300.46,600.25,80.5);
order = marks.rank(80.5, "asc"); // order is 2 (ascending order)

marks = Collection(120.12,65,300.46,600.25,80.5);
order = marks.rank(100); // Runtime error: element not found in collection
```
