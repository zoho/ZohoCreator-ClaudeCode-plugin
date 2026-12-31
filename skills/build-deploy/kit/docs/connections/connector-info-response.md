# `fetchOneConnector` API Response Structure

This page is the **canonical reference** for the JSON object returned by the `fetchOneConnector` tool (backed by the `integration/connector/${link_name}` API). It documents the full response shape — connector-level fields, the `resource` array, and the `action` array — in one place so that other docs can link here instead of duplicating the structure.

Two consumers read this response for different purposes:

| Consumer | Uses | Doc |
|---|---|---|
| Datasources | `resource[]` (fields, options, visibility) | [datasources.md](datasources.md) |
| `invokeAction` task | `action[]` (action elements, types) | [invokeaction-task.md](../deluge/webhook/invokeaction-task.md) |

> Do not confuse `connector.action[]` (below) with `connector.permissions` — `permissions` is a flat array of OAuth scope / permission strings (see [datasources.md § Connector Permissions](datasources.md#connector-permissions-actions--scopes)). `connector.action[]` is a structured array of callable operations used to build `invokeAction` task calls.

---

## Top-level connector fields

| Field | Type | Description |
|---|---|---|
| `name` | string | Display name of the connector (e.g. `"Zoho CRM"`). |
| `link_name` | string | Connector's link name — used as the `connector` property value in `connections { }` blocks. |
| `service_link_name` | string | Link name of the parent service (used with `fetchAllConnector`, not for `connections { }`). |
| `service_deluge_name` | string | The `{service_deluge_name}` segment for both the `invokeAction` task syntax and `invokeapi` `service:` parameter (e.g. `"ZohoCRM"`). |
| `deluge_name` | string | The connector version's Deluge name — used as the `{version_deluge_name}` segment in the `invokeAction` task syntax (e.g. `"ZohoCRM"`, `"v2"`). |
| `is_default` | boolean | When `true`, this connector version is the default for the service — omit `{version_deluge_name}` from the `invokeAction` syntax entirely (see [invokeaction-task.md](../deluge/webhook/invokeaction-task.md)). Only present when `true`; absent = not default. |
| `context` | string[] | Where this connector can be used (e.g. `"integration_field"`, `"workflow"`, `"connection"`). |
| `category` | string[] | Category tags for the connector (e.g. `"crm"`, `"sales"`). |
| `permissions` | string[] | OAuth scopes / permission strings for the connector. See [datasources.md](datasources.md) — not related to `action[]`. |
| `resource` | object[] | Modules/entities exposed for datasource generation. See [Resource fields](#resource-fields-datasources) below. |
| `action` | object[] | Callable operations exposed for the `invokeAction` task. See [Action fields](#action-fields-invokeaction-task) below. |

---

## Resource fields (datasources)

Each entry in `resource[]` describes a module (e.g. `Leads`) and its fields. Full field-level mapping rules live in [datasources.md](datasources.md#api-to-ds-mapping) — summarized here for shape only:

| Field | Type | Description |
|---|---|---|
| `name` | string | Display name of the resource (e.g. `"Leads"`). |
| `link_name` | string | Resource's link name. |
| `api_link_name` | string | Module name in the external service's API. |
| `visibility` | string[] | Which Creator components the resource may back (`field_creation`, `form_creation`, `report_creation`, ...). |
| `fields` | object[] | Field metadata — `name`, `link_name`, `api_link_name`, `field_type`, `ds_field_type`, `field_config`, `is_mandatory`, `is_identifier`, `report_only`, `search_operators`, `option[]`. |

---

## Action fields (`invokeAction` task)

Each entry in `action[]` describes one callable operation for the connector, consumed by the [`invokeAction` task](../deluge/webhook/invokeaction-task.md):

| Field | Type | Description |
|---|---|---|
| `deluge_name` | string | The `{action_deluge_name}` segment in the `invokeAction` syntax (e.g. `"createRecord"`). |
| `action_elements` | object[] | Ordered list of parameters the action accepts. See below. |

### `action_elements[]`

| Field | Type | Description |
|---|---|---|
| `name` | string | The parameter key used verbatim as `<action_element_name>` in the task call (e.g. `"Last_Name"`). |
| `sequence_number` | number | Display/authoring order. Not required at call time — named parameters may be supplied in any order. |
| `is_mandatory` | boolean | When `true`, this element **must** be included in the task call. Only present when `true`; absent = not mandatory. |
| `field_type` | string | The value's Deluge datatype hint (e.g. `STRING`, `DECIMAL`, `BIGINT`, `MAP`). See the [field-type mapping table](../deluge/webhook/invokeaction-task.md#field-type-mapping) in `invokeaction-task.md`. |
| `field_group` | object[] | **Only present when `field_type` is `MAP`.** Describes the fixed inner keys of that map, using the same shape as `action_elements` (recursively — an inner element can itself be a `MAP` with its own `field_group`). |
| `is_dynamic` | boolean | When `true`, the element is an open-ended container (typically `MAP`) — callers may add arbitrary key/value pairs beyond any fixed `field_group`. Only present when `true`; absent = not dynamic. |
| `is_validation_needed` | boolean | When `true`, the value has service-specific structural requirements (e.g. a criteria/query expression) that must be constructed carefully rather than treated as arbitrary free text. Only present when `true`; absent = no special validation. |

> As with `resource.fields`, the boolean keys `is_mandatory`, `is_dynamic`, and `is_validation_needed` are **only present** on an element when their value is `true`. If a key is absent, treat it as `false`.

---

## Full Example Response

```json
{
  "connector": {
    "name": "Zoho CRM",
    "link_name": "zohocrm",
    "service_link_name": "zohocrm",
    "service_deluge_name": "ZohoCRM",
    "deluge_name": "ZohoCRM",
    "is_default": true,

    "context": ["integration_field", "workflow", "connection"],
    "category": ["crm", "sales"],

    "permissions": ["modules.read", "modules.write"],

    "resource": [
      {
        "name": "Leads",
        "link_name": "leads",
        "api_link_name": "Leads",
        "visibility": ["field_creation", "form_creation", "report_creation"],
        "fields": [
          {
            "name": "Last Name",
            "link_name": "last_name",
            "api_link_name": "Last_Name",
            "field_type": 1,
            "ds_field_type": "single_line",
            "field_config": { "max_length": 255 },
            "is_mandatory": true,
            "is_identifier": true,
            "search_operators": ["equals", "contains", "starts_with"]
          },
          {
            "name": "Lead Status",
            "link_name": "lead_status",
            "api_link_name": "Lead_Status",
            "field_type": 3,
            "ds_field_type": "picklist",
            "field_config": {},
            "option": [
              { "name": "New", "param_value": "new" },
              { "name": "Qualified", "param_value": "qualified" },
              { "name": "Lost", "param_value": "lost" }
            ]
          },
          {
            "name": "Email",
            "link_name": "email",
            "api_link_name": "Email",
            "field_type": 9,
            "ds_field_type": "email",
            "field_config": {},
            "report_only": true
          }
        ]
      }
    ],

    "action": [
      {
        "deluge_name": "createRecord",
        "action_elements": [
          {
            "name": "Last_Name",
            "sequence_number": 1,
            "is_mandatory": true,
            "field_type": "STRING"
          },
          {
            "name": "Amount",
            "sequence_number": 2,
            "is_mandatory": false,
            "field_type": "DECIMAL"
          },
          {
            "name": "Address",
            "sequence_number": 3,
            "is_mandatory": false,
            "field_type": "MAP",
            "field_group": [
              {
                "name": "Street",
                "sequence_number": 1,
                "is_mandatory": false,
                "field_type": "STRING"
              },
              {
                "name": "Zip_Code",
                "sequence_number": 2,
                "is_mandatory": false,
                "field_type": "STRING"
              }
            ]
          },
          {
            "name": "extra_fields",
            "sequence_number": 4,
            "is_mandatory": false,
            "is_dynamic": true,
            "field_type": "MAP"
          },
          {
            "name": "criteria",
            "sequence_number": 5,
            "is_mandatory": false,
            "field_type": "STRING",
            "is_validation_needed": true
          },
          {
            "name": "max_limit",
            "sequence_number": 6,
            "is_mandatory": false,
            "field_type": "BIGINT"
          }
        ]
      }
    ]
  }
}
```

---

## Related

- [datasources.md](datasources.md) — turning `resource[]` into `library/integrations/datasources/<datasource_name>.ds` blocks
- [invokeaction-task.md](../deluge/webhook/invokeaction-task.md) — turning `action[]` into `invokeAction` task calls
- [connections.md](connections.md) — connection DS syntax (required for both datasources and `invokeAction`)
