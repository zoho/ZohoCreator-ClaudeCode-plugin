# HTML Encode

The **htmlEncode** function transforms all special HTML characters in the input text into HTML entities, ensuring safe rendering in browsers and proper embedding of HTML within HTML.

**Return type:** TEXT

**Note:** This function supports up to **HTML 4**.

## Syntax

```
<response> = <data>.htmlEncode();
```

or

```
<response> = htmlEncode(<data>);
```

| Parameter | Data Type | Description                     |
|-----------|-----------|----------------------------------|
| `<data>`  | TEXT      | The HTML text to be encoded      |

## Example 1: Encode HTML text to HTML entities

```
response = htmlEncode("Your order is ready. You can track your order's status using our app.<br />Thank you.");
```

`response` will contain:  
`Your order is ready. You can track your order's status using our app.&lt;br /&gt;Thank you.`
