# Parse Address

The **zoho.ai.parseAddress** task splits an English address (or list of addresses) into structured components such as road, house, city, district, and postcode. Maximum input length: 50,000 characters. Results may vary across runs as the AI model learns.

## Syntax

```
<response> = zoho.ai.parseAddress(<address>);
```

| Parameter    | Data Type   | Description                                              |
|--------------|-------------|----------------------------------------------------------|
| `<response>` | KEY-VALUE   | Contains the parsed address components and task status.  |
| `<address>`  | TEXT / LIST | The address or list of addresses to parse.               |

## Example 1

```deluge
response = zoho.ai.parseAddress("Estancia IT Park, GST Road, Vallancherry Village, Chengalpattu, Kanchipuram district, Tamil Nadu 603202");
```

## Example 2

```deluge
address_var = List();
address_var.add("Estancia IT Park, GST Road, Vallancherry Village, Chengalpattu, Kanchipuram district, Tamil Nadu 603202");
address_var.add("6800 Burleson Rd Building 310, Suite 200, Austin, TX 78744, USA");

response = zoho.ai.parseAddress(address_var);
```

## Response Format

### Success Response

```json
{
  "data": {
    "items": [
      {
        "road": "gst road vallancherry village",
        "city": "chengalpattu",
        "state_district": "kanchipuram district",
        "postcode": "603202",
        "state": "tamil nadu",
        "house": "estancia it park"
      },
      {
        "country": "usa",
        "unit": "suite 200",
        "road": "burleson rd building",
        "city": "austin",
        "postcode": "78744",
        "house_number": "310",
        "state": "tx"
      }
    ]
  },
  "message": "OK",
  "status": 200
}
```

### Failure Response

| Cause                | Code | Response                                                |
|----------------------|------|---------------------------------------------------------|
| Empty input address  | 400  | `{"message": "EMPTY_VALUE_NOT_ALLOWED", "status": 400}` |
