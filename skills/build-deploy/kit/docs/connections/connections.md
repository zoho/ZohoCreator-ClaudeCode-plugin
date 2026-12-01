# Connections

A **connection** is a secure setup that handles the authorization process for connecting Zoho Creator to other Zoho or third-party services. Connections enable applications to exchange data seamlessly across workflows and integrated fields.

---

## Availability

- Available only on **paid Creator plans**.
- Can be created and managed by **super admins, admins, and developers** only.
- Accessible across all Zoho data centers.

---

## Connection Types

### System Connections

Auto-generated when you perform specific integrations (e.g. enabling a Zoho service integration). They require authorization from an administrative user before they can be used.

### User Connections

Created manually and subdivided into two categories:

- **Admin connections** — A single authorization controlled by an administrator. All users share the same authorized identity.
- **Logged-in user connections** — Each user authorizes independently. A "primary account" authorization is required for datasources and schedulers, since those run outside the context of any individual user session.

### Installed Connections

Bundled with marketplace applications. Users can authorize or revoke them, but cannot edit or delete them.

---

## Connection Modes

### Quick Connect (Zoho-Managed Credentials)

OAuth is handled automatically by Zoho — no client ID or client secret configuration required. This is the default mode; `connection mode` is omitted from the DS syntax.

### Custom Credentials (BYOC — Bring Your Own Credentials)

Your organization provides its own OAuth application credentials (client ID + secret). Offers greater control and is preferred when compliance or branding requirements prohibit using Zoho's shared OAuth application. Set `connection mode = byoc` in the DS syntax when using this mode.

---

## Use Cases

Connections are used to:

- Push candidate data from Creator forms to **Zoho Recruit**.
- Auto-populate customer information from **Zoho CRM** into Creator records.
- Send automated notifications via **Zoho Cliq**.
- Make authenticated HTTP calls to third-party APIs using the `invokeUrl` task in Deluge.

---

## DS Syntax

Each connection is a separate file at `library/integrations/connections/<connection_name>.ds`, containing only the identifier and its property block in parentheses.

```
<connection_name>
(
    displayname = "<Display Name>"
    user access = true                          // optional — omit for Administrators only
    auth per env = true                         // optional — omit when same auth across all environments
    connection mode = byoc                      // optional — omit for Quick connect (Zoho credentials)
    connector = <connector_link_name>
    permissions = {"<scope1>","<scope2>",...}
)
```

### Generation Rules

When generating a built-in connection (for a datasource, an integration task, `invokeUrl`/`invokeAPI`/`invokeAction`):

1. **Verify the service is available** — call `fetchAllConnector` first and match on the service name, never the auth type. Create a built-in connection if the service appears in the response. If it does not: a Zoho service uses the built-in `zoho_oauth` connector; a third-party service gets a custom connector + custom connection (see [custom-connectors.md](custom-connectors.md)). If the list cannot be fetched, ask the user. Never skip the connection (see [index](index.md) "Integration decision rule").
2. **Set the connection link name** — `connector.link_name` + `"_connection"` (e.g. `zohocrm_v2_connection`).
3. **Set `displayname`** — `connector.display_name` + `" Connection"` (e.g. `"Zoho CRM Connection"`).
4. **Set `connector`** — use the connector's `link_name` from the `fetchOneConnector` response (not `service_link_name`). Do not guess or hardcode it.
5. **Set `permissions`** — if permissions are explicitly specified by the user, use those. Otherwise pick from the top-level `permissions` array of the `fetchOneConnector` response (the OAuth scopes / API permissions defined at the connector level — do not look for them inside individual resources):
   - **Datasource connection** — use the whole top-level array (e.g. `["modules.read", "modules.write"]`).
   - **Any other connection** (integration task, `invokeUrl`/`invokeAPI`/`invokeAction`) — use **only the scopes the calls actually need**. Never copy the whole array: some connectors list hundreds (`zohoinventory` has 180 including `all_operations`; `zoho_oauth` has ~1000), and the user would be asked to authorize all of them. E.g. a single `zoho.inventory.markStatus` call needs only the Inventory scope for the module it updates.
