# Record Templates

A **record template** presents the data in each record of a form in a meaningful, structured format. Common use cases include invoices, estimates, certificates, brochures, newsletters, and visiting cards.

## What Record Templates Do

- Convert form record data into formatted documents (PDF or inline content)
- Can be attached as PDF to email notifications or included inline
- Can be linked to a report as a print/export template
- Can be invoked from Deluge scripts (`sendmail` tasks) and workflow automation actions

## Template Components

| Component | Description |
|---|---|
| **Heading** | Large title text (`<h1>` HTML, font-size 28px by default) |
| **Paragraph** | Body text (`<p>` HTML, font-size 16px by default) |
| **Field** | Form field value (and optional label) pulled from the live record |
| **Subform / Lookup Field** | Fields from a subform or lookup's related form (`lookupfields` type) |
| **Image** | Static image from a URL or uploaded file |
| **Table** | Free-form HTML table (any rows/columns) |
| **Spacer** | Vertical whitespace (height in pixels) |

All components support custom inline styles (colors, alignment, font sizes).

---

## File Structure & Report Mapping

Each record template is its own `.ds` file named after its link name.

A report can use a record template in two places:

| Report property | Where the template is used | When to add it |
|---|---|---|
| `print template = <TemplateName>` | Print / PDF export of a record | **Default** — whenever you create a record template, add this to the associated report's `.ds` file in the same operation |
| `template = <TemplateName>` | Detail view of a record | **Only when the user explicitly asks** for the template in the detail view |

> **Mandatory pairing**: whenever you create a record template file you **MUST** also add `print template = <TemplateName>` to the associated report's `.ds` file in the same operation. Do **not** add `template = <TemplateName>` unless the user explicitly asks for the detail view to use the template.
>
> **Exception — `spreadsheet` reports**: `print template` is not supported on `spreadsheet` reports. Wire the template to a `list` report of the same form instead; if there is none, tell the user rather than adding `print template` to the spreadsheet.

Templates live **only under the form**, at `form/record-template/`. Never create a new template under `reports/<ReportName>/`. If several reports of the same form use one template, they all refer to it by name — there is still only one file.

**`components/<FormName>/form/record-template/<TemplateName>.ds`**:
```
<TemplateName>
{
    displayname = "<Display Name>"
    content = { ... }
}
```

**`components/<FormName>/reports/<ReportName>/<ReportName>.ds`** (excerpt):
```
<report_type> <ReportName>
{
    displayName = "<Display Name>"
    template = <TemplateName>          ← detail view — ONLY if the user explicitly asks
    print template = <TemplateName>    ← print / PDF export — always
    show all rows from <FormName>
    (
        <FieldName>
        ...
    )
}
```

The filename must match the template link name (`Invoice_Template.ds` for link name `Invoice_Template`).

At pack/commit time all template files of the form (from `form/record-template/`) are collected, wrapped in a `print template { }` block, and injected into the form body.

---

## Template File Format

Each `.ds` file has a name block with `displayname` and a `content` block containing the **JSON layout**:

```
<TemplateName>
{
    displayname = "<Display Name>"
    content = {
        "pageNumberOption": null,
        "orientation": "null",
        "images": [...],
        "imageId": "",
        "isFooterEnabled": false,
        "containerStyle": "",
        "templateStyle": "text-align: left; width: 793.7px; background-image: none",
        "version": "2",
        "layout": "1",
        "mainLayout": [...],
        "resize": "a4",
        "themeFont": "lato",
        "isHeaderEnabled": false
    }
}
```

The JSON inside `content = { ... }` defines the full visual layout. **MUST ReadDoc the schema before generating**: [forms/record-template-schema](./record-template-schema.md)

---

## Generation Rules

1. **Always ReadDoc** `forms/record-template-schema` before writing the content JSON — it contains the exact structure for every element type.
2. Write the template file to `components/<FormName>/form/record-template/<TemplateName>.ds` — never under `reports/<ReportName>/`. The filename must match the template link name.
3. **Always add `print template = <TemplateName>` to the associated report's `.ds` file in the same operation.** Creating the template file without wiring it into the report is incomplete. Never add `print template` to a `spreadsheet` report (see the exception above). Add `template = <TemplateName>` (detail view) as well **only** when the user explicitly asks for the template in the detail view.
4. The `<TemplateName>` is the link name (no spaces — use underscores). The `displayname` is the human-readable label.
5. The `content = { ... }` block holds the JSON layout exactly as described in the schema.
6. Every image element in the JSON must have a matching entry in the top-level `images` array.
7. All `id` fields in the JSON must be unique within the file.

---

## Usage

- **Email notifications**: Attach rendered output as PDF or embed inline
- **Report print/export**: `print template = <TemplateName>` in the report (not supported for `spreadsheet` reports)
- **Report detail view**: `template = <TemplateName>` in the report — only when explicitly requested
- **Deluge / Workflows**: Reference templates in `sendmail` and automation actions