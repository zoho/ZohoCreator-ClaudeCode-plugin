# Connections -- DS Reference

> Entry point for connections, custom connectors, and datasources. Read the detail pages for full syntax.

## File layout

Each entry gets its OWN file, holding a single entry with NO surrounding block
wrapper (`connectors { }` / `connections { }` / `datasources { }` is added when
the app is combined or committed):

```
library/integrations/
    connectors/<connector_name>.ds      -- one custom connector definition per file
    connections/<connection_name>.ds    -- one connection entry per file (built-in + custom)
    datasources/<datasource_name>.ds    -- one datasource per file (generated from API; do not edit manually)
```

## Connections

A connection is a secure setup that handles authorization for connecting Zoho Creator to Zoho or third-party services. Connections enable authenticated HTTP calls in Deluge (`invokeUrl`, `invokeAPI`) and back datasources.

Two types of connections exist:
- **Built-in connector connections** — a user connection (see [connections](connections.md) "Connection Types") whose `connector` is a built-in value for a service listed by `fetchAllConnector` — Zoho or third-party (e.g. `zoho_crm`, Twilio, Salesforce). Supports Quick Connect (Zoho-managed credentials) and BYOC (bring your own credentials).
- **Custom connections** — reference a connector defined in the `connectors { }` block with `custom connector = <name>`. Auth is fully user-defined; used for a third-party service that `fetchAllConnector` does not list, or when the user asks for one.

**MUST ReadDoc before writing connections**: [connections](connections.md)

## Custom Connectors

Custom connectors define your own authentication configuration for a third-party service that has no built-in connector (see the Integration decision rule below). A connector must be defined in the `connectors { }` block before a connection can reference it.

Supported auth types: `basic_auth`, `api_key`, `bearer_token`, `oauth_1`, `oauth_2` (3 grant types), `aws_signature`.

**MUST ReadDoc before writing custom connections**: [custom-connectors](custom-connectors.md)

## Datasources

A datasource lets you manage a module from a third-party service inside Zoho Creator, using an authorized connection as the bridge. During app creation, datasource blocks are **generated from the API** — call `fetchAllConnector` to discover connectors, then `fetchOneConnector` to fetch the full resource/field metadata, and write each datasource block to `library/integrations/datasources/<datasource_name>.ds`.

**MUST ReadDoc before writing datasources**: [datasources](datasources.md)

## Connector Actions (invokeAction task)

Beyond resources/fields, `fetchOneConnector` also returns a top-level `action` array — connector-defined operations (e.g. `createRecord`) callable directly from Deluge via the **invokeAction task**, using the connector's own service/version/action names and typed action elements. A `connection` is always mandatory for this task, but — unlike datasources — that connection does **not** need to be authorized (or have a primary account linked) to be used.

**MUST ReadDoc before writing invokeAction calls**: [invokeaction-task](../deluge/webhook/invokeaction-task.md) — full syntax, mandatory-element rules, and field-type mapping. See [connector-info-response](connector-info-response.md) for the raw `fetchOneConnector` response shape (`resource[]` and `action[]`).

## Integration decision rule (MANDATORY)

Whenever the app talks to a Zoho or third-party service, a connection MUST exist and be used. Never build the integration without one. This covers:
- datasources and integration components
- `invokeUrl`, `invokeAPI`, `invokeAction`
- Deluge integration tasks whose parameter table lists a connection argument, e.g. `zoho.inventory.markStatus`, `zoho.creator.*`, `zoho.directory.*`, Salesforce/Intuit/SMS tasks
- connector-defined tasks such as `SAPHANA.insertRecord`, `SAP.v1.createSalesContract` (discover them via `fetchOneConnector` → `action[]`)

**Each task's own parameter table decides whether it takes a connection.** Some do not take one in Zoho Creator, and adding one is a wrong argument count (compile error) plus a connection file nobody needs:
- `zoho.crm.*`, `zoho.connect.*`, and the `zoho.sign.*` tasks whose doc says so — the `<connection>` parameter is documented as "not applicable in Zoho Creator"; omit it.
- `zoho.map.*` (`geoCode`, `distanceBetween`, reverse geocode) and `zoho.sdp.invokeUrl` — no connection parameter at all.

Steps to pick the connection:
1. **Fetch the connector list** — call `fetchAllConnector`.
2. **Match on the service name, never on the auth type.** Look for the service itself ("Zoho Inventory", "Twilio", "Salesforce"). Generic entries such as "Basic Authentication" or "OAuth2 Authentication" are Workday connectors (`workday_finance_management_basic`, `workday_finance_management_oauth`), not a generic auth option — never pick them because the API uses basic auth or OAuth.
3. **Service listed → built-in connector connection** (a user connection with `connector = <link_name>`). Reuse an existing connection for that connector if one exists.
4. **Zoho service not listed by name** (e.g. Zoho Directory, Zoho One) → use the built-in **Zoho OAuth** connector (`zoho_oauth`), with only the scopes the calls need. Never write a custom connector for a Zoho service.
5. **Third-party service not listed** → create a **custom connector + custom connection** ([custom-connectors](custom-connectors.md)). No explicit user request is needed for this fallback. Tell the user which placeholder values (client ID/secret, URLs, keys) they must fill in before authorizing it.
6. **User override** — if the user explicitly asks for a custom connector/connection, create one even when a built-in connector exists.
7. **`fetchAllConnector` fails or is unreachable** — do NOT assume a service is built-in or absent: tell the user the connector list could not be fetched, and ask whether to proceed with a built-in or a custom connection.
8. **Scopes** — request only the permissions the calls actually need (see [connections](connections.md) "Generation Rules" step 5). Only a datasource connection takes the connector's whole top-level `permissions` array.
9. **Order and wiring** — write the connection file BEFORE the code that uses it, and pass its link name as the connection argument of the task/call. Never hardcode tokens or credentials.

**Not covered by this rule** (no connection needed): public endpoints that need no authentication, `sendmail`, `sendsms` through Creator's default gateway (a connection is only for an external gateway such as Twilio/Clickatell), the tasks listed above that take no connection in Creator, and other core Deluge statements that do not reach an external service. If unsure whether an endpoint needs auth, treat it as authenticated and use a connection.

## When to use which

| Scenario | What to write |
|---|---|
| Authenticated HTTP call to a Zoho service in Deluge | `connections { }` with `connector = <zoho_service>`; `connector = zoho_oauth` if the service is not listed by name |
| Authenticated HTTP call to a third-party API in Deluge | Built-in `connections { }` if `fetchAllConnector` lists the service; otherwise `connectors { }` + `connections { }` with `custom connector = <name>` |
| Deluge integration task (`zoho.<service>.*`, `SAPHANA.*`, `SAP.v1.*`, ...) that lists a connection parameter | `connections { }` (built-in if available, `zoho_oauth` for an unlisted Zoho service, else custom); pass its link name as the task's connection argument. Tasks whose doc says the connection is not applicable in Creator take none. |
| Sync Creator records with an external service module | `connections { }` + `datasources { }` — generate both as part of app creation (via `fetchAllConnector` → `fetchOneConnector`). Use `connector.link_name` (not `service_link_name`) for the connection's `connector` property. Connection block first, then datasource block, then integration components. Reuse an existing connection if one already exists for this connector. |
| Call a specific connector-defined action (e.g. create/update a record) directly from Deluge | `connections { }` (built-in, for that same connector — never custom) + `invokeAction` task in Deluge — discover actions via `fetchOneConnector`'s `action[]` array; connection is always mandatory but does **not** need to be authorized. See [invokeaction-task](../deluge/webhook/invokeaction-task.md). |
