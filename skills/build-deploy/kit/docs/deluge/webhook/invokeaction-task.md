# invokeAction task (connector action calls)

The **invokeAction task** in Zoho Deluge lets you call a connector-defined action directly, using the connector's own service/version/action names and typed action elements. It is a strongly-typed, metadata-driven call — the exact service, version, action, and elements come from the [`fetchOneConnector`](../../connections/connector-info-response.md) response's `action[]` array, the same way datasource fields come from `resource[]`.

Use this task whenever `fetchOneConnector`'s `action[]` array reports the action you need for the connector in question — it targets the exact connector version, action, and connection precisely. If the connector/action isn't available in `action[]`, fall back to a fixed built-in product task (see [Integrations/Zoho index](../Integrations/Zoho/index.md)) or a connection-backed [invokeAPI](invokeapitask.md)/[invokeURL](invokeurl-task.md) call instead.

**Important notes:**

- Availability of this task for a given connector/action depends entirely on what `fetchOneConnector` reports in `action[]` — always resolve the action's metadata before writing the call.
- `connection` is always mandatory, regardless of whether any action element is mandatory. It must be a **built-in connection for this same connector** (`connector = <connector link_name>`) — never a custom connection: `invokeAction` only exists for actions in `fetchOneConnector`'s `action[]`, which only lists built-in connectors, and a custom connector has no `action[]`. If the connector cannot be fetched or matched, do not use `invokeAction` (see the fallbacks above).
- The connection does **not** need to be authorized (or have a primary account linked) to be used — unlike datasources, which do require an authorized connection.

## Syntax

```
<response> = <service_deluge_name>.<version_deluge_name>.<action_deluge_name>
(
    <action_element_name_1> : <value_1>,
    <action_element_name_2> : <value_2>,
    ...
    connection : <connection_link_name>
);
```

Since this task is a function call, arguments are **comma-separated** like any other Deluge function call — the trailing `connection` argument is no exception.

- `<service_deluge_name>` — `connector.service_deluge_name` (e.g. `ZohoCRM`).
- `<version_deluge_name>` — `connector.deluge_name` (e.g. `v4`). **Omit this segment entirely** when `connector.is_default` is `true` — the call becomes `<service_deluge_name>.<action_deluge_name>(...)`.
- `<action_deluge_name>` — `connector.action[].deluge_name` (e.g. `createLead`).
- `<action_element_name>` — `connector.action[].action_elements[].name`. One named argument per action element.
- `connection` — the `link_name` of a connection in `library/integrations/connections/<connection_name>.ds` whose `connector` matches this connector. **Always mandatory**, regardless of whether any action elements are mandatory.

## Parameters

