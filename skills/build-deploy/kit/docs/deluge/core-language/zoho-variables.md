# Zoho Variables

Predefined, read-only variables automatically assigned by the system. Availability depends on the Zoho product.

## Date Variables

| Variable | Returns |
|----------|---------|
| `zoho.currentdate` | Current date in the format specified in Application settings. |
| `zoho.currenttime` | Current date and time in the format specified in Application settings. |
| `today` | Current date. Usable in criteria and date-time comparisons. |
| `now` | Current date and time. Usable in criteria and date-time comparisons. |

## Text Variables

| Variable | Private app + Logged-in user | Public app + Logged-in user | Public app + Public user |
|----------|------------------------------|------------------------------|---------------------------|
| `zoho.loginuser` | Username of logged-in user | Public | Public |
| `zoho.loginuser.name` (Creator only) | Name of logged-in user | Public | Public |
| `zoho.loginuserid` | Email of logged-in user (type: `emailid`) | Null | Null |

> **⚠️ Type constraint**: `zoho.loginuserid` and `zoho.adminuserid` are of type `emailid`. To compare a system variable against an `emailid` field, use only `zoho.loginuserid` or `zoho.adminuserid`. Do **not** use `zoho.loginuser` or `zoho.adminuser` (those return the username string, not an email).

**Note:** Gmail addresses cannot be used as sender addresses in *send mail* tasks.

## Other Variables

| Variable | Returns |
|----------|---------|
| `zoho.adminuser` | Username of the application owner. |
| `zoho.adminuserid` | Email of the application owner. |
| `zoho.appname` (Creator only) | Application link name. |
| `zoho.ipaddress` | Public IP of the current user. Null if user is not in session. |
| `zoho.appuri` (Creator only) | `/<admin_username>/<application_link_name>/` |
| `zoho.device.type` | Device type: `"web"`, `"phone"`, or `"tablet"`. Creator only. Not supported in field rules events. Defaults to `"web"` when device cannot be determined (e.g., Schedule workflows). Returns `"phone"` or `"tablet"` for PWA access. |

## Examples

Set a Date field with the current date on form load:

```deluge
input.Date = zoho.currentdate;
```

Build an application URL:

```deluge
baseURL = "http://app.zohocreator.com/" + zoho.adminuser + "/" + zoho.appname;
```

Display the device type:

```deluge
info zoho.device.type;
```
