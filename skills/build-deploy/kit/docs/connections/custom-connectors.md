# Custom Connectors

A **custom connector** lets you define your own authentication configuration for connecting Zoho Creator to a third-party service that `fetchAllConnector` does not list as a built-in connector (or when the user explicitly asks for a custom one). Once defined, a connection can be created against it just like any other connector.

---

## DS Syntax

Custom connectors need **two files per connector** — one for the connector
definition and one for the connection that uses it. Each file holds a SINGLE
entry with NO surrounding `connectors { }` / `connections { }` wrapper; the
wrapper is added automatically when the app is combined or committed.

- **`library/integrations/connectors/<connector_name>.ds`** — the `connectors { }` block, which defines one or more connectors and their auth configuration.

- **`library/integrations/connections/<connection_name>.ds`** — the `connections { }` block, which creates the actual connection entries that reference those connectors. This file is shared with all connection types.

**`library/integrations/connectors/<connector_name>.ds`** — one file per connector
```
<connector_name>
(
    displayname = "<Display Name>"
    description = "<Description>"
    auth type = "<auth_type>"
    configurations
    (
        // auth-type-specific properties
    )
)
```

**`library/integrations/connections/<connection_name>.ds`** — one file per connection
(same folder holds system connections; they differ only by using
`connector = <zoho_service>` instead of `custom connector = ...`)
```
<connection_name>
(
    displayname = "<Display Name>"
    custom connector = <connector_name>
)
```

### Properties

| Property | Required | Description |
|---|---|---|
| `displayname` | Yes | Display name for the connector or connection |
| `description` | Yes | Description of the connector |
| `auth type` | Yes | Authentication type (see below) |
| `configurations` | Yes | Auth-type-specific configuration block |
| `custom connector` | Yes (on connection) | References the connector name defined in the `connectors` block |

The `connections` entry for a custom connector uses `custom connector = <name>` and does not have `permissions`, `user access`, `auth per env`, or `connection mode` properties.

---

## Generation Rules

When generating a custom connection:

1. **Use when no built-in connector exists, or when the user asks for one** — call `fetchAllConnector` first and match on the **service name**, never on the auth type (the generic "Basic Authentication" / "OAuth2 Authentication" entries are Workday connectors, not a generic auth option).
   - Service listed → use a built-in connection ([connections](connections.md)) instead, unless the user explicitly asks for a custom connector.
   - Zoho service not listed by name (e.g. Zoho Directory, Zoho One) → use the built-in `zoho_oauth` connector, not a custom one.
   - Third-party service not listed → generate the custom connector and custom connection automatically (no explicit user request needed) — never leave the integration without a connection.
   - `fetchAllConnector` fails → do not guess; tell the user and ask whether to use a built-in or a custom connection.
