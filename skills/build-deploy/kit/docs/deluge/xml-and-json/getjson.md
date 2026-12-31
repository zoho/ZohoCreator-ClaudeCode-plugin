# getJSON

The **getJSON** function retrieves values from JSON formatted text or a key-value collection by specifying a key.

**Return type:** Depends on the data type of the value associated with the specified key.

## Syntax

```
<variable> = <input>.getJson(<key>);
```

| Parameter    | Data type         | Description                                                                                                      |
|--------------|-------------------|------------------------------------------------------------------------------------------------------------------|
| `<variable>` | Any data type      | Variable that holds the returned value.                                                                          |
| `<input>`    | TEXT or KEY-VALUE | The JSON formatted text or key-value collection. **Note:** If the input is not in JSON format or a key-value collection, a runtime error is thrown. |
| `<key>`      | Primitive data types      | The key whose value needs to be returned. If not found, `null` is returned.                                      |

## Examples

The following example retrieves the ID of an employee from a JSON string:

```
employeeDetail = "{\"response\" : {\"employee\": {\"id\" : \"EMP-001\", \"role\" : \"Developer\"}}}";   
info employeeDetail.getJSON("response").getJSON("employee").getJSON("id"); // returns EMP-001
```

The following example retrieves the IDs of all employees as a collection from a JSON string:

```
resp =  "{\"data\" : [{\"Id\":1, \"firstname\":\"John\", \"lastName\":\"Day\"},  {\"Id\":2, \"firstname\":\"Patricia\",\"lastname\":\"Boyle\"}]}";
employeeList = resp.getJson("data");

idList = Collection();
for each employee in employeeList
{
    idList.insert(employee.getJson("Id"));
}
info idList; // returns 1,2
```
