# XML Decode

The **xmlDecode** function renders all XML entities in the input string as their corresponding XML characters.

**Return type:** TEXT

**Note:** This function supports all XML tags up to the latest XML version.

## Syntax

```
<response> = <data>.xmlDecode();
```

or

```
<response> = xmlDecode(<data>);
```

| Parameter | Data Type | Description                                        |
|-----------|-----------|-----------------------------------------------------|
| `<data>`  | TEXT      | The input XML text containing encoded XML entities |

## Example 1: Decode a text with XML entities to XML

```
response = xmlDecode("Your order is ready&lt;br /&gt;Thank you.");
```

`response` will contain: **Your order is ready<br />Thank you.**
