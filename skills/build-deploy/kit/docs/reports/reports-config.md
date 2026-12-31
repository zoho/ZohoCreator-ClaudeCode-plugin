# Reports Configuration

> **Parent**: [Reports -- DS Reference](./index.md)  
> **Applies To**: Application level

---

## Overview

Application-level report analytics configuration. Defines versioning and configuration keys for the reports system at the application scope.

---

## DS Structure

```
reports configuration
{
    version = <digit>
    key = "<config_key>"
}
```

## Properties

| Property | Type | Possible Values | Description |
|---|---|---|---|
| `version` | Number | Positive integer (e.g., `1`, `2`, `3`) — incremented with each configuration revision | Configuration version number |
| `key` | String | Unique identifier string (e.g., `"app_reports_config_v1"`, `"analytics_config_key"`) — typically follows `<prefix>_<version>` naming convention | Unique configuration key |

## Example

```
reports configuration
{
    version = 1
    key = "app_reports_config_v1"
}
```

---

## Related Documents

| Document | Covers |
|---|---|
| [Reports -- DS Reference](./index.md) | Report types, attributes, critical rules |
| [List / Spreadsheet Report](./list-report.md) | Report type examples |
