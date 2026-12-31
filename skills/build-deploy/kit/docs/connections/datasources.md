# Datasources

A **datasource** lets you manage a module from a third-party service inside Zoho Creator, using an authorized connection as the bridge. This enables you to access data housed in an external service and use it in your Creator applications.

When a user submits a record in a Creator form backed by a datasource, the record is simultaneously added to the external service's module (e.g. submitting a Creator form adds a Lead to Zoho CRM). This action is performed through the authorized connection.

---

## Prerequisites

Before writing a datasource block:

- A **connection block** for the target service must exist under `library/integrations/connections/`. If it does not, generate it first — see [connections.md](connections.md) for the DS syntax and generation rules. For connections generated from the meta API (`fetchOneConnector`), always use a **user connection**: set `connector` to the connector's `link_name` from the API response (not `service_link_name`), and set `permissions` from the connector's top-level `permissions` array. If a connection for this connector already exists under `library/integrations/connections/`, reuse it.
- The service module must have **500 or fewer field options**. Modules with more than 500 fields cannot be used as a datasource.

---

## Datasource Access

Each datasource has a **Datasource Access** section that lists applications. You can enable or disable datasource access per app — the datasource is only available to apps where access is enabled.

---

## Datasource Configuration

Configuration fields are specific to the service module selected (e.g. for Zoho Projects: Portals and Projects settings). Configuration can be revisited and modified after creation using the **Configure / Reconfigure** option in the Datasource Details page.

**Critical constraint:** Any modification to the datasource configuration **clears all existing data**. Changes propagate across every application using that datasource.

### Imported Datasources

Datasources brought in via app import do not have predefined configurations. They must be **manually configured** after import by setting the relevant fields in the Datasource Configuration section. After initial configuration, they can be reconfigured using the **Reconfigure** button.

---

## Datasource Naming

The datasource name is auto-generated in the format:

- `<service-name> <module-name> <sequence>` — standard modules
- `<service-name> Datasource <sequence>` — modules whose names contain special characters

The name can be edited during creation.

---

## Deleting a Datasource

To delete a datasource: navigate to **Microservices**, hover over the datasource entry, click the ellipse (⋯) icon, and select **Delete**. Confirm in the dialog.

---

## Points to Note

- Service modules with more than 500 field options cannot be used.
- Modifying datasource configuration clears all existing data in that datasource.
- Configuration changes apply across all applications using the datasource.
- Imported datasources require manual field configuration before use.

---

## Datasource Block DS Syntax

Each file under `library/integrations/datasources/` holds one datasource definition. Generate these files from the `fetchOneConnector` API metadata (see workflow below). Once generated, treat them as immutable — do not edit them manually. Read them to understand what datasources exist and which fields are available for datasource-backed form creation.

### Block Structure

Each file contains only the bare datasource entry.

```
<datasource_link_name>
{
    displayname = "<datasource_display_name>"
    module = <datasource_module_link_name>
    connection = <connection_link_name>

    -- Fields:
    [must have] <field_link_name>
    (
        type = <ds_field_type>
        displayname = "<field_display_name>"
        source field name = "<external_field_name>"
        [primary = true]              -- primary key; skip in forms
        [report only = true]          -- exclude from forms; reports only
        [values = {"key":"label",...}] -- for picklist fields
        [display format = "..."]      -- for date/datetime fields
        [maxchar = <int>]
        [search operators = {...}]
    )
}
```

---

## Generating Datasource Blocks from the API

When the user's requirements mention an external service (e.g. "Zoho CRM leads", "expense tracking via Zoho Expense"), generate the `library/integrations/datasources/<datasource_name>.ds` block using this workflow:

**Step 1 — Discover the connector**: Call `fetchAllConnector` to get the map of connector display names to link names.

**Step 2 — Fetch the full metadata**: Call `fetchOneConnector` with the connector's display name. This fetches the connector object from the `integration/connector/${link_name}` API, containing resources (with fields, visibility, and options) and the permissions array. The response also includes a top-level `action` array (connector-defined callable operations) — that array is not used for datasource generation; it backs the [`invokeAction` task](../deluge/webhook/invokeaction-task.md) instead.

