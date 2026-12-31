# getFieldNames()

The **getFieldNames()** function in Zoho Creator returns the link names of all the fields in a form. This function is useful for retrieving metadata about form fields, either directly or from a collection of records.

**Return Type:** LIST

## Syntax

```deluge
<variable> = getFieldNames();
```

This syntax is applicable only for form workflows.

OR

```deluge
<variable> = <collectionVariable>.getFieldNames();
```

This syntax can be used in any workflows and functions as well.

| Parameter | Data type | Description |
|-----------|-----------|-------------|
| `<variable>` | LIST | Variable which will contain the returned list of field link names. |
| `<collectionVariable>` | Form collection | A collection variable which holds records fetched using the fetch records task. |

## Example 1: Iterate through all field link names of the form (form workflow syntax)

```deluge
for each fieldName in getFieldNames()
{
    info fieldName;
}
```

## Example 2: Fetch field link names from a collection (collection-based syntax)

```deluge
collectionVar = Registrations[Email == "john@zylker.com"];
fieldNames = collectionVar.getFieldNames();
```
