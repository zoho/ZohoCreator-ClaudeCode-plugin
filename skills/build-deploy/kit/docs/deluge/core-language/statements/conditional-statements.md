# Conditional statements

Conditional statements execute different actions based on whether specified criteria are met. Supported in all workflow events. Criteria is mandatory for every variant except `else`.

Variants:

- **if** — Executes actions when the criterion is met. Can be followed by `else if` and `else`.
- **else if** — Executes when the preceding `if` fails and its own criterion is met. Always preceded by `if`.
- **else** — Executes when all preceding conditions fail. Must be the last in the set.
- **conditional if** — Returns the first value if the criterion is met, otherwise the second.
- **ifNull** — Returns the second expression if the first is null, otherwise the first.

## Syntax

**if:**

```deluge
if (<criteria>)
{
  <actions>
}
```

**if / else:**

```deluge
if (<criteria>)
{
  <actions>
}
else
{
  <actions>
}
```

**if / else if:**

```deluge
if (<criteria>)
{
  <actions>
}
else if (<criteria>)
{
  <actions>
}
```

**if / else if / else:**

```deluge
if (<criteria>)
{
  <actions>
}
else if (<criteria>)
{
  <actions>
}
else
{
  <actions>
}
```

**conditional if:**

```deluge
<variable> = if (<criteria>, <success_value>, <failure_value>);
```

**ifNull:**

```deluge
<variable> = ifNull(<expression1>, <expression2>);
```

| Parameter | Description |
|-----------|-------------|
| `<criteria>` | Criteria based on which the actions will be executed. |
| `<actions>` | Action(s) to be executed when the criteria are met. Deluge tasks can be used here. |
| `<variable>` | Variable holding the returned value. |
| `<success_value>` | Value returned if the criterion is met. Can be a direct value or an expression. |
| `<failure_value>` | Value returned if the criterion is not met. Can be a direct value or an expression. |
| `<expression1>` | Expression evaluated for null. |
| `<expression2>` | Expression returned if `<expression1>` is null. |

## Examples

### Example 1: Display a message based on the day of the week

```deluge
if(zoho.currentdate.weekday() == 7)
{
  info "Today is a Holiday";
}
else if(zoho.currentdate.weekday() == 6)
{
  info "Today is a half working day";
}
else
{
  info "Today is a working day";
}
```

### Example 2: Check if a book is available or yet to arrive

```deluge
inputBook = "bloodline";
if(Books[BookName == inputBook].count() > 0)
{
  info inputBook + " is present";
}
else if(OrderedBooks[Book_Name == inputBook].count() > 0)
{
  info inputBook + " is yet to arrive";
}
```

### Example 3: Alert user to accept agreement before submitting a form

```deluge
if(!(input.Accept_Agreement))
{
  alert "Please Accept the agreement and press submit";
  cancel submit;
}
```

### Example 4: Return a value or a default if null

```deluge
name = ifNull(nameList.get(10), "Not found");
```
