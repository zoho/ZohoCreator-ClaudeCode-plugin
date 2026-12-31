# Geofencing -- Detail

> **Parent**: [forms.md](../forms.md)

Restricts form access to users within a geographic radius.

## Syntax

```
geofencing
{
    latitude = "<latitude>"
    longitude = "<longitude>"
    radius = "<radius>"
    unit = "K|M|N"
    message = "<message>"                    -- if configured
}
```

| Property | Description |
|---|---|
| `latitude` | Center point latitude (quoted string) |
| `longitude` | Center point longitude (quoted string) |
| `radius` | Allowed radius from center (quoted string) |
| `unit` | `"K"` (kilometers), `"M"` (miles, the default), or `"N"` (nautical miles) — uppercase, one letter. |
| `message` | Shown when user is outside the geofence |

## Example

```
geofencing
{
    latitude = "12.9716"
    longitude = "77.5946"
    radius = "5"
    unit = "K"
    message = "You must be within office premises"
}
```
