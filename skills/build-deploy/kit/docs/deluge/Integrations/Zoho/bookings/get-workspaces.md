# Get Workspaces

Fetches all workspaces from your Zoho Bookings account.

## Syntax

```
<response> = zoho.bookings.getWorkspaces(<connection>);
```

All parameters are mandatory.

| Parameter | Data type | Description |
|-----------|-----------|-------------|
| `<response>` | KEY-VALUE | Holds the response with the list of workspaces. |
| `<connection>` | TEXT | Name of the Zoho OAuth connection. |

## Example

```deluge
response = zoho.bookings.getWorkspaces("bookings_oauth_connection");
```

## Response

Success:
```json
{
  "response": {
    "returnvalue": {
      "data": [
        {"id": "3883482176006010", "name": "Soft skills"},
        {"id": "3883482176006106", "name": "Computer courses"}
      ]
    },
    "status": "success"
  }
}
```
