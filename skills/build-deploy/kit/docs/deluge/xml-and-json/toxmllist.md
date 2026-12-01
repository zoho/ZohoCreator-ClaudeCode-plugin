# toXmlList

The **toXmlList** function converts XML text into a list of elements based on a specified key or XPath expression (using **executeXpath**). It is useful for extracting multiple elements from an XML structure and working with them as a list in your Deluge script.

###### Return Type: LIST

## Syntax

```
<variable> = <text>.toXmlList();
```

| Parameter  | Data type | Description                                  |
|------------|------------|----------------------------------------------|
| <variable> | LIST       | Variable that will contain the converted list. |
| <string>   | TEXT       | The XML text whose elements will be returned as a list. |

## Examples

```
xmlResponse = invokeurl
[
    url: "https://www.w3schools.com/xml/cd_catalog.xml"
    type: GET
]; // gets an XML response

info xmlResponse.executexpath("/CATALOG/CD").toXmlList(); // converts the elements in the given node into a list
```
