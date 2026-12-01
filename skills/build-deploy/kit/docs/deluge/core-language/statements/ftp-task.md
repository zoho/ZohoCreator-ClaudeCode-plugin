# FTP task

The FTP task in Deluge enables you to upload and download files to and from an FTP server, allowing integration of external file data into your Zoho services. Files up to 5 MB can be downloaded. This task is not applicable in Zoho Flow.

## Syntax

```
response = ftp
[
action: action_type
host: host_name
port: port_number
path: path_value
files: file_name
connection: connection_name
];
```

| Parameter | Data type | Description |
|-----------|-----------|-------------|
| `<response>` | KEY-VALUE / FILE / TEXT / LIST | Variable that will contain the response returned after the operation. |
| `<action_type>` | TEXT | Action to perform on the server. Allowed values: `upload`, `download`. |
| `<host_name>` | TEXT | Domain name of the FTP server. |
| `<port_number>` | NUMBER | Port number of the server. Default: 21. |
| `<path_value>` | TEXT | URL path to access, excluding the base URL (e.g., `"/myftpserver.example.com"`). Must start with `/`. If omitted, the root directory is used. |
| `<file_object>` | TEXT | File object to be uploaded. Mandatory for upload actions. |
| `<connection_name>` | TEXT | Name of the connection configured to access the FTP server. |

## Examples

### Upload File to FTP Server

```deluge
uploadFtp = ftp
[
    action : upload
    host : "ftp.examplehost.com"
    port : 21
    path : "/home/uploads/"
    files : textFile
    connection : "ftp_connection"
];
info uploadFtp;
```

### Download File from an FTP Server

```deluge
downloadFtp = ftp
[
    action : download
    host : "ftp.examplehost.com"
    port : 21
    path : "/home/uploads/example.png"
    connection : "ftp_connection"
];
info downloadFtp;
```

## Response Format

Standard response:

```json
{
  "responseText": "Example.png"
}
```

Response indicating success with status code:

```
File has been uploaded successfully
226
```
