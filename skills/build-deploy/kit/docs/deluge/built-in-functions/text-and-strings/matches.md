# matches()

The **matches()** function compares a string against a regular expression (regex) and returns **True** if the string matches the pattern exactly. This function performs a case-sensitive comparison.

**Return type:** BOOLEAN

## Syntax

```deluge
<variable> = <string>.matches(<regexString>);
```

OR

```deluge
<variable> = matches(<string>, <regexString>);
```

| Parameter       | Data type | Description                                      |
|-----------------|-----------|--------------------------------------------------|
| `<variable>`    | BOOLEAN   | Variable that will store the boolean result.   |
| `<string>`      | TEXT      | The string to be matched against the regex.    |
| `<regexString>` | TEXT      | The regular expression pattern to match.     |

## Examples

```deluge
IDValue = "ID004500F";
retValue = matches(IDValue, "[A-Z]{2}[0-9]{6}[A-Z]"); // returns true

num = "$345.78";
ret = matches(num, "\\$[0-9]+\\.[0-9]{2}"); // returns true

useremail = "jane2023@zylker.com";
format_check = matches(useremail, "[a-z 0-9]+\\@[a-z]+\\.[a-z]+"); // returns true
```
