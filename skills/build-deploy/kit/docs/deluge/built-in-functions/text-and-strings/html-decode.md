# HTML Decode

The **htmlDecode** function renders all HTML entities in the input string as their corresponding HTML characters, useful for rendering encoded HTML text properly.

**Return type:** TEXT

**Note:** This function supports HTML entities up to the **HTML 4** version.

## Syntax

```
<response> = <data>.htmlDecode();
```

or

```
<response> = htmlDecode(<data>);
```

| Parameter | Data Type | Description                                               |
|-----------|-----------|-----------------------------------------------------------|
| `<data>`  | TEXT      | The input text containing encoded HTML entities to decode |

## Example 1: Decode a text with HTML entities to HTML


```
response = htmlDecode("Your order is ready&lt;br /&gt;Thank you.");
```

`response` will contain: **Your order is ready<br />Thank you.**
