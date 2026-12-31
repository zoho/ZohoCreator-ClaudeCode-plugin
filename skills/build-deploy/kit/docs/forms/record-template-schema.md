# Record Template JSON Schema

Record templates are `.ds` files at `components/<FormName>/form/record-template/<TemplateName>.ds`. Each file has a name block with `displayname` and a `content` block that holds the **JSON layout** directly:

```
Invoice_Template
{
    displayname = "Invoice"
    content = {
        <JSON layout here>
    }
}
```

This page documents the JSON object that goes inside `content = { ... }`.

> **See also**: [record-templates.md](./record-templates.md) for file structure and generation rules.

---

## Top-Level Structure

```json
{
  "pageNumberOption": null,
  "orientation": "null",
  "images": [
    { "fileName": "", "imageId": "", "imageType": "", "fileId": "" }
  ],
  "imageId": "",
  "isFooterEnabled": false,
  "containerStyle": "",
  "templateStyle": "text-align: left; width: 793.7px; background-image: none",
  "version": "2",
  "layout": "1",
  "mainLayout": [],
  "resize": "a4",
  "themeFont": "lato",
  "isHeaderEnabled": false
}
```

### Top-Level Fields

| Field | Default | Description |
|---|---|---|
| `resize` | `"a4"` | Page size: `"a4"`, `"a3"`, `"letter"`, `"legal"` |
| `orientation` | `"null"` | `"null"` = portrait; `"landscape"` = landscape |
| `themeFont` | `"lato"` | Font family for the whole template |
| `templateStyle` | see above | CSS on the page container; keep default width `793.7px` |
| `isHeaderEnabled` | `false` | Show page header |
| `isFooterEnabled` | `false` | Show page footer |
| `version` | `"2"` | Always `"2"` |
| `layout` | `"1"` | Always `"1"` |
| `images` | see below | All images used anywhere in the template (see [Images Array](#images-array)) |
| `mainLayout` | `[]` | Array of row objects — all template content lives here |

---

## mainLayout

An ordered array of **row** objects. Each row has a sequential `id` (integer, starting at 1) and an `elements` array.

```json
{ "elements": [...], "id": 1 }
```

Each item in `elements` is a **columns wrapper** — the only top-level element type.

---

## Columns Wrapper

Every content element is placed inside a `columns` wrapper that controls horizontal layout.

```json
{
  "type": "columns",
  "element": {
    "split": "100",
    "id": "u_elem_<unique_number>",
    "elemStyle": "",
    "collayouts": [
      {
        "colElements": [ <one content element> ],
        "style": "",
        "id": "u_elem_<unique_number>"
      }
    ]
  }
}
```

- **`split`**: comma-separated column width percentages summing to 100.
  - Single column: `"100"`
  - Two equal columns: `"50,50"`
  - Three columns 30/40/30: `"30,40,30"`
- **`collayouts`**: one entry per column. Each entry has a `colElements` array with the content element for that column.

---

## Element Types

### Heading

`type: "text"` with `<h1>` HTML in `content`. Default font size is 28px.

```json
{
  "type": "text",
  "element": {
    "id": "u_elem_<unique_number>",
    "fields": [],
    "content": "<div style=\"background: rgba(0, 0, 0, 0); padding: 0px\">\n  <h1 style=\"color: rgb(0, 0, 0); font-weight: 400; font-style: normal; text-align: left\">\n    <font style=\"font-size: 28px\">Your Heading Text</font>\n  </h1>\n</div>"
  }
}
```

Adjust `font-size`, `color`, `text-align`, `font-weight` inline as needed.

---

### Paragraph

`type: "text"` with `<p>` HTML in `content`. Default font size is 16px.

```json
{
  "type": "text",
  "element": {
    "id": "u_elem_<unique_number>",
    "fields": [],
    "content": "<div style=\"background: rgba(0, 0, 0, 0); padding: 0px\">\n  <p style=\"color: rgb(0, 0, 0); font-weight: 400; font-style: normal; text-align: left\">\n    <font style=\"font-size: 16px\">Your paragraph text here.</font>\n  </p>\n</div>"
  }
}
```

Rich HTML is valid inside `content` — inline styles, spans, nested tags. Both heading and paragraph use `type: "text"`; the HTML tag (`<h1>` vs `<p>`) is what distinguishes them.

---

### Field

`type: "fields"`. Renders a form field's value (and optionally its label) pulled from the record being printed.

```json
{
  "id": "u_elem_<unique_number>",
  "type": "fields",
  "element": {
    "valueStyle": "width: 50%",
    "valueTextStyle": "",
    "fieldLayoutType": "2",
    "labelText": "Number",
    "wrapperStyle": "",
    "labelStyle": "width: 50%",
    "Label_Name": "Number",
    "labelTextStyle": ""
  }
}
```

**Field reference**: `"Label_Name": "<FieldLinkName>"` — the key is always the literal string `Label_Name` (never `Label_<FieldLinkName>`); the **value** is the field's link name (e.g. `"Label_Name": "Number"`, `"Label_Name": "Order_Amount"`).

**`fieldLayoutType`** — controls how the field is rendered:

| Value | Layout |
|---|---|
| `"1"` | Value only — field value with no label |
| `"2"` | Label + value — label on the left, value on the right (default) |
| `"6"` | Label right-aligned — like `"2"` but label text is right-aligned |
| `"4"` | Address — special layout for address composite fields |

**Style fields** (all optional, CSS string):

| Field | Description |
|---|---|
| `labelStyle` | CSS for the label cell (e.g. `"width: 50%"`) |
| `valueStyle` | CSS for the value cell (e.g. `"width: 50%"`) |
| `labelTextStyle` | CSS applied to the label text |
| `valueTextStyle` | CSS applied to the value text |
| `wrapperStyle` | CSS for the outer wrapper element |

**`labelText`**: The label displayed in the template. Defaults to the field's display name but can be customized to any string.

**Example — two fields side by side:**
```json
{
  "type": "columns",
  "element": {
    "split": "50,50",
    "id": "u_elem_1000000020",
    "elemStyle": "",
    "collayouts": [
      {
        "colElements": [
          {
            "id": "u_elem_1000000021",
            "type": "fields",
            "element": {
              "fieldLayoutType": "2",
              "labelText": "Name",
              "Label_Name": "Name",
              "labelStyle": "width: 40%",
              "valueStyle": "width: 60%",
              "labelTextStyle": "",
              "valueTextStyle": "",
              "wrapperStyle": ""
            }
          }
        ],
        "style": ""
      },
      {
        "colElements": [
          {
            "id": "u_elem_1000000022",
            "type": "fields",
            "element": {
              "fieldLayoutType": "2",
              "labelText": "Amount",
              "Label_Name": "Order_Amount",
              "labelStyle": "width: 40%",
              "valueStyle": "width: 60%",
              "labelTextStyle": "",
              "valueTextStyle": "",
              "wrapperStyle": ""
            }
          }
        ],
        "style": ""
      }
    ]
  }
}
```

---

### Subform / Lookup Field

`type: "lookupfields"`. Renders one or more fields from a subform or a lookup field's related form. Used when the field being referenced is a subform grid or a lookup that points to another form.

```json
{
  "id": "u_elem_<unique_number>",
  "type": "lookupfields",
  "element": {
    "fieldLayoutType": "2",
    "related_Form": "<RelatedFormId>",
    "labelText": "<SubformOrLookupFieldLabel>",
    "Label_Name": "<SubformOrLookupFieldLinkName>",
    "refFields": [
      {
        "fieldLayoutType": "2",
        "labelText": "<ColumnLabel>",
        "Label_Name": "<ColumnLinkName>"
      }
    ],
    "labelStyle": "width: 50%",
    "valueStyle": "width: 50%",
    "labelTextStyle": "",
    "valueTextStyle": "",
    "wrapperStyle": ""
  }
}
```

**Key properties:**

| Property | Description |
|---|---|
| `related_Form` | The related form's identifier. For **subforms**: the system ID (format `ZC_SUBFORM_<number>`). For **lookup fields**: the form name (link name of the form the lookup points to). |
| `Label_Name` | **Fixed key** — the value is the subform or lookup field's link name in the parent form (same convention as `fields` elements). |
| `refFields` | Array of columns/fields to show from the related form. |

**Each `refFields` entry:**

| Property | Description |
|---|---|
| `fieldLayoutType` | Same values as for `fields` elements (`"1"`, `"2"`, `"6"`, `"4"`) |
| `labelText` | Label to display for this column |
| `Label_Name` | **Fixed key** — the value is the field's link name in the subform/related form (e.g. `"Added_User"`, `"SFName"`) |

> **Note on `Label_Name` in `refFields`**: Same convention as `fields` elements — the key is always the literal string `"Label_Name"` and the **value** is the field link name.

> **Limitation**: The `related_Form` value for subforms is an internal platform ID (format `ZC_SUBFORM_<number>`) that cannot be determined from the DS files alone. **Do not attempt to generate `lookupfields` elements for subform fields** — inform the user that subform field references in record templates require the internal subform ID which is only available from the platform after the app is deployed.

**Example — lookup field, full width, showing three fields of the linked form:**

For a lookup:
- `related_Form` is the **form name** — the link name of the form the lookup points to.
- `Label_Name` is the **lookup field** in the parent form — its link name as written in the DS file (e.g. `Add_Order`), not its display label (`Add Order`, which goes in `labelText`).

In this example the lookup field happens to have the same name as its form, so both values are `Add_Order`. `refFields` can list any field of the linked form, including the system fields `ID`, `Added_User` and `Added_Time`.

```json
{
  "type": "columns",
  "element": {
    "split": "100",
    "id": "u_elem_7413220000000298",
    "elemStyle": "",
    "collayouts": [
      {
        "colElements": [
          {
            "id": "u_elem_741315",
            "type": "lookupfields",
            "element": {
              "valueStyle": "width: 50%",
              "valueTextStyle": "",
              "fieldLayoutType": "2",
              "related_Form": "Add_Order",
              "labelText": "Add Order",
              "wrapperStyle": "",
              "labelStyle": "width: 50%",
              "Label_Name": "Add_Order",
              "refFields": [
                {
                  "fieldLayoutType": "2",
                  "labelText": "ID",
                  "Label_Name": "ID"
                },
                {
                  "fieldLayoutType": "2",
                  "labelText": "Added User",
                  "Label_Name": "Added_User"
                },
                {
                  "fieldLayoutType": "2",
                  "labelText": "Added Time",
                  "Label_Name": "Added_Time"
                }
              ],
              "labelTextStyle": ""
            }
          }
        ],
        "style": ""
      }
    ]
  }
}
```

**Example — subform with three columns** (reference only — see the limitation above):
```json
{
  "id": "u_elem_1000000030",
  "type": "lookupfields",
  "element": {
    "fieldLayoutType": "2",
    "related_Form": "ZC_SUBFORM_436",
    "labelText": "Order Items",
    "Label_Name": "Order_Items",
    "refFields": [
      {
        "fieldLayoutType": "2",
        "labelText": "Item Name",
        "Label_Name": "Item_Name"
      },
      {
        "fieldLayoutType": "2",
        "labelText": "Quantity",
        "Label_Name": "Quantity"
      },
      {
        "fieldLayoutType": "2",
        "labelText": "Price",
        "Label_Name": "Price"
      }
    ],
    "labelStyle": "width: 50%",
    "valueStyle": "width: 50%",
    "labelTextStyle": "",
    "valueTextStyle": "",
    "wrapperStyle": ""
  }
}
```

---

### Image

`type: "image"`. Every image element **must** have a corresponding entry in the top-level `images` array with a matching `imageId`.

```json
{
  "type": "image",
  "element": {
    "imageId": "img_<unique_number>",
    "size": "M",
    "src": "<image_url>",
    "captionMargin": "0px auto",
    "alt": "",
    "caption": "",
    "selectFormCompId": "",
    "id": "u_elem_<unique_number>",
    "align": "left",
    "elemStyle": "border: 0px solid rgb(169, 169, 169); margin-right: 10px",
    "formCompId": ""
  }
}
```

| Field | Values | Description |
|---|---|---|
| `size` | `"S"`, `"M"`, `"L"`, `"F"` | Image display size (small/medium/large/full-width) |
| `align` | `"left"`, `"center"`, `"right"` | Horizontal alignment |
| `caption` | string | Optional caption below the image |
| `imageId` | `"img_<number>"` | Must match an entry in the top-level `images` array |
| `formCompId` | `""` | Leave empty for static images |

---

### Table

`type: "text"` with an HTML `<table>` in `content`. Tables are free-form HTML — define any number of rows and columns with inline styles.

```json
{
  "type": "text",
  "element": {
    "id": "u_elem_<unique_number>",
    "fields": [],
    "content": "<div style=\"\">\n  <table cellspacing=\"0\" style=\"margin: 0px auto; width: 100%; border: 1px solid rgb(51, 51, 51)\">\n    <tbody>\n      <tr>\n        <td width=\"50%\" style=\"border-right: 1px solid rgb(51, 51, 51); border-bottom: 1px solid rgb(51, 51, 51)\">Column A</td>\n        <td width=\"50%\" style=\"border-bottom: 1px solid rgb(51, 51, 51)\">Column B</td>\n      </tr>\n      <tr>\n        <td style=\"border-right: 1px solid rgb(51, 51, 51)\"><br /></td>\n        <td><br /></td>\n      </tr>\n    </tbody>\n  </table>\n</div>"
  }
}
```

Standard HTML table attributes — `cellspacing`, `width`, `border`, `colspan`, `rowspan` — are all valid.

---

### Spacer

`type: "spacer"`. `height` is a pixel value as a string.

```json
{
  "type": "spacer",
  "element": {
    "id": "u_elem_<unique_number>",
    "height": "25"
  }
}
```

Common heights: `"10"`, `"20"`, `"25"`, `"40"`, `"60"`.

---

## Images Array

The top-level `images` array registers every image used in the template. **Always include the default empty placeholder as the first entry:**

```json
"images": [
  { "fileName": "", "imageId": "", "imageType": "", "fileId": "" }
]
```

**URL image** (image hosted at a public URL):
```json
{
  "imageId": "img_<unique_number>",
  "src": "<image_url>",
  "imageType": "url"
}
```

**Uploaded image** (image uploaded to Creator):
```json
{
  "imageId": "img_<unique_number>",
  "imageType": "upload",
  "fileName": "<original_filename>",
  "fileId": "<creator_file_id>"
}
```

Each image entry's `imageId` must exactly match the `imageId` field in the corresponding `image` element in `mainLayout`.

---

## ID Generation

All `id` fields must be **unique within the template**. Use these conventions:

- **Element and column IDs**: `u_elem_<10-digit number>` — use a large starting number and increment per element. Example sequence: `u_elem_1000000001`, `u_elem_1000000002`, `u_elem_1000000003`, ...
- **Image IDs**: `img_<unique_number>` — any unique number. Example: `img_1000000001`.

The column wrapper's `id` and the first `colElement`'s `id` are typically different values.

---

## Complete Example — Single Column, All Element Types

```json
{
  "pageNumberOption": null,
  "orientation": "null",
  "images": [
    { "fileName": "", "imageId": "", "imageType": "", "fileId": "" },
    { "imageId": "img_1000000001", "src": "https://example.com/logo.png", "imageType": "url" }
  ],
  "imageId": "",
  "isFooterEnabled": false,
  "containerStyle": "",
  "templateStyle": "text-align: left; width: 793.7px; background-image: none",
  "version": "2",
  "layout": "1",
  "mainLayout": [
    {
      "elements": [
        {
          "type": "columns",
          "element": {
            "split": "100",
            "id": "u_elem_1000000001",
            "elemStyle": "",
            "collayouts": [
              {
                "colElements": [
                  {
                    "type": "text",
                    "element": {
                      "id": "u_elem_1000000002",
                      "fields": [],
                      "content": "<div style=\"background: rgba(0, 0, 0, 0); padding: 0px\">\n  <h1 style=\"color: rgb(0, 0, 0); font-weight: 400; font-style: normal; text-align: left\">\n    <font style=\"font-size: 28px\">Invoice</font>\n  </h1>\n</div>"
                    }
                  }
                ],
                "style": ""
              }
            ]
          }
        },
        {
          "type": "columns",
          "element": {
            "split": "100",
            "id": "u_elem_1000000003",
            "elemStyle": "",
            "collayouts": [
              {
                "colElements": [
                  {
                    "type": "image",
                    "element": {
                      "imageId": "img_1000000001",
                      "size": "M",
                      "src": "https://example.com/logo.png",
                      "captionMargin": "0px auto",
                      "alt": "",
                      "caption": "",
                      "selectFormCompId": "",
                      "id": "u_elem_1000000004",
                      "align": "left",
                      "elemStyle": "border: 0px solid rgb(169, 169, 169); margin-right: 10px",
                      "formCompId": ""
                    }
                  }
                ],
                "style": ""
              }
            ]
          }
        },
        {
          "type": "columns",
          "element": {
            "split": "100",
            "id": "u_elem_1000000005",
            "elemStyle": "",
            "collayouts": [
              {
                "colElements": [
                  {
                    "type": "text",
                    "element": {
                      "id": "u_elem_1000000006",
                      "fields": [],
                      "content": "<div style=\"background: rgba(0, 0, 0, 0); padding: 0px\">\n  <p style=\"color: rgb(0, 0, 0); font-weight: 400; font-style: normal; text-align: left\">\n    <font style=\"font-size: 16px\">Thank you for your order. Please find the details below.</font>\n  </p>\n</div>"
                    }
                  }
                ],
                "style": ""
              }
            ]
          }
        },
        {
          "type": "columns",
          "element": {
            "split": "100",
            "id": "u_elem_1000000007",
            "elemStyle": "",
            "collayouts": [
              {
                "colElements": [
                  {
                    "type": "text",
                    "element": {
                      "id": "u_elem_1000000008",
                      "fields": [],
                      "content": "<div style=\"\">\n  <table cellspacing=\"0\" style=\"margin: 0px auto; width: 100%; border: 1px solid rgb(51, 51, 51)\">\n    <tbody>\n      <tr>\n        <td width=\"50%\" style=\"border-right: 1px solid rgb(51, 51, 51); border-bottom: 1px solid rgb(51, 51, 51)\">Item</td>\n        <td width=\"50%\" style=\"border-bottom: 1px solid rgb(51, 51, 51)\">Amount</td>\n      </tr>\n      <tr>\n        <td style=\"border-right: 1px solid rgb(51, 51, 51)\"><br /></td>\n        <td><br /></td>\n      </tr>\n    </tbody>\n  </table>\n</div>"
                    }
                  }
                ],
                "style": ""
              }
            ]
          }
        },
        {
          "type": "columns",
          "element": {
            "split": "100",
            "id": "u_elem_1000000009",
            "elemStyle": "",
            "collayouts": [
              {
                "colElements": [
                  {
                    "type": "spacer",
                    "element": {
                      "id": "u_elem_1000000010",
                      "height": "25"
                    }
                  }
                ],
                "style": ""
              }
            ]
          }
        }
      ],
      "id": 1
    }
  ],
  "resize": "a4",
  "themeFont": "lato",
  "isHeaderEnabled": false
}
```

## Two-Column Layout Example

```json
{
  "type": "columns",
  "element": {
    "split": "50,50",
    "id": "u_elem_1000000011",
    "elemStyle": "",
    "collayouts": [
      {
        "colElements": [
          {
            "type": "text",
            "element": {
              "id": "u_elem_1000000012",
              "fields": [],
              "content": "<div style=\"background: rgba(0, 0, 0, 0); padding: 0px\"><h1 style=\"color: rgb(0, 0, 0); font-weight: 400; font-style: normal; text-align: left\"><font style=\"font-size: 28px\">Left Heading</font></h1></div>"
            }
          }
        ],
        "style": ""
      },
      {
        "colElements": [
          {
            "type": "text",
            "element": {
              "id": "u_elem_1000000013",
              "fields": [],
              "content": "<div style=\"background: rgba(0, 0, 0, 0); padding: 0px\"><p style=\"color: rgb(0, 0, 0); font-weight: 400; font-style: normal; text-align: right\"><font style=\"font-size: 14px\">Right column content</font></p></div>"
            }
          }
        ],
        "style": ""
      }
    ]
  }
}
```