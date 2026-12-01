# compress

The **compress** function compresses one or more files into a single ZIP file with a **.zip** extension.

**Return Type:** FILE

> **Note:**
> The resulting ZIP file cannot exceed **2 MB** in size.

>  In Zoho Creator, this function can only be applied to files fetched using the `invokeUrl` task, not on files fetched from Zoho Creator fields.

## Syntax

```
<variable> = <files>.compress([<compressed_file_name>]);
```

| Parameter | Data Type | Description |
|-----------|-----------|-------------|
| `<files>` | FILE / LIST / KEY-VALUE | Files to be compressed. Single file: FILE. Multiple files: LIST. Directory structure: KEY-VALUE map where keys are file or directory names and values are FILE objects or nested KEY-VALUE maps. |
| `<compressed_file_name>` (optional) | TEXT | Name of the compressed file. Ensure the name does not contain restricted characters. |


## Examples

### Compress a single file

```deluge
file1 = invokeUrl
[
   url: "http://www.africau.edu/images/default/sample.pdf"
   type: GET
];

zip_file = file1.compress("compressed_file");
```

### Compress multiple files

```deluge
file1 = invokeUrl
[
   url: "http://www.africau.edu/images/default/sample.pdf"
   type: GET
];

file2 = invokeUrl
[
   url: "https://upload.wikimedia.org/wikipedia/commons/a/a7/Blank_image.jpg"
   type: GET
];

filesList = List();
filesList.add(file1);
filesList.add(file2);

zip_file = filesList.compress("compressed_file");
```

### Compress files in a directory structure

Directory 1 contains File 1 and Directory 2. Directory 2 contains File 2.

```deluge
file1 = invokeUrl
[
   url: "http://www.africau.edu/images/default/sample.pdf"
   type: GET
];

file2 = invokeUrl
[
   url: "https://upload.wikimedia.org/wikipedia/commons/a/a7/Blank_image.jpg"
   type: GET
];

directory2 = Map();
directory2.put(file2.getfilename(), file2);

directory1 = Map();
directory1.put(file1.getfilename(), file1);
directory1.put("Directory 2", directory2);

zip_file = directory1.compress("Directory 1");
```
