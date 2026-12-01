# For each index

The **for each index** task in Deluge allows you to iterate through the indices of all elements in a list. After the iteration, the loop variable holds the index of the last element in the list.

## Syntax

```
for each index <loop_variable> in <list_variable>;
```

| Parameter | Data type | Description |
|-----------|-----------|-------------|
| `<loop_variable>` | NUMBER/ LIST | Variable to hold the index of each element for each iteration. No prior declaration needed. |
| `<list_variable>` | LIST | The list variable containing the elements to be iterated. |

## Example

```deluge
colorList = {"red", "green", "blue"};
for each index colorIndex in colorList
{
    info "("+colorIndex+")"+colorList.get(colorIndex);
}
```

Output:

```
(0)red
(1)green
(2)blue
```
