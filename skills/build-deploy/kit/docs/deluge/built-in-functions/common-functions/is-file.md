# isFile

The **isFile** function verifies whether a given file object is a valid file stored in the cloud. It returns `true` if the object is a valid cloud file, and `false` otherwise.

**Note:** In Zoho Creator, this function works only on files fetched using the [invokeUrl](http://www.zoho.com/deluge/help/deluge-invoke-url.html) task, not on files fetched directly from Zoho Creator fields.

**Return type:** BOOLEAN

## Syntax

```deluge
<variable> = <file_object>.isFile();
```

or

```deluge
<variable> = isFile(<file_object>);
```

| Parameter       | Data type | Description                                                                                                                                              |
|-----------------|-----------|----------------------------------------------------------------------------------------------------------------------------------------------------------|
| `<variable>`    | BOOLEAN   | Variable to store the returned boolean value.                                                                                                            |
| `<file_object>` | Any       | The file object fetched from the cloud or web. Learn more about fetching files from the web [here](https://www.zoho.com/deluge/help/web-data/invokeurl-task.html). |

## Examples

```deluge
file_object = invokeUrl
[
    url: "http://www.thenonlinearpath.com/wp-content/uploads/2016/05/GoodVibesOnly.png"
    type: GET
];
if(file_object.isFile()){
    // Do something
}
```