2. **Determine the auth type** — ask the user which authentication method the third-party service uses if it is not specified. Choose from: `basic_auth`, `api_key`, `bearer_token`, `oauth_1`, `oauth_2`, `aws_signature`.
3. **Write to separate files** — each connector definition goes to its own `library/integrations/connectors/<connector_name>.ds`; each connection entry goes to its own `library/integrations/connections/<connection_name>.ds`. Never combine them into a single file, and never wrap a file's content in `connectors { }` / `connections { }`.
4. **Fill `configurations` strictly per auth type** — use only the properties defined for the selected auth type. Do not mix properties from other auth types.
5. **For `oauth_2`**, determine the grant type (`auth_code`, `auth_code_with_pkce`, or `client_credentials`) and include only the properties applicable to that grant type (see the grant type table below).
6. **Use placeholder values** for credentials and URLs (e.g. `"<client_id>"`, `"<token_url>"`) — never guess or fabricate real values. Because the connector is now generated without the user asking, always tell the user afterwards which placeholders they must fill in (in Creator's connector settings) before the connection can be authorized. In the connector's `permissions`, list only the scopes the calls need.
7. **The `connections` entry** needs only `displayname` and `custom connector = <connector_name>`. Do not add `permissions`, `user access`, `auth per env`, or `connection mode`.

---

## Authentication Types

`auth type` accepts one of: `basic_auth`, `api_key`, `bearer_token`, `oauth_1`, `oauth_2`, `aws_signature`.

> **Note:** The examples below include the `connectors { }` wrapper to show the full DS syntax. When writing the actual file, omit the wrapper — the file holds only the bare entry (see Generation Rule 3).

---

### basic_auth

`configurations` takes a `parameters` array. Each entry has a `key` and `displayname`. The keys are fixed as `username` and `password`.

```
connectors
{
    <connector_name>
    (
        displayname = "<Display Name>"
        description = "<Description>"
        auth type = "basic_auth"
        configurations
        (
            parameters = [{"key":"username","displayname":"<label>"},{"key":"password","displayname":"<label>"}]
        )
    )
}
```

---

### api_key

`configurations` takes a `parameters` array. Each entry has a `key`, `displayname`, and `location`. The key name is user-defined.

- `location` — where the key is sent: `header`, `querystring`, or `formdata`

```
connectors
{
    <connector_name>
    (
        displayname = "<Display Name>"
        description = "<Description>"
        auth type = "api_key"
        configurations
        (
            parameters = [{"key":"<param_name>","displayname":"<label>","location":"header|querystring|formdata"}]
        )
    )
}
```

---

### bearer_token

`configurations` takes a `parameters` array. Each entry has `key`, `displayname`, `location`, and `token_prefix`. The `key` is fixed as `Authorization`.

- `token_prefix` — the string prepended to the token value (e.g. `"Bearer"`, `"Token"`)

```
connectors
{
    <connector_name>
    (
        displayname = "<Display Name>"
        description = "<Description>"
        auth type = "bearer_token"
        configurations
        (
            parameters = [{"key":"Authorization","displayname":"<label>","location":"header","token_prefix":"<prefix>"}]
        )
    )
}
```

---

### oauth_1

`configurations` uses flat named properties. All values are strings.

```
connectors
{
    <connector_name>
    (
        displayname = "<Display Name>"
        description = "<Description>"
        auth type = "oauth_1"
        configurations
        (
            consumer key = "<consumer_key>"
            consumer secret = "<consumer_secret>"
            authorize url = "<url>"
            token url = "<url>"
            request token url = "<url>"
            revoke token url = "<url>"
        )
    )
}
```

---

### oauth_2

`configurations` uses flat named properties. The set of properties depends on `grant type`.

**3 grant types:** `auth_code`, `auth_code_with_pkce`, `client_credentials`

| Property | auth_code | auth_code_with_pkce | client_credentials |
|---|---|---|---|
| `client id` | Yes | Yes | Yes |
| `client secret` | Yes | No | Yes |
| `authorize url` | Yes | Yes | No |
| `token url` | Yes | Yes | Yes |
| `refresh token url` | Yes | Yes | No |
| `revoke token url` | Yes | Yes | No |
| `bearer name` | Yes | Yes | Yes |
| `expiry time` | Yes | Yes | Yes |
| `permission delimiter` | Yes | Yes | Yes |
| `grant type` | Yes | Yes | Yes |
| `client authentication` | Yes | Yes | Yes |
| `permissions` | Yes | Yes | Yes |

`permissions` is a map of `{"<scope_key>":"<scope_display_name>"}` pairs.

`auth_code_with_pkce` omits `client secret` — PKCE replaces it. `client_credentials` omits `authorize url`, `refresh token url`, and `revoke token url`.

#### auth_code

```
connectors
{
    <connector_name>
    (
        displayname = "<Display Name>"
        description = "<Description>"
        auth type = "oauth_2"
        configurations
        (
            client id = "<client_id>"
            client secret = "<client_secret>"
            authorize url = "<url>"
            token url = "<url>"
            refresh token url = "<url>"
            revoke token url = "<url>"
            bearer name = "<bearer_name>"
            expiry time = "<seconds>"
            permission delimiter = "<delimiter>"
            grant type = "auth_code"
            client authentication = "<method>"
            permissions = {"<scope_key>":"<scope_name>"}
        )
    )
}
```

#### auth_code_with_pkce

```
connectors
{
    <connector_name>
    (
        displayname = "<Display Name>"
        description = "<Description>"
        auth type = "oauth_2"
        configurations
        (
            client id = "<client_id>"
            authorize url = "<url>"
            token url = "<url>"
            refresh token url = "<url>"
            revoke token url = "<url>"
            bearer name = "<bearer_name>"
            expiry time = "<seconds>"
            permission delimiter = "<delimiter>"
            grant type = "auth_code_with_pkce"
            client authentication = "<method>"
            permissions = {"<scope_key>":"<scope_name>"}
        )
    )
}
```

#### client_credentials

```
connectors
{
    <connector_name>
    (
        displayname = "<Display Name>"
        description = "<Description>"
        auth type = "oauth_2"
        configurations
        (
            client id = "<client_id>"
            client secret = "<client_secret>"
            token url = "<url>"
            bearer name = "<bearer_name>"
            expiry time = "<seconds>"
            permission delimiter = "<delimiter>"
            grant type = "client_credentials"
            client authentication = "<method>"
            permissions = {"<scope_key>":"<scope_name>"}
        )
    )
}
```

---

### aws_signature

`configurations` uses flat named properties.

```
connectors
{
    <connector_name>
    (
        displayname = "<Display Name>"
        description = "<Description>"
        auth type = "aws_signature"
        configurations
        (
            aws region = "<region>"
            aws service name = "<service_name>"
        )
    )
}
```

---

## Related

- [Connections](connections.md) — connection types, modes, and DS syntax for Zoho-managed connectors
