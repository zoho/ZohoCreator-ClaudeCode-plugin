# Parse Phone Number

The **zoho.ai.parsePhoneNumber** task returns device, network, location, time zone, and formatting details for a given phone number. Results may vary across runs as the AI model learns.

## Syntax

```
<response> = zoho.ai.parsePhoneNumber(<phone_number>, <country_code>);
```

| Parameter        | Data Type | Description                                                                                |
|------------------|-----------|--------------------------------------------------------------------------------------------|
| `<response>`     | KEY-VALUE | Contains time zone, location, device type, network provider, and formatting information.   |
| `<phone_number>` | TEXT      | The phone number to be examined. **Note:** The number should not contain spaces.           |
| `<country_code>` | TEXT      | The ISO alpha-2 country code of the phone number.                                          |

## Example

```
response = zoho.ai.parsePhoneNumber("92597XXXXX", "US");
```

To access specific details from the response, use the `get()` function. For example, to get the timezone:

```
info response.get("timezone");
```

## Response Format

### Success Response

```json
{
  "extension": "",
  "italian_leading_zero": "false",
  "international_format": "+1 925-97X-XXXX",
  "national_format": "(925) 97X-XXXX",
  "timezone": ["America/Los_Angeles"],
  "e164_format": "+192597XXXXX",
  "national_number": "92597XXXXX",
  "type": "FIXED_LINE_OR_MOBILE",
  "outside_from_CH": "00 1 925-97X-XXXX",
  "country_code": "1",
  "carrier": "",
  "original_format": "(925) 97X-XXXX",
  "outside_from_US": "1 (925) 97X-XXXX",
  "location": "California",
  "raw_input": "92597XXXXX",
  "region": "US",
  "country_code_source": "FROM_DEFAULT_COUNTRY"
}
```

### Failure Response

| Cause                        | Code | Response                                                                |
|------------------------------|------|-------------------------------------------------------------------------|
| Empty input                  | —    | `{"Error Message": "phoneNumber less than minimum occurrence"}`         |
| Invalid phone number pattern | —    | `{"Error Message": "phoneNumber value is not in the expected pattern"}` |
| Invalid country code         | —    | `{"Error Message": "countryName value is not in the expected pattern"}` |
