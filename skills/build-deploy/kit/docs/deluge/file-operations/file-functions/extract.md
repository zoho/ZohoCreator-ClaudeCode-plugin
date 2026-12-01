# extract

The **extract** function extracts the contents of a zipped file fetched from the cloud.

**Return Type:** COLLECTION (key = file name as TEXT, value = file object)

> **Note:**
> - If the file is not a zip or if the zip is empty, an empty collection is returned.
> - Password-protected zip files cannot be extracted.
> - In Zoho Creator, the function can return responses up to **500 KB**; in other Zoho services supporting Deluge, it can return up to **3 MB**. Exceeding these limits results in an error.

>  In Zoho Creator, this function works only on files fetched using the `invokeUrl` task, not on files fetched from Zoho Creator fields.

## Syntax

```
<variable> = <zip_file>.extract();
```

| Parameter | Data Type | Description |
|-----------|-----------|-------------|
| `<zip_file>` | FILE | The zip file whose contents need to be extracted. |


## Examples

### Extract files from a zip fetched via URL

```deluge
zip = invokeUrl
[
    url: "https://www.learningcontainer.com/wp-content/uploads/2020/05/sample-zip-file.zip"
    type: GET
];
file_collection = zip.extract();
// Response: { "sample.txt" : <file object> }
```

### Iterate over extracted files and upload to Zoho WorkDrive

```deluge
for each file in file_collection
{
   zoho.workdrive.uploadFile(file, "imhze9e3df8XXXXXXXXXd44ff2c", file.getFileName(), true, "work");
}
```
