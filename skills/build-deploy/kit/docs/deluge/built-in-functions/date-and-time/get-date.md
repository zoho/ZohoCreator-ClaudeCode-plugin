# getDate

The **getDate** function formats a given date-time value into a readable date string and returns it as a text value.

**Return type:** TEXT

## Syntax

```
<variable> = <dateTimeValue>.getDate();
```

| Parameter | Data type | Description |
|-----------|-----------|-------------|
| `<variable>` | TEXT | Variable that will contain the formatted date value. |
| `<dateTimeValue>` | DATE-TIME / TEXT | The value to be formatted. In Zoho Creator, this must be a date-time value. In other services, it can be text or date-time. |

## Examples

```
currentDate = '17-Jan-2018 18:10:37';
info currentDate.getDate(); // Returns 17th January 2018
```
