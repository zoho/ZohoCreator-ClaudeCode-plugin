# atan2()

The **atan2()** function calculates the angle in radians between the positive x-axis and the line connecting the origin (0,0) to a specified point (x, y).

**Return type:** NUMBER

## Syntax

```
<variable> = atan2(<y-axis>, <x-axis>);
```

or

```
<variable> = <y-axis>.atan2(<x-axis>);
```

| Parameter  | Data type | Description |
|------------|-----------|-------------|
| <variable> | NUMBER    | Variable which will contain the returned value. |
| <y-axis>   | NUMBER    | The y-axis value of the point whose atan2 value is returned. |
| <x-axis>   | NUMBER    | The x-axis value of the point whose atan2 value is returned. |

## Examples

```deluge
number = 1;
atan2Value = number.atan2(2);  // returns 0.4636476090008061
```
