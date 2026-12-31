# Rich Text Field -- Detail

> **Parent**: [fields.md](../fields.md)

## Syntax

```
type = richtext
displayname = "<name>"
height = <int>px
toolbar = enable|disable
[
    <tool1>, <tool2>, ...
    font-size : {<index1>, <index2>, ...}
    font-family : {"<family1>", "<family2>", ...}
]
```

- `toolbar = disable` if no tool options are configured.
- `toolbar = enable` if any tool/font options are configured.
- The `[...]` block is only emitted when `toolbar = enable`.

## Toolbar Tools

| Tool string | Description |
|---|---|
| `style` | Bold / Italic / Underline |
| `strike-through` | Strikethrough |
| `script-text` | Superscript / Subscript |
| `font-color` | Font color picker |
| `background-color` | Highlight color |
| `alignment` | Left, center, right, justify |
| `bullets-and-numbering` | Lists |
| `indent` | Indent / outdent |
| `remove-formatting` | Clear formatting |
| `link` | Hyperlink |
| `table` | Table |
| `ruler` | Horizontal rule |
| `html` | Raw HTML |
| `code` | Code block |
| `quote` | Blockquote |

## Font Sizes

Specified by index (1--7):

| Index | 1 | 2 | 3 | 4 | 5 | 6 | 7 |
|---|---|---|---|---|---|---|---|
| Size (px) | 8 | 10 | 12 | 14 | 18 | 24 | 36 |

Example: `font-size : {2, 3, 4, 5}`

## Font Families

Quoted strings: `"Serif"`, `"Arimo"`, `"Ptmono"`, `"Heuristica"`, `"OpenSans"`, `"Tinos"`, `"Lato"`, `"DejaVuSans"`, `"ComicNeue"`, `"EBGaramond"`, `"RobotoCondensed"`, `"ArchivoBlack"`, `"Carlito"`, `"Barlow"`, `"Comfortaa"`, `"Montserrat"`, `"Nunito"`, `"Poppins"`, `"Quicksand"`, `"Raleway"`, `"Rubik"`, `"SourceSansPro"`.

Example: `font-family : {"Arimo", "Lato", "Poppins"}`

## Complete Example

```
Description
(
    type = richtext
    displayname = "Description"
    height = 200px
    toolbar = enable
    [
        style, strike-through, font-color, alignment, bullets-and-numbering, link, table,
        font-size : {2, 3, 4, 5},
        font-family : {"Arimo", "Lato", "Poppins"}
    ]
)
```
