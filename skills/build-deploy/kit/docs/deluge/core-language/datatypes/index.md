# Deluge Datatypes — Index

Data types define the kind of data stored in a variable and determine how that data can be used or manipulated. Different operations are valid only on compatible types (e.g., you cannot multiply a number by a date). Each datatype has its own detail page — link to the right page when you need full syntax, formats, or examples.

## Primitives

| Datatype | Description | Example Creator field | Detail |
|---|---|---|---|
| **Text** | A sequence of characters (string). Enclosed in double quotes. | Name, Email, Single Line, Multi Line | [text.md](text.md) |
| **Number** | Integer values in the 64-bit signed range. Operations involving decimals promote the result to `Decimal`. | Number, Auto Number | [number.md](number.md) |
| **Decimal** | Numeric values with a fractional part. | Currency, Percentage, Decimal | [number.md](number.md) |
| **Boolean** | `true` / `false`. Case-insensitive. Not quoted. | Decision Box | [boolean.md](boolean.md) |
| **Date** | Date-only value (no time). Enclosed in single quotes (e.g. `'15-Aug-1947'`). Internally backed by the date-time datatype with time defaulting to `00:00:00`. | Date | [date-time.md](date-time.md) |
| **Date-Time** | Date combined with a time component. Enclosed in single quotes (e.g. `'15-Aug-1947 19:00:00'`). | Date-Time, Prediction | [date-time.md](date-time.md) |
| **Time** | Standalone time-of-day value (Creator-only). Enclosed in single quotes. | Time | [time.md](time.md) |

## Compound

| Datatype | Description | Example Creator field | Detail |
|---|---|---|---|
| **List** | Ordered, indexable collection of elements (may be mixed types). | Checkbox, Multi Select | [list.md](list.md) |
| **Key-Value** | Map-like structure with unique keys → values. Re-assigning a key overwrites the previous value. | — | [key-value.md](key-value.md) |
| **Collection** | Unified container — holds either list-like or key-value entries (not both simultaneously). | — | [collection.md](collection.md) |
| **File** | File value (typically returned from `invokeUrl`, file fields, or Zoho integrations). Online-only; offline files are not supported. | File Upload, Image, Audio, Video | [file-data-type.md](file-data-type.md) |

> **Note:** `Null` is a built-in constant with no specific value and does not belong to any data type.

## See also

- [built-in-functions/common-functions/index.md](../../built-in-functions/common-functions/index.md) — type checks and conversions between datatypes
- [forms/fields.md](../../../forms/fields.md) — Creator field types and their underlying datatype
