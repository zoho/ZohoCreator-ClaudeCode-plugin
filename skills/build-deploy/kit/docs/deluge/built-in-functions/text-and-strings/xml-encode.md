# XML Encode

The **xmlEncode** function transforms all special XML characters in the input text into XML entities, ensuring the text can be safely embedded within XML documents or displayed correctly in browsers.

**Return type:** TEXT

**Note:** This function supports all XML tags up to the latest XML version.

## Syntax

```
<response> = <data>.xmlEncode();
```

or

```
<response> = xmlEncode(<data>);
```

| Parameter  | Data Type | Description                           |
|------------|-----------|---------------------------------------|
| `<data>`   | TEXT      | The XML text to be encoded            |

## Example 1: Encode XML text to XML entities

```
response = xmlEncode("Your order is ready.<br />You can track your order's status using our app. Thank you.");
```

**Output:**

```
Your order is ready.&lt;br /&gt;You can track your order&apos;s status using our app. Thank you.
```
