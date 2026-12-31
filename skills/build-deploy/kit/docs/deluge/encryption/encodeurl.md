# encodeUrl()

The **encodeUrl()** function encodes all space and other characters that are not allowed in a URL string, returning the encoded URL as a text string. 
**Note:** This is commonly used with invokeUrl() task

**Return type:** TEXT

## Syntax

```
<variable> = encodeUrl(<urlExpression>);
```

| Parameter         | Data type | Description                                        |
|-------------------|-----------|----------------------------------------------------|
| `<variable>`      | TEXT      | Variable to store the returned encoded URL.        |
| `<urlExpression>` | TEXT      | The URL string or expression to be encoded.        |

## Examples

```deluge
myURL = "http://www.zoho.com/zohotest?name=John&country=Australia&age=101";
myEncodedURL = encodeUrl(myURL);

// returns: http%3A%2F%2Fwww.zoho.com%2Fzohotest%3Fname%3DJohn%26country%3DAustralia%26age%3D101
```