**Step 3 — Generate `library/integrations/connections/<ConnectionName>.ds`**: If the connection block does not already exist, generate a user connection using:
- `connector` = `connector.link_name` from the API response (not `service_link_name`)
- `permissions` = the `connector.permissions` array
- If a connection for this connector already exists under `library/integrations/connections/`, reuse it instead of creating a new one.
- See [connections.md](connections.md) for the full DS syntax and property rules.

**Step 4 — Generate `library/integrations/datasources/<datasource_name>.ds`**: For each resource the user needs, write a datasource block using the API-to-DS mapping rules below. The resource's `fields` array is the source of truth for field link names, types, mandatory flags, picklist options, and date formats.

**Step 5 — Generate integration components**: After both the connection and datasource blocks are written, generate integration forms, fields, and reports based on `resource.visibility` flags. See [integration_components.md](../forms/integration_components.md).

### `fetchOneConnector` Response Structure

```json
{
  "display_name": "Zoho CRM",
  "link_name": "zohocrm_v2",
  "service_link_name": "zohocrm",
  "context": ["integration_field", "workflow", "connections"],
  "category": ["CRM", "Sales"],
  "permissions": ["modules.read", "modules.write"],
  "resource": [
    {
      "display_name": "Leads",
      "link_name": "leads",
      "api_link_name": "Leads",
      "visibility": ["field_creation", "form_creation", "report_creation"],
      "fields": [
        {
          "display_name": "Lead Name",
          "link_name": "lead_name",
          "api_link_name": "Last_Name",
          "field_type": 1,
          "ds_field_type": "single_line",
          "is_mandatory": true,
          "is_identifier": true,
          "field_config": {
            "date_format": "yyyy-DD-MM"
          },
          "search_operators": ["equals", "contains", "starts_with"],
          "option": [
            { "display_name": "Hot", "param_value": "hot" },
            { "display_name": "Warm", "param_value": "warm" }
          ]
        }
      ]
    }
  ]
}
```

> The keys `is_mandatory`, `report_only`, and `is_identifier` are **only present** in a field object when their value is `true`. If a key is absent, treat it as `false`.

> This snippet shows only the `resource` portion used for datasources. The full response also includes a top-level `action` array — see [connector-info-response.md](connector-info-response.md) for the complete response shape and [invokeaction-task.md](../deluge/webhook/invokeaction-task.md) for turning `action[]` into `invokeAction` task calls.

---

## API-to-DS Mapping

### Datasource Block Properties

| DS Property | Source | Derivation |
|---|---|---|
| `datasource_link_name` | connector + resource | `connector.link_name` + `"_"` + `resource.link_name.toLowerCase()` (e.g. `zohocrm_v2_leads`) |
| `datasource_display_name` | connector + resource | `connector.display_name` + `" "` + `resource.display_name` (e.g. `"Zoho CRM Leads"`) |
| `datasource_module_link_name` | resource | `resource.api_link_name` |
| `connection_link_name` | connector | `connector.link_name` + `"_connection"` (e.g. `zohocrm_v2_connection`) |

> For datasources generated from the meta API, always use `connection = <connection_link_name>` (a user connection). If the connection already exists under `library/integrations/connections/`, reuse it.

### Field Properties

| DS Property | Source Field | Rule |
|---|---|---|
| `[must have]` prefix | `field.is_mandatory` | Prefix the field block with `must have` only if `is_mandatory` key is present (it only appears when `true`; absent = not mandatory) |
| `<field_link_name>` | `field.link_name` | The identifier for the field in DS |
| `type` | `field.ds_field_type` | Use as-is from API |
| `displayname` | `field.display_name` | User-visible label |
| `source field name` | `field.api_link_name` | Name of the field in the external service |
| `primary = true` | `field.is_identifier` | Include **only if** `is_identifier` key is present (it only appears when `true`; absent = not primary); **always skip such fields in forms** |
| `report only = true` | `field.report_only` | Include **only if** `report_only` key is present (it only appears when `true`; absent = not report-only); **skip such fields in forms** |
| `values` | `field.option` | Include only for picklist fields — see value format rules below |
| `display format` | `field.field_config` | Include only for date/time fields — see format rules below |
| `search operators` | `field.search_operators` | Include if the array is non-empty |
| `maxchar` | not API-derived | Set manually if a character limit is known for the field; omit otherwise |

