# toFile

The **toFile** function takes any content and creates a file object with the specified name and extension. It is not a utility to create files of a desired type — it only wraps content inside a file object, so the resulting file may appear broken or corrupted if inappropriate content is supplied.

**Return Type:** FILE

> **Note:**
> - It is advisable to use file objects from the cloud directly; use this function only when such options are unavailable.
> - For all Zoho services other than Zoho Creator, the input value limit is **50 MB**.

>  In Zoho Creator, the input value cannot exceed **5 MB**. Some older accounts may allow up to **50 MB**, but this will be reduced eventually without impacting existing scripts.

## Syntax

```
<variable> = <value>.toFile(<file_name>);
```

| Parameter | Data Type | Description |
|-----------|-----------|-------------|
| `<value>` | TEXT / COLLECTION | The content to be converted into a file object. |
| `<file_name>` | TEXT | The name of the file including its extension. |


## Example

Convert collection content into a file object.

```deluge
changes = collection();
changes.insert("Provide UI builder");
changes.insert("insert different layouts");
changes.insert("introduce different font families");
file_object = changes.toFile("feedback");
info file_object;
```