| Parameter | Data type | Mandatory | Description |
|---|---|---|---|
| `<response>` | Depends on the action | — | Variable to store the value returned by the action. |
| `<action_element_name>` | See [field-type mapping](#field-type-mapping) | Only when `action_elements[].is_mandatory` is `true` | One entry per action element the action accepts. |
| `connection` | TEXT | Yes, always | Link name of the connection to use. **Does not need to be authorized** (or have a primary account linked) to be used — unlike datasources, which do require an authorized connection. The connection only needs to exist and reference the matching connector. |

## Generation rules

1. **Resolve the action's metadata** — call `fetchOneConnector` for the connector, then find the matching entry in `connector.action[]` by `deluge_name`.
2. **Determine the version segment** — if `connector.is_default` is `true`, omit `<version_deluge_name>` (2-segment call: `service.action(...)`). Otherwise include it (3-segment call: `service.version.action(...)`).
3. **Include every mandatory action element** — any `action_elements[]` entry with `is_mandatory: true` **must** appear as a named argument. Optional elements may be omitted.
4. **Always include `connection`** — even if every action element is optional, `connection` is still required.
5. **Generate (or reuse) the connection** — a `connections { }` block entry must exist for the connector (see [Connections](../../connections/connections.md)). The connection does **not** need to be authorized to write or use this call.

## Nested elements (`MAP` / `field_group`)

When an action element's `field_type` is `MAP` and it has a `field_group[]`, the value passed for that element is itself a `KEY-VALUE` map whose keys are the `field_group[].name` values:

```
address = {"Street": "123 Main St", "Zip_Code": "94105"};
```

`field_group` entries can themselves be `MAP` with their own nested `field_group`, recursively.

## Dynamic elements (`is_dynamic`)

When an action element has `is_dynamic: true` (typically a `MAP`), it accepts arbitrary key/value pairs beyond any fixed `field_group` — treat it as an open-ended map rather than a fixed schema.

## Validated elements (`is_validation_needed`)

When an action element has `is_validation_needed: true`, the value has service-specific structural requirements (e.g. a criteria/query expression string) — construct it carefully per the target service's syntax rather than passing arbitrary free text.

## Field-type mapping

| `action_elements[].field_type` | Deluge datatype |
|---|---|
| `STRING` | TEXT |
| `DECIMAL` | DECIMAL |
| `BIGINT` | NUMBER |
| `MAP` | KEY-VALUE |
| `BOOLEAN` | BOOLEAN |
| `DATE` | DATE |
| `DATETIME` | DATE-TIME |
| `LIST` | LIST |

## Examples

### Example 1: Default version — simple action

Connector: `is_default: true`, `service_deluge_name: "ZohoCRM"`, action `deluge_name: "createRecord"` with a mandatory `Last_Name` element.

```
response = ZohoCRM.createRecord
(
    Last_Name : "Smith",
    connection : "zohocrm_connection1"
);
```

### Example 2: Non-default version — nested `MAP` and dynamic element

Connector: `is_default: false`, `service_deluge_name: "ZohoCRM"`, `deluge_name: "v4"`, action `deluge_name: "createLead"` with a mandatory `Last_Name`, an optional nested `Address` (`MAP` with `field_group`), and a dynamic `extra_fields` map.

```
response = ZohoCRM.v4.createLead
(
    Last_Name : "Smith",
    Address : {"Street": "123 Main St", "Zip_Code": "94105"},
    extra_fields : {"Custom_Field_1": "value1"},
    connection : "zohocrm1_connection2"
);
```

### Example 3: Validated criteria element

Connector action includes an optional `criteria` element with `is_validation_needed: true`.

```
response = ZohoCRM.v4.searchRecords
(
    criteria : "(Last_Name:equals:Smith)",
    connection : "zohocrm1_connection2"
);
```

## Response format

The value returned depends on the action — typically a `KEY-VALUE` map containing the created/updated record data, or a status/result map. Consult the specific connector's action documentation for the exact response shape.

## Notes

- `connection` is always mandatory for this task, even when no action element is mandatory.
- The connection referenced does **not** need to be authorized (or have a primary account linked) — unlike datasources, which require an authorized, same-environment connection.
- Prefer this task over a fixed `zoho.<product>.<method>` built-in whenever `fetchOneConnector` reports the action in `action[]` — it is more precise, targeting the exact connector version, action, and connection.
- If the connector/action isn't reported in `action[]`, use a fixed built-in product task instead (see [Integrations/Zoho index](../Integrations/Zoho/index.md)), or a connection-backed [invokeAPI](invokeapitask.md)/[invokeURL](invokeurl-task.md) call to the target service's own REST API.

## Related Links

- [Connector Info Response Structure](../../connections/connector-info-response.md) — `fetchOneConnector` response shape, including `action[]` / `action_elements[]`
- [Connections](../../connections/connections.md)
- [invokeUrl task](invokeurl-task.md)
- [invokeAPI task](invokeapitask.md)
- [Datasources](../../connections/datasources.md)
- [Integrations/Zoho index](../Integrations/Zoho/index.md) — fixed built-in product tasks to use when an action isn't available via `action[]`
