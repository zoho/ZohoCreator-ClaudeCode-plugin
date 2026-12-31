# Multi-Device Layouts

## Overview

Multi-device layouts configure how a page renders on **phone and tablet** devices. They are set as attributes directly on the `<zml>` tag — `mobileDeviceConfig` and `tabletDeviceConfig` — each taking a JSON string that defines the layout behaviour for that device.

**ZML Attributes:** `mobileDeviceConfig`, `tabletDeviceConfig` (on the `<zml>` element)

See also: [Feature Catalog in index.md](./index.md#supported-page-features)

---

## ZML Syntax

```xml
<zml mobileDeviceConfig='{"layout":{"displayType":"card","design":"actual","forcedOrientation":false}}'
     tabletDeviceConfig='{"layout":{"displayType":"plain","design":"actual","forcedOrientation":false}}'>
  <panel elementName="panel_1" type="default">
    <pr>
      <pc width="50%"><widget linkname="Widget_A" /></pc>
      <pc width="50%"><chart linkname="Chart_A" /></pc>
    </pr>
  </panel>
</zml>
```

> **Note:** In the actual DS output, the `<zml` opening tag contains `\t\t\n` whitespace before each config attribute, with the closing `>` on its own line. See DS Output examples below.

---

## Config Attributes

| Attribute            | Applied To   | Description                                      |
|----------------------|--------------|--------------------------------------------------|
| `mobileDeviceConfig` | `<zml>` tag  | Layout configuration for phone devices           |
| `tabletDeviceConfig` | `<zml>` tag  | Layout configuration for tablet devices          |

Both attributes accept a JSON string with the following structure:

```json
{
  "layout": {
    "displayType": "card",
    "design": "actual",
    "forcedOrientation": false
  }
}
```

---

## JSON Fields

| Field                | Possible Values          | Description                                             |
|----------------------|--------------------------|---------------------------------------------------------|
| `displayType`        | `card`, `plain`          | Visual layout style for the device                      |
| `design`             | `actual`, `onebyone`     | How components are arranged — actual positions or one by one stacking |
| `forcedOrientation`  | `true`, `false`          | Whether the device orientation is locked                |

---

## DS Output

Device config attributes are embedded inline on the `<zml>` tag within the page `Content`.

### Example — Mobile Config Only

```
page Responsive_Dashboard
{
    displayname = "Responsive Dashboard"
    Content="<zml \t\t\n\t\t\n\t\t\n\t\t\n\t\t\tmobileDeviceConfig='{\"layout\":{\"displayType\":\"card\",\"design\":\"actual\",\"forcedOrientation\":false}}'\n\t\t\n><panel elementName=\"panel_1\" type=\"default\"><pr><pc width=\"50%\"><widget linkname=\"KPI_Widget\" /><\/pc><pc width=\"50%\"><chart linkname=\"Sales_Chart\" /><\/pc><\/pr><\/panel><\/zml>"
}
```

### Example — Both Mobile and Tablet Configs

```
page Full_Responsive
{
    displayname = "Full Responsive"
    Content="<zml \t\t\n\t\t\n\t\t\n\t\t\n\t\t\tmobileDeviceConfig='{\"layout\":{\"displayType\":\"card\",\"design\":\"actual\",\"forcedOrientation\":false}}'\n\t\t\n\t\t\ttabletDeviceConfig='{\"layout\":{\"displayType\":\"plain\",\"design\":\"actual\",\"forcedOrientation\":false}}'\n><panel elementName=\"panel_1\" type=\"default\"><pr><pc width=\"33%\"><widget linkname=\"Widget_A\" /><\/pc><pc width=\"33%\"><widget linkname=\"Widget_B\" /><\/pc><pc width=\"34%\"><widget linkname=\"Widget_C\" /><\/pc><\/pr><\/panel><\/zml>"
}
```

---

## DS Content Processing

| Processing Step | Result |
|-----------------|--------|
| String escaping | JSON double quotes escaped as `\"`; `<zml` attributes separated by `\t\t\n` whitespace |
| [Variable conversion](./pageVariables.md) | Not applicable — static JSON config values |

---

## Related DS Structure Files

- [Panel](./panel.md) — Panels inside the `<zml>` element
- [DS Output Structure](./dsOutputStructure.md) — Complete DS syntax reference
- [index.md — Feature Catalog](./index.md#supported-page-features) — All supported features
