# Distance Between

Returns the flight distance between two specified addresses using Zoho Maps. Available in the US, EU, and IN domains only. Zoho Maps uses open-source address data, so accuracy may not match commercial vendors.

## Syntax

```
<response> = zoho.map.distanceBetween(<source_address>, <destination_address>, <unit>);
```

All parameters are mandatory.

| Parameter | Data type | Description |
|-----------|-----------|-------------|
| `<response>` | NUMBER | Holds the distance between the source and destination addresses. |
| `<source_address>` | TEXT | Source address. |
| `<destination_address>` | TEXT | Destination address. |
| `<unit>` | TEXT | Unit for the returned distance. Allowed values: `MILE`, `KILOMETRE`, `NAUTICAL`. Defaults to `MILE` if not specified. |

## Example

```deluge
response = zoho.map.distanceBetween("Chennai, Tamil Nadu, India", "Austin, Texas, US", "MILE");
```

## Response

Success: returns a `NUMBER` (e.g., `9458.287130449206`) representing the distance in the requested unit.

Failure:

| Cause | Message |
|-------|---------|
| Source or destination cannot be geocoded | unable to geocode |
