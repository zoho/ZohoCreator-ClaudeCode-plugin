# executeXpath

The **executeXpath()** function allows you to extract values from XML or JSON formatted text using XPath expressions. By providing the XML/JSON content and an XPath query, you can retrieve specific nodes or attributes efficiently.

###### Return Type: TEXT

## Syntax

```
<variable> = <xml/json>.executeXPath(<xpath>);
```

| Parameter    | Data type | Description                                                                                                  |
|--------------|-----------|--------------------------------------------------------------------------------------------------------------|
| <variable>   | TEXT      | Variable that will contain the returned response. |
| <xml/json>   | TEXT      | The XML or JSON formatted text from which the values of the selected node will be returned. **Note:** When using a JSON object, an additional '/root' node must be added in the XPath expression. The return value is embedded within tags represented by the specified key. |
| <xpath>      | TEXT      | The XPath expression to select the required nodes in the XML/JSON formatted text. An invalid XPath will cause a runtime error. |

## Example 1: Use XPath to fetch value from XML file

```deluge
xmlResp = invokeurl   
[   
    url : "https://www.w3schools.com/xml/cd_catalog.xml"   
    type : GET   
];   
info xmlResp.executeXPath("/CATALOG/CD/TITLE");  
```

## Example 2: Use XPath to fetch value from JSON file

```deluge
jsonResp = invokeurl   
[   
    url : "https://tools.learningcontainer.com/sample-json.json"   
    type : GET   
];   
info jsonResp.executeXPath("/root/address/city");   
// returns <city>Surat</city>
```

## Example 3: Use XPath to fetch attribute value

```deluge
text = "<a href=\"https://eg4.nic.in/jnv/DFILES/EBOOKS/IR/HarryPotter.pdf\" target=\"_blank\">Harry Potter</a>";   
info text.executeXPath("/a/@href").executeXPath("/href/text()");   
// returns https://eg4.nic.in/jnv/DFILES/EBOOKS/IR/HarryPotter.pdf  
```

## Example 4: Use XPath to fetch specific node

```deluge
xmlString = "<bookstore><book category=\"COOKING\"><title lang=\"en\">Everyday Italian</title><author>Giada De Laurentiis</author><year>2005</year><price>30.00</price></book><book category=\"CHILDREN\"><title lang=\"en\">Harry Potter</title><author>J K. Rowling</author><year>2005</year><price>29.99</price></book><book category=\"WEB\"><title lang=\"en\">Learning XML</title><author>Erik T. Ray</author><year>2003</year><price>39.95</price></book></bookstore>";   
info xmlString.executeXPath("/bookstore/book[3]").executeXPath("/book/title/text()");  
// Returns the value within the <title> tag of the 3rd node   
// returns Learning XML
```

## Example 5: Use XPath with criteria to fetch a node

```deluge
info xmlString.executeXPath("/bookstore/book[@category = 'COOKING']").executeXPath("/book/title/text()");
// Returns the value within the <title> tag of the book whose category attribute is 'COOKING'
// returns Everyday Italian
```
