# Integrations

Deluge tasks for integrating with Zoho products and select third-party services.

> **Connections:** most tasks in these categories (and connector tasks such as `SAPHANA.*`, `SAP.v1.*`) take a connection argument — **follow each task's parameter table**. When a task lists one, create the connection and pass its link name: built-in connection if `fetchAllConnector` lists the service, `zoho_oauth` for a Zoho service not listed by name, otherwise a custom connector + connection. Exceptions that take **no** connection in Zoho Creator: `zoho.crm.*`, `zoho.connect.*`, and the `zoho.sign.*` tasks whose doc says so (documented as "not applicable in Zoho Creator"), and `zoho.map.*`, `zoho.sdp.invokeUrl` (no connection parameter). Adding one there is a compile error. See [connections/index](../../connections/index.md).

## Available Categories

| Category | Description |
|----------|-------------|
| [Zoho](Zoho/index.md) | Tasks for Zoho products — CRM, finance, documents, collaboration, IT/admin, and more. |
| [Intuit](Intuit/index.md) | Create and fetch records in Quickbooks. |
| [salesforce](salesforce/index.md) | Create, fetch, search, and update Salesforce records. |
| [sms-integrations](sms-integrations/index.md) | Send SMS via third-party providers — Clockwork, Hoiio, Screen-Magic, Twilio. |

## Custom integrations

| Task | Description |
|------|-------------|
| [invokeUrl](../webhook/invokeurl-task.md) | HTTP client for accessing and modifying web resources, Zoho service APIs, and third-party APIs via full URL. *(lives in `webhook/`)* |
| [invokeAPI](../webhook/invokeapitask.md) | HTTP client for Zoho service APIs that auto-resolves the service domain — needs only the API path, not the full URL. *(lives in `webhook/`)* |
