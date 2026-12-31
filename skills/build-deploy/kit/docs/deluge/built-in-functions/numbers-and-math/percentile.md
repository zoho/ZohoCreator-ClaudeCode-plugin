# percentile

The **percentile** function calculates the nth percentile value from a collection of numerical data. It returns the value below which a given percentage of the data falls, helping to understand the distribution of values within the collection.

**Return type:** NUMBER/DECIMAL

## Syntax

```
<variable> = <collection>.percentile(<n>);
```

| Parameter    | Data type          | Description                                                                                      |
|--------------|--------------------|------------------------------------------------------------------------------------------------|
| <variable>   | NUMBER/DECIMAL     | Variable that will contain the calculated percentile value.                                    |
| <collection> | COLLECTION         | The collection of numbers/decimals or text containing numbers/decimals whose percentile is calculated. <br>**Note:** If the collection contains alphanumeric elements, a runtime error will occur. |
| <n>          | NUMBER/DECIMAL     | The nth percentile to calculate. <br>- Can be a number or decimal. <br>- Must be within the range 0 (exclusive) to 100 (inclusive). |

## Examples

Consider a collection of numerical values. Calculate the 50th percentile of the collection:

```
marks = Collection(300, 455, 124, 926, 780);
info marks.percentile(50); // returns 455
```