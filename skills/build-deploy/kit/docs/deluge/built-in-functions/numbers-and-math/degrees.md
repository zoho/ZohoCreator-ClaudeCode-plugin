# degrees

The **degrees** function converts an angle from radians to its equivalent value in degrees. This function is useful when you need to work with angle measurements in degrees instead of radians.

**Return type:** DECIMAL

## Syntax

```
<variable> = <radians_value>.degrees();
```

OR

```
<variable> = degrees(<radians_value>);
```

### Parameters

| Parameter           | Data type       | Description                                                        |
|---------------------|-----------------|--------------------------------------------------------------------|
| `<variable>`        | DECIMAL         | Variable that will contain the converted degrees value.            |
| `<radians_value>`   | DECIMAL/NUMBER  | The angle in radians that needs to be converted into degrees.      |

## Examples

```
angle_in_radians = 6.283185307179586;
info angle_in_radians.degrees(); // Returns 360
```
