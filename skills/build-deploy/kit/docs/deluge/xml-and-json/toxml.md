# toXml

The **toXml** function converts a JSON or MAP formatted text into its equivalent XML representation. This function is useful for transforming data formats within your scripts to facilitate XML-based processing or integration.

###### Return Type: TEXT

## Syntax

```
<variable> = <text>.toXml();
```

| Parameter | Data type | Description                                  |
|-----------|-----------|----------------------------------------------|
| <variable> | TEXT      | Variable which will contain the converted XML. |
| <text>    | TEXT      | The JSON or MAP formatted text which needs to be converted to XML. |

## Examples

```
jsonText = "{Name:'Lia Shelton', OrderNo:[343,443,577]}";    
info jsonText.toXml(); 
/* returns the following XML
<root>
<OrderNo>343</OrderNo>
<OrderNo>443</OrderNo>
<OrderNo>577</OrderNo>
<Name>Lia Shelton</Name>
</root>
*/
```
