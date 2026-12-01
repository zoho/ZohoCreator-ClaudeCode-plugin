# Extension Properties Tasks

Manage extension properties within Zoho Cliq. These tasks are designed for use in extension handlers and allow you to get, set, and delete properties associated with Zoho Cliq extensions.

**Required scopes:** `ZohoCliq.Applications.ALL`

## Syntax

To get the value of a property:

```
<variable> = zoho.cliq.extension.getProperties(<property_key>, <connection>);
```

To set a property value:

```
<variable> = zoho.cliq.extension.setProperties(<property_key_value>, <connection>);
```

To delete a property:

```
<variable> = zoho.cliq.extension.deleteProperty(<property_key>, <connection>);
```

All parameters are mandatory.

| Parameter | Data type | Description |
|-----------|-----------|-------------|
| `<variable>` | KEY-VALUE | Holds the response returned by Zoho Cliq. |
| `<property_key>` | TEXT or LIST | Property key(s) to get or delete. For `deleteProperty`, must be TEXT. |
| `<property_key_value>` | KEY-VALUE | Key-value pair to set. Property keys may only contain characters `a-z` and underscore (`_`). |
| `<connection>` | TEXT | Zoho Cliq connection name. Mandatory when triggered from a Scheduler; optional otherwise. |

## Example

```deluge
setResponse = zoho.cliq.extension.setProperties({"username": "scottfisher"}, "ZohoCliq");

getResponse = zoho.cliq.extension.getProperties("username", "ZohoCliq");

deleteResponse = zoho.cliq.extension.deleteProperty("username", "ZohoCliq");
```

## Response

Success (`setProperties` and `getProperties`):
```json
{"username": "scottfisher"}
```

Success (`deleteProperty`):
```json
{"status": "success"}
```

Failure:

| Cause | Code | Response |
|-------|------|----------|
| Invalid property key in `setProperties` | `extra_key_found` | `{"message": "'user@name' is an extra key in the JSON Object."}` |
| Non-existent property in `getProperties` or `deleteProperty` | `extension_property_does_not_exist` | `{"message": "The username property does not exist"}` |