### `values` Format Rules (by `field_type`)

| `field_type` | Format | Note |
|---|---|---|
| `29` | `{display_name, display_name}` | Both entries are `option.display_name` — no separate key/value |
| `49` | `{"param_value": "display_name"}` | Key = `option.param_value`, Value = `option.display_name` |

### `display format` Rules (by `field_type`)

| `field_type` | DS property | Source |
|---|---|---|
| `10` (Date) | `display format` | `field_config.date_format` |
| `11` (Time) | `display format` | `field_config.time_format` |
| `22` (DateTime) | `display format` | `field_config.date_time_format` |

---

## Resource Visibility and Component Usage

The `resource.visibility` array controls which Creator components the datasource can be used in. Only generate or allow datasource usage in components permitted by the visibility flags:

| Visibility Value | Allowed Component Usage |
|---|---|
| `form_creation` | Datasource can be used to create an **integration form** |
| `report_creation` | A **report** can be generated for the integration form backed by this datasource (no filters, criteria, grouping, sorting, delete, duplicate, or custom actions) |
| `field_creation` | Datasource can be used to create an **integration field** (single-select only — multi-select is not supported) |

> Other visibility values (`connection_creation`, `action_creation`, `setup`) are informational and do not affect datasource block generation.

---

## Connector Permissions (Actions / Scopes)

The `connector.permissions` array contains the action link names or scope values available for the connector (e.g. `["modules.read", "modules.write"]`). These represent the OAuth scopes or API permissions the connector requires — they are defined at the connector level, not inside individual resources.

Use `permissions` to determine what operations the connector supports when generating connection or datasource configurations. Do not look for actions inside the `resource` array.

---

## Creating Forms Based on Datasources

When a user asks to create a form linked to a datasource:

1. **Read the datasource's file under `library/integrations/datasources/`** to extract the datasource link name and its fields.
2. **Skip** any field marked `report only = true` or `primary = true`.
3. **Carry forward** the `must have` prefix if the datasource field has it.
4. Do **not** include `type` on the field — when `datasource field` is present, the type is inferred automatically from the datasource definition.
5. Set `datasource = <datasource_link_name>` on the form.
6. For each included field, add `datasource field = <field_link_name>` to map the Creator field to its external counterpart. The value must be an unquoted identifier — do **not** wrap it in double quotes.
7. Only use the datasource for form creation if `form_creation` is present in `resource.visibility`.
8. Only generate a report for the form if `report_creation` is present in `resource.visibility`.
9. Only use the datasource for individual fields if `field_creation` is present in `resource.visibility`.
10. **MUST ReadDoc** [forms/integration_components](../forms/integration_components.md) for the complete integration form, field, and report syntax rules.

---

## Related

- [Connections](connections.md) — connection DS syntax and generation rules (generate alongside datasources)
- [Forms — Integration Components](../forms/integration_components.md) — integration form, integration field, and integration report syntax and generation rules
- [invokeUrl task](../deluge/webhook/invokeurl-task.md) — using connections in Deluge HTTP calls
- [invokeAPI task](../deluge/webhook/invokeapitask.md) — using connections for Zoho service API calls
- [invokeAction task](../deluge/webhook/invokeaction-task.md) — strongly-typed calls to connector-defined actions (`action[]`) from the same `fetchOneConnector` response
- [Connector Info Response Structure](connector-info-response.md) — full `fetchOneConnector` response shape (`resource[]` and `action[]`)
