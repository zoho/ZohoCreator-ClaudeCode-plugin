# Reverse Geocode

Returns the address corresponding to a specified latitude and longitude using Zoho Maps. Available in the US, EU, and IN domains only. Zoho Maps uses open-source address data, so accuracy may not match commercial vendors.

## Syntax

```
<response> = zoho.map.rGeoCode(<latitude>, <longitude>);
```

All parameters are mandatory.

| Parameter | Data type | Description |
|-----------|-----------|-------------|
| `<response>` | KEY-VALUE | Holds the address details and status of the task. |
| `<latitude>` | NUMBER | Latitude of the location. |
| `<longitude>` | NUMBER | Longitude of the location. |

## Example

```deluge
response = zoho.map.rGeoCode(12.8311007, 80.0494381542286);
```

## Response

Success:
```json
{
  "status": "success",
  "label": "Bucket Building, Grand Southern Trunk Road, Guduvancheri, Tamil Nadu, 603202, India",
  "address_line1": "Grand Southern Trunk Road, Bucket Building",
  "address_line2": "Guduvancheri",
  "street": "Grand Southern Trunk Road",
  "city": "Guduvancheri",
  "state": "Tamil Nadu",
  "postal_code": "603202",
  "country": "India",
  "country_code": "in"
}
```

Failure:

| Cause | Message |
|-------|---------|
| Coordinates cannot be reverse-geocoded | unable to geocode |