6. **Reuse existing connections** — if `library/integrations/connections/` already contains a connection for this connector, reuse it instead of creating a new block.

For generating a **connection to a custom connector** (third-party services requiring custom OAuth/API key setup), refer to [custom-connectors.md](custom-connectors.md).

### Properties

When creating a connection, **explicitly evaluate every optional property** and include or omit it based on the connection's configuration. Do not silently skip them.

| Property | Required | Include when | Omit when |
|----------|----------|-------------|-----------|
| `displayname` | Yes | Always | — |
| `connector` | Yes | Always | — |
| `permissions` | Yes | Always | — |
| `user access = true` | No | Authorization Access is **All logged-in users** | Authorization Access is **Administrators only** |
| `auth per env = true` | No | Different authorizations are required per environment | Same authorization applies to all environments |
| `connection mode = byoc` | No | Connection Mode is **Custom credentials (BYOC)** | Connection Mode is **Quick connect** (Zoho-managed credentials) |

### Examples

`library/integrations/connections/zoho_bookings_connection1.ds`:
```
zoho_bookings_connection1
(
	displayname = "Zoho Bookings Connection1"
	user access = true
	auth per env = true
	connector = zoho_bookings
	permissions = {"get_all_appointments"}
)
```

`library/integrations/connections/bigin_by_zoho_crm_connection.ds`:
```
bigin_by_zoho_crm_connection
(
	displayname = "Bigin by Zoho CRM Connection"
	connector = zoho_bigin
	connection mode = byoc
	permissions = {"create_call","create_company","create_contact","create_event"}
)
```

- `zoho_bookings_connection1` — logged-in user access (`user access = true`), per-environment auth (`auth per env = true`), Quick connect mode (no `connection mode`).
- `bigin_by_zoho_crm_connection` — administrators only (no `user access`), same auth across environments (no `auth per env`), BYOC mode (`connection mode = byoc`).

---

## Points to Note

- The connection DS block must be generated whenever the app uses datasources, integration components, authenticated Deluge calls (`invokeUrl` / `invokeAPI` / `invokeAction`), or any Deluge integration task whose parameter table lists a connection argument (`zoho.<service>.*`, `SAPHANA.*`, `SAP.v1.*`, ...). Never skip it. Exception: tasks whose doc says the connection is "not applicable in Zoho Creator" (`zoho.crm.*`, `zoho.connect.*`, and the `zoho.sign.*` tasks whose doc says so) or that have no connection parameter (`zoho.map.*`, `zoho.sdp.invokeUrl`) take none — do not add one. Generate the connection block **before** writing the datasource block or Deluge call that references it, and pass its link name as the call's connection argument.
- Use a built-in connection whenever `fetchAllConnector` lists the service; for a Zoho service not listed by name use `zoho_oauth`; fall back to a custom connector + connection only for an unlisted third-party service or when the user explicitly asks for one (see [index](index.md) "Integration decision rule").
- After import, a connection must be **authorized** in Zoho Creator before data flows. This is a runtime step, not a DS generation concern.
- For logged-in user connections used in datasources or schedulers, a **primary account** authorization must be linked at runtime.
- A datasource can only be created if its associated connection has the **same authorization across all environments** and a primary authorization is linked. The [`invokeAction` task](../deluge/webhook/invokeaction-task.md) has no such requirement — the connection only needs to exist and reference the right connector; it does not need to be authorized to write or use the call.
- Installed connections (from marketplace apps) cannot be edited or deleted — only authorized or revoked.

---

## Related

- [Custom Connectors](custom-connectors.md) — defining your own connector with custom authentication (basic, API key, bearer token, OAuth 1/2, AWS signature)
- [Datasources](datasources.md) — creating datasources backed by a connection
- [invokeUrl task](../deluge/webhook/invokeurl-task.md) — using connections for authenticated HTTP calls in Deluge
- [invokeAPI task](../deluge/webhook/invokeapitask.md) — using connections for Zoho service API calls
- [invokeAction task](../deluge/webhook/invokeaction-task.md) — using connections for strongly-typed calls to connector-defined actions
