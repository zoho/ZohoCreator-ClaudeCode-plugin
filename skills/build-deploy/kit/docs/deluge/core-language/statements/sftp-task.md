# SFTP task

The SFTP task in Deluge enables secure file transfers between your Zoho service and external servers using the SSH File Transfer Protocol. Files up to 5 MB can be downloaded. This task is not supported in Zoho Flow.

## Syntax

```
response = SFTP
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
| `<response>` | KEY-VALUE / FILE / TEXT / LIST | Variable to store the response returned from the remote server. |
| `<action_type>` | TEXT | Action to perform on the server. Allowed values: `upload`, `download`. |
| `<host_name>` | TEXT | Domain name or IP address of the remote server. |
| `<port_number>` | NUMBER | Port number of the server. Default: 22. |
| `<path_value>` | TEXT | URL path on the server (excluding base URL). For example, `"/myftpserver.example.com"`. Must start with `/`. If omitted, root directory is used. |
| `<file_object>` | TEXT | Name of the file object to upload. Mandatory for upload action. |
| `<connection_name>` | TEXT | Name of the configured connection to access the remote server. |

## Examples

### Upload File to a Remote Server

```deluge
uploadSftp = sftp
[
    action : upload
    host : "sftp.examplehost.com"
    port : 22
    path : "/exports/"
    files : monthlyreport
    connection : "sftp_connection"
];
info uploadSftp;
```

### Download File from a Remote Server

```deluge
downloadSftp = sftp
[
    action : download
    host : "ftp.examplehost.com"
    port : 22
    path : "/home/uploads/example.png"
];
info downloadSftp;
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
200
```
