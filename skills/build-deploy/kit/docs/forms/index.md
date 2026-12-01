# Forms -- Documentation Index

## Primary References

| Document | Description |
|---|---|
| [fields.md](./fields.md) | **Start here for fields.** All field types, critical rules, type reference table with detail page links. |
| [forms.md](./forms.md) | Form-level structure -- wrapper, title, properties, actions, blueprint, restrictions, geofencing. |

## Detail Pages -- MUST ReadDoc before using these features

> **IMPORTANT**: The summary docs (`fields.md`, `forms.md`) give an overview but do NOT contain enough detail for correct syntax. You MUST ReadDoc the relevant detail page below before writing any file that uses these features.

### Field Details (under `fields/`)

| Document | MUST ReadDoc when using |
|---|---|
| [fields/section_rules](./fields/section_rules.md) | Section fields (`type = section`) |
| [fields/lookup](./fields/lookup.md) | Lookup fields (`type = picklist` with `values = Form.ID`) |
| [fields/name](./fields/name.md) | Name composite field (`type = name`) |
| [fields/address](./fields/address.md) | Address composite field (`type = address`) |
| [fields/subform](./fields/subform.md) | Sub-form / grid fields (`type = grid`) |
| [fields/choice](./fields/choice.md) | Static picklist, radio, multiselect, checkboxes |
| [fields/richtext](./fields/richtext.md) | Rich text fields (`type = richtext`) |
| [fields/currency_codes](./fields/currency_codes.md) | Currency fields (ISO code types) |
| [fields/formula_autonumber](./fields/formula_autonumber.md) | Formula (`type = formula`) or auto number (`type = autonumber`) fields |
| [fields/image](./fields/image.md) | Image / Multi-image fields (`type = image`) |
| [fields/media](./fields/media.md) | Signature, audio, video, file upload fields |
| [fields/special](./fields/special.md) | Barcode, QR code, AR, plain text fields |

### Form Details (under `forms/`)

| Document | MUST ReadDoc when using |
|---|---|
| [forms/actions](./forms/actions.md) | Form actions / button definitions |
| [forms/restrictions](./forms/restrictions.md) | Submission limits, time windows |
| [forms/geofencing](./forms/geofencing.md) | Geographic access restrictions |
| [forms/stateless_forms](./stateless_forms.md) | Stateless (DB-less) forms |

### Other

| Document | MUST ReadDoc when using |
|---|---|
| [integration_components.md](./integration_components.md) | Any form with `datasource = <link_name>` (integration form), any field using an external datasource (integration field), or reports backed by a datasource (integration report) |
| [AI_fields.md](./AI_fields.md) | AI / Zia field properties |
| [chat-agent.md](./chat-agent.md) | Chat Agent — AI-powered natural language assistant for querying and analyzing application data |
| [record-templates.md](./record-templates.md) | Record Templates — structured document layouts (invoices, certificates, etc.) generated from form records |
| [record-template-schema.md](./record-template-schema.md) | **MUST ReadDoc when writing a record template JSON** — full JSON schema: element types (heading, paragraph, field, subform/lookup, image, table, spacer), columns layout, images array, ID conventions |