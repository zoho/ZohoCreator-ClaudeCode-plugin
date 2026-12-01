# Conditional Operators

Conditional operators compare values or combine boolean conditions to evaluate criteria.

## Relational Operators

Relational operators compare two values and return a boolean result.

| Operator | Description | Example |
|----------|-------------|---------|
| `<` | Less than | `(1 < 2)` → `true` |
| `>` | Greater than | `(1 > 2)` → `false` |
| `<=` | Less than or equal to | `(1 <= 2)` → `true` |
| `>=` | Greater than or equal to | `(1 >= 2)` → `false` |
| `==` | Equal to | `(1 == 2)` → `false` |
| `!=` | Not equal to | `(1 != 2)` → `true` |
| `is` | Equal-to alias used in criteria for matching null, date-time keywords (today, tomorrow, yesterday, now), and similar values. | `Due_Date is today` |
| `is not` | Not-equal alias used in criteria for null checks and date-time keywords. | `Status is not null` |
| `in` | True if the left expression matches any value in the given list. | `state in {"California", "Texas"}` |
| `not in` | True if the left expression does not match any value in the given list. | `state not in {"California", "Texas"}` |

### Applicable Data Types

| Operator | Supported types |
|----------|-----------------|
| `<`, `>`, `<=`, `>=`, `!=` | Number, Decimal, Date-Time |
| `==` | Number, Decimal, Date-Time, Text |
| `is`, `is not` | Text, Number, Decimal, Date-Time |
| `in`, `not in` | Text, Number, Decimal, Date-Time (as list values) |

### Built-in functions used as operators in criteria

| Operator | Description | Example |
|----------|-------------|---------|
| `contains` | True if the field's value contains the given text. | `field.contains("Texas")` |
| `startsWith` | True if the field's value starts with the given text. | `field.startsWith("Pro")` |
| `endsWith` | True if the field's value ends with the given text. | `file.endsWith(".pdf")` |
| `equalsIgnoreCase` | Case-insensitive text comparison. Preferred over `==` for case-insensitive matches. | `field.equalsIgnoreCase("ZOHO")` |
| `isEmpty` | True if the field has no value. | `field.isEmpty()` |

## Logical Operators

Logical operators combine multiple boolean conditions to form complex criteria.

| Operator | Description | Truth table |
|----------|-------------|-------------|
| `&&` (AND) | True only if both conditions are true. | `true && true` → `true`; `true && false` → `false`; `false && false` → `false` |
| `\|\|` (OR) | True if at least one condition is true. | `true \|\| false` → `true`; `false \|\| false` → `false` |
| `!` (NOT) | Negates a condition. | `!true` → `false`; `!false` → `true` |

### Precedence

- Expressions inside parentheses are evaluated first (innermost first).
- When the same operator appears multiple times, evaluation goes left to right.
- Operator precedence order varies by service:

| Service | Precedence (highest → lowest) |
|---------|-------------------------------|
| All Zoho services except Zoho Creator | NOT > AND > OR |
| Zoho Creator | NOT > OR > AND |

**Note:** Efforts are underway to unify precedence order across Zoho Creator and other Zoho services.

## Applicable Operators by Zoho Creator Field Type

| Data Type | Creator Fields | Supported Operators | Notes |
|-----------|----------------|---------------------|-------|
| Text | Name, Email, Address, Phone, Single Line, Multi Line, Drop Down, Radio, Rich Text, Image, URL, Signature, File Upload, Audio, Video, Users, Integration, Keyword Extraction, Sentiment Analysis, Object Detection, Text Analysis | `==`, `!=`, contains, does not contain, starts with, ends with, is null, is not null | File Upload, Audio, Video, Signature: file name used for comparison. Image: image URL used for comparison. |
| Number | Auto Number, Lookup, Dropdown/Radio, Number, ID | `<`, `>`, `<=`, `>=`, `==`, `!=`, is null, is not null | Lookup fields use the record ID (number) for comparison. |
| Decimal | Percent, Currency, Decimal | `<`, `>`, `<=`, `>=`, `==`, `!=`, is null, is not null | |
| Boolean | Decision Box | `==`, `!=` | |
| List | Checkbox, Multi Select, Lookup-Multiselect, Lookup-Checkbox | `==`, `!=` | Checkbox/Multi Select: comparison with text returns true if text is in list; list-to-list comparison is treated as text; order matters. Lookup-Multiselect/Checkbox: stores record IDs as a list; comparing with a number returns true if the number is in the list; list-to-list comparison is treated as text; order matters. |
| Time | Time | `<`, `>`, `<=`, `>=`, `==`, `!=`, before, after, is null, is not null | When compared with Date-Time, only the time portion is considered. Cannot be compared with Date. |
| Date-Time | Date, Date-Time, Added Time, Modified Time | `<`, `>`, `<=`, `>=`, `==`, `!=`, before, after, is null, is not null, yesterday, today, tomorrow, n days ago, last n days, next n days, last week, this week, next week, n weeks ago, last n weeks, next n weeks, last month, this month, next month, n months ago, last n months, next n months, last year, this year, next year, n years ago, last n years, next n years | When Date is compared with Date-Time, only the date portion is considered. When compared with Time, only the time portion is considered. For operators with `n`, replace `n` with the required number. Examples: `Due_Date last 10 days`, `Due_Date next 30 days` |
| User | Added User, Modified User | `==`, `!=`, contains, does not contain, starts with, ends with, is null, is not null, is Adminuser, is Loginuser | |

### Notes

- **Formula** fields resolve to decimal, number, text, boolean, date-time, or time — operators applicable depend on the resolved data type.
- **Prediction** field data type changes dynamically based on the predicted value.
- **Subform** fields contain fields of varied data types; reference as `<SubForm_Name>.<SubForm_Field>`.
- **Section** fields do not collect data and have no data type.
