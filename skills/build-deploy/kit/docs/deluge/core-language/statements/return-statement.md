# Return

The `return` statement specifies the value a function sends back to its caller. It can only be used in functions that have a defined return type, and the returned value must match that type.

## Syntax

```
return <expression>;
```

| Parameter | Description |
|-----------|-------------|
| `<expression>` | The value or variable to return. Must match the function's declared return type; otherwise a runtime error occurs. |

Supported only in Custom Functions in Zoho Creator.

## Examples

### Example 1: Return a computed value

```deluge
int thisapp.CalculateDays(date sdate, date edate)
{
    days = (((edate - sdate) / 86400000)).toLong();
    return days;
}
```

### Example 2: Return early on invalid input

```deluge
string thisapp.GetGreeting(string name)
{
    if(name == "")
    {
        return "Name cannot be empty";
    }
    return "Hello, " + name;
}
```
