# invokeAPI Task

The **invokeAPI task** in Zoho Deluge is an HTTP client for performing HTTP requests to access and modify data across various Zoho services using their APIs. Unlike the [invokeURL task](invokeurl-task.md), which requires the full URL, invokeAPI needs only the API path — it automatically resolves the service domain based on the data center.

**Important notes:**

- The task throws a **"socket timeout error"** if the API takes more than **40 seconds** to respond.
- Default **connection timeout** is **10 seconds**; **connection request timeout** is **5 seconds**.
- File downloads are supported up to **5 MB** in Zoho Creator and up to **15 MB** in other Zoho services.

## Syntax

```
response = invokeapi
[
  service:<service_name>
  path:<path_value>
  type:<type_value>
  parameters:<parameters_value>
  body:<body_value>
  headers:<headers_value>
  connection:<connection_name>
  response-format:<response_format_value>
  response-decoding:<encoding_format_value>
];
```

| Parameter               | Data type          | Description                                                                                      |
|------------------------|--------------------|--------------------------------------------------------------------------------------------------|
| `<response>`           | KEY-VALUE / FILE / TEXT / LIST | Variable to store the response returned by the API call.                                         |
| `<service_name>`       | TEXT               | Name of the Zoho service to access. Allowed values: zohocrm, zohobooks, zohoinvoice, zohobilling, zohoinventory, zohobookings, zohocreator, zohoworkdrive. |
| `<path_value>`         | TEXT               | API path excluding the base URL. For example, for "https://www.zohoapis.com/crm/v3/Leads", path is "/crm/v3/Leads". |
| `<type_value>` (optional) | Constant           | HTTP method: GET, POST, PUT, PATCH, DELETE, OPTIONS. Default: GET. OPTIONS checks allowed server actions without sending data. |
| `<parameters_value>` (optional) | TEXT / KEY-VALUE  | Query parameters appended to the URL for filtering or processing.                                |
| `<body_value>` (optional) | TEXT / FILE / KEY-VALUE | Request body content. Supports content types: text/plain, application/x-www-form-urlencoded, multipart/form-data, application/json, application/octet-stream. JSON data must be converted to TEXT using `toString()`. |
| `<headers_value>` (optional) | KEY-VALUE          | HTTP headers to include in the request.                                                         |
| `<connection_name>`    | TEXT               | Name of the connection configured for the service. Optional only for services other than Zoho Creator if calling within the same service; always supply it for any other Zoho service call: the built-in connection for that service if `fetchAllConnector` lists it, else the built-in `zoho_oauth` connection (see [connections/index](../../connections/index.md)). |
| `<response_format_value>` (optional) | TEXT               | Format of the response: FILE, COLLECTION, STRING, NONE, DEFAULT. Default: DEFAULT. NONE means no response returned. |
| `<encoding_format_value>` | TEXT               | Character encoding for decoding the response. Default: UTF-8. See allowed values in [Supported encoding schemes](invokeurl-task.md#supported-encoding-schemes). |

### Response object functions

- `<response>.status` — returns the HTTP status code of the response.
- `<response>.headers` — returns the HTTP headers of the response.

### Format to send key-value data in request body

- **FILE:** Only file objects returned by invokeAPI or invokeURL tasks, or converted using `toFile()`, can be sent.

  ```
  <variable> = {{"param-name": <key>, "param-value": <File>}};
  ```

- **TEXT / MAP:**

  ```
  <variable> = {{"param-name": <key>, "param-value": <value>, "content-type":"<content_type_value>", "encoding-type":"<encoding_type_value>"}};
  ```

- **LIST** (list of key-value pairs with values as FILE, TEXT, or MAP):

  ```
  list_variable = List();
  list_variable.add({"param-name": <key>, "param-value": <File_1>});
  list_variable.add({"param-name": <key>, "param-value": <File_2>});
  list_variable.add({"param-name": <key>, "param-value": <text_value>, "content-type":"<content_type_value>", "encoding-type":"<encoding_type_value>"});
  list_variable.add({"param-name": <key>, "param-value": <map_value>, "content-type":"<content_type_value>", "encoding-type":"<encoding_type_value>"});
  ```

If `content-type` and `encoding-type` are not specified, defaults are `text/plain` and `UTF-8` respectively.

## Examples

### Example 1: Fetch service details from Zoho Bookings

```deluge
response = invokeapi
[
  service: ZohoBookings
  path: "bookings/v1/json/services"
  type: GET
  connection: "bookings_connection"
];

info response;
```

### Example 2: Create a sales order in Zoho Books

```deluge
// Prepare item details
item = Map();
item.put("item_id", 205788000000122285);
item.put("rate", 120);
item.put("name", "Hard Drive");
item.put("description", "500GB, USB 2.0 interface 1400 rpm, protective hard case.");

// Add item to list
item_list = List();
item_list.add(item);

// Prepare sales order data
data = Map();
data.put("customer_id", 205788000000127011);
data.put("line_item", item_list);

// Invoke API to create sales order
response = invokeapi
[
  service: ZohoBooks
  path: "/books/v3/invoices"
  type: POST
  parameters: {"organization_id": "10xxx59"}
  body: data
  headers: {"content-type": "application/x-www-form-urlencoded"}
  connection: "zohobooks_connection"
];

info response.status;
```

### Example 3: Update a contact in Zoho Inventory

Update the billing address of a contact in Zoho Inventory:

```deluge
// JSON object for address
Address = {
  "attention": "Mr.John",
  "address": "4900 Hopyard Rd",
  "street2": "Suit 310",
  "city": "Pleasanton",
  "state": "California",
  "zip": 94588,
  "country": "U.S.A"
};

// Map the address JSON with shipping_address key
address_map = Map();
address_map.put("shipping_address", Address);

// Invoke API to update contact
response = invokeapi
[
  service: ZohoInventory
  path: "/inventory/v1/contacts/4600xxxxx026049"
  type: PUT
  parameters: {"organization_id": "10234695"}
  body: address_map.toString()
  headers: {"content-type": "application/json"}
  connection: "zohoinventory_connection"
];

info response.headers;
```

JSON body is converted to TEXT via `toString()` before sending.

## Response Format

The standard response is returned as:

```json
{
  "responseText": "Example.png"
}
```

Get response headers via `response.headers`:

```json
{
  "date": "Wed, 23 Oct 2019 10:03:31 GMT",
  "server": "Apache",
  "content-length": "159500",
  "expires": "Wed, 23 Oct 2019 16:03:31 GMT",
  "x-endurance-cache-level": "2",
  "x-cache-lookup": "MISS from 172.30.232.40:3128",
  "via": "1.1 172.30.232.40 (squid/4.1)",
  "last-modified": "Wed, 04 May 2016 01:44:18 GMT",
  "content-type": "image/png",
  "connection": "keep-alive",
  "x-cache": "MISS from 172.30.232.40",
  "accept-ranges": "bytes",
  "cache-control": "max-age=21600"
}
```

Get response status code via `response.status` (e.g., `200`).

## Related Links

- [invokeURL task for API calls](invokeurl-task.md)
- [invokeAction task](invokeaction-task.md) — strongly-typed calls to connector-defined actions
- [Connections](../../connections/connections.md)
