# Geocode

Returns the latitude and longitude of a specified address using Zoho Maps. Available in the US, EU, and IN domains only. Zoho Maps uses open-source address data, so accuracy may not match commercial vendors.

## Syntax

```
<response> = zoho.map.geoCode(<address>);
```

All parameters are mandatory.

| Parameter | Data type | Description |
|-----------|-----------|-------------|
| `<response>` | KEY-VALUE | Holds the latitude, longitude, and status of the geocode task. |
| `<address>` | TEXT | Address whose coordinates are requested. |

## Example

```deluge
response = zoho.map.geoCode("4141 Hacienda Dr, Pleasanton, CA 94588, United States");
```

## Response

Success:
```json
{
  "status": "success",
  "lat": "37.68612",
  "lon": "-121.89374",
  "label": "Zoho Corporation, 4141, Hacienda Drive, Hacienda, Pleasanton, Alameda County, California, 94588, United States",
  "address_line1": "4141, Hacienda Drive",
  "address_line2": "Pleasanton",
  "street": "Hacienda Drive",
  "city": "Pleasanton",
  "state": "California",
  "postal_code": "94588",
  "country": "United States of America",
  "country_code": "us"
}
```

Failure:

| Cause | Message |
|-------|---------|
| Address cannot be geocoded | unable to geocode |
