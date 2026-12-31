# Custom API DS

Custom APIs expose application Deluge functions to external systems via HTTP endpoints. Only super admins and admins can create and manage them. Available across all Creator plans (invoke limits vary by subscription).

---

## Top-Level Structure

```
api <linkName>
{
    display name = "<displayName>"      // optional
    description  = "<description>"      // optional
    method       = GET | POST | PUT | DELETE
    content type = application/json | multipart/form-data   // POST/PUT only
    argument type = "Key and Value" | "Entire JSON"         // POST/PUT only
    authentication = OAuth2 | Public_Key
    scope = "Admin only" | "Selective users" | "All users" | "Portal users"

    API status codes                    // omit to use Default Standard responses
    (
        custom
        (
            response codes = <code1>, <code2>
            status code    = <httpStatus>
        )
        custom
        (
            response codes = <code3>
            status code    = <httpStatus>
        )
    )

    actions
    (
        <appLinkName>.<function>(<params>);               // Default namespace
        // OR
        <appLinkName>.<namespace>.<function>(<params>);  // non-Default namespace
    )
}
```

---

## Field Reference

### Basic Details

| Attribute        | Value / Notes |
|------------------|---------------|
| `api <linkName>` | Identifier used in the endpoint URL. No special characters (`!@#$%^&*.>`). Derived from display name. |
| `display name`   | Human-readable label shown in the Microservices module. Optional. |
| `description`    | Purpose of the API. Optional; maximum 200 words. |

### Request Configuration

| Attribute        | Values | Notes |
|------------------|--------|-------|
| `method`         | `GET` \| `POST` \| `PUT` \| `DELETE` | HTTP verb for the endpoint. |
| `content type`   | `application/json` \| `multipart/form-data` | POST and PUT only. `multipart/form-data` supports binary/file uploads but does not support nested data. |
| `argument type`  | `"Key and Value"` \| `"Entire JSON"` | POST and PUT only. `"Entire JSON"` requires a single string argument in the function. |
| `authentication` | `OAuth2` \| `Public_Key` | `OAuth2` is the default. `Public_Key` requires appending `?publickey=<value>` to the endpoint URL. |
| `scope`          | `"Admin only"` \| `"Selective users"` \| `"All users"` \| `"Portal users"` | Determines who can invoke the API. `"Portal users"` restricts invocation to widget-only calls. Changing away from `"Selective users"` removes previously added users. |

### API Status Codes

Omit the `API status codes` block to use the **Default Standard** response codes automatically.

When present, use one or more `custom ( )` sub-blocks:

| Attribute        | Value / Notes |
|------------------|---------------|
| `response codes` | Comma-separated list of 1–4 digit codes (range 1–9999). No special characters. Maximum 50 response codes per status code. |
| `status code`    | HTTP status code returned for those response codes (range 100–599). |

### Actions

The `actions ( )` block calls the Deluge function that runs when the API is invoked:

```
actions
(
    <appLinkName>.<function>(<params>);               // Default namespace
    // OR
    <appLinkName>.<namespace>.<function>(<params>);  // non-Default namespace
)
```

- `appLinkName` — link name of the Creator application.
- `namespace` — omit when the function belongs to `Default`; include only for non-Default namespaces.
- `function` — name of the Deluge function to execute.
- `params` — arguments passed to the function.

> **Mandatory:** The function reference inside `actions ( )` must end with a semicolon (`;`).

> **Note:** Java and Node.js cloud functions cannot be used as custom API actions.

---

## File Path

Each `api` block is written to its own file:

```
library/custom-apis/<linkName>.ds
```

When writing multiple APIs in one block, the agent should still write each `api` block as a separate file under `library/custom-apis/`.

---

## Endpoint URL

The endpoint is auto-generated from the link name:

```
https://www.zohoapis.com/creator/custom/<adminName>/<linkName>
```

---

## Authentication Invocation

| Auth type    | How to call |
|--------------|-------------|
| `OAuth2`     | Include a valid OAuth token in the `Authorization` header. |
| `Public_Key` | Append `?publickey=<value>` as a query parameter. |

---

## Examples

### Minimal — GET with OAuth2, default response codes

```
api get_order_status
{
    display name   = "Get Order Status"
    method         = GET
    authentication = OAuth2
    scope          = "All users"
    actions
    (
        OrdersApp.getOrderStatus(orderId);
    )
}
```

### POST with custom status codes and Public Key auth

```
api create_order
{
    display name   = "Create Order"
    description    = "Creates a new order record and returns the order ID."
    method         = POST
    content type   = application/json
    argument type  = "Key and Value"
    authentication = Public_Key
    scope          = "Admin only"
    API status codes
    (
        custom
        (
            response codes = 2000, 2100
            status code    = 200
        )
        custom
        (
            response codes = 3000
            status code    = 302
        )
        custom
        (
            response codes = 4001
            status code    = 400
        )
    )
    actions
    (
        OrdersApp.createOrder(customerName, items, totalAmount);
    )
}
```

### Multiple APIs in one block

```
api fetch_users
{
    method         = GET
    authentication = OAuth2
    scope          = "Admin only"
    actions
    (
        MyApp.fetchAllUsers();
    )
}
```

```
api update_user
{
    method         = PUT
    content type   = application/json
    argument type  = "Key and Value"
    authentication = OAuth2
    scope          = "Selective users"
    actions
    (
        MyApp.updateUser(userId, payload);
    )
}
```

### GET with non-Default namespace

```
api get_report_summary
{
    method         = GET
    authentication = OAuth2
    scope          = "Admin only"
    actions
    (
        ReportsApp.Analytics.getSummary(reportId);
    )
}
```

---

## Constraints and Limits

| Constraint           | Detail |
|----------------------|--------|
| Link name characters | No special characters: `!@#$%^&*.>` |
| Response code range  | 1–9999 (no special characters) |
| Response code digits | Maximum 4 digits |
| Status code range    | 100–599 |
| Max response codes   | 50 per status code |
| Log retention        | Default view: last 30 days; maximum accessible: 60 days |
| Unsaved changes      | Auto-saved as drafts |
| Function restriction | Java and Node.js cloud functions cannot be used |
| Creator permission   | Only super admins and admins can create/manage custom APIs |

---

## Management

| Action              | Notes |
|---------------------|-------|
| **Edit**            | Modify any field through the Custom API builder. |
| **Disable / Enable**| Disabled APIs return empty responses and do not count as API hits. |
| **Delete**          | Removes the API from Microservices; the associated Deluge function is not deleted. |
| **User management** | Add or remove specific users when scope is `"Selective users"`. |
| **Filter by state** | Filter the list by `enabled`, `disabled`, or `draft` status. |

---

## Logs

API invocation logs are accessible from the Custom API detail view. Logs track:
- Invoking user
- Timestamp
- Status code returned
- Success / failure status

Viewable in daily, weekly, or monthly intervals. Accessible only by super admins and admins.
