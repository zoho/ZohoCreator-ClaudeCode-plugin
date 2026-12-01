# getFieldValue()

The **getFieldValue()** function in Zoho Creator is used to retrieve the value of a specified field from a record or a collection of records. This function is useful for accessing field data dynamically within workflows or scripts.

**Return Type:** STRING

## Syntax

```deluge
<variable> = getFieldValue(<fieldLinkName>);
```

This syntax is applicable only for form workflows.

OR

```deluge
<variable> = <collectionVariable>.getFieldValue(<fieldLinkName>);
```

This syntax can be used in any workflows and functions as well.

| Parameter | Data type | Description |
|-----------|-----------|-------------|
| `<variable>` | STRING | Variable which will contain the returned value. |
| `<fieldLinkName>` | FIELD | Link name of the field whose value will be returned. |
| `<collectionVariable>` | Form collection | A collection variable which holds records fetched using the fetch records task. |

## Example 1: Fetch every field value of the current form (form workflow syntax)

```deluge
values = Map();
for each field in getFieldNames()
{
    values.put(field, getFieldValue(field));
}
info values;
```

## Example 2: Fetch field values from a collection (collection-based syntax)

```deluge
listVar = List();
collectionVar = Registrations[Email == "john@zylker.com"];
for each rec in collectionVar
{
    fieldName = rec.getFieldValue("PhoneNumber");
    listVar.add(fieldName);
}
```
