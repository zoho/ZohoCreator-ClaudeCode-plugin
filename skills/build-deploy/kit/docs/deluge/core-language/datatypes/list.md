# List data type

A List stores an ordered collection of elements indexed from `0`. Elements may be of any supported Deluge datatype **except `File`**.

## Constraints

- Elements: any Deluge datatype **except File**.
- Max list size: **50,000** elements.
- A list can be untyped (mixed datatypes) or typed (restricted to one datatype — runtime error if a different type is added).

## Syntax

**Literal (untyped):**
```deluge
ZohoProducts = {"Creator", "CRM", "Projects", "Campaigns"};
prices = {99, 199, 299};
mixed = {"Item", 42, true};
```

**Empty / typed empty lists:**
```deluge
items      = List();             // untyped empty list (any datatype except File)
names      = List:String();      // text only
counts     = List:Int();         // integers only
prices     = List:Float();       // decimals only
events     = List:date();        // date / date-time only
flags      = List:Bool();        // true / false only
records    = List:Map();         // each element is a Key-Value (map)
```

## Operations

| Category | Functions |
|---|---|
| Positional access | `get()`, `contains()`, `remove()` |
| Search | `indexOf()`, `lastIndexOf()` |
| Range | `sublist()` |
| Set-like | `intersect()`, `sort()`, `distinct()` |
| Mutation | `add()`, `addAll()`, `clear()` |

## Notes

- List indices start at `0`.
- For the full list of built-in functions, see [built-in-functions/lists/index.md](../../built-in-functions/lists/index.md).
- For Creator field types backed by List, see [forms/fields.md](../../../forms/fields.md) (rows for `checkboxes`, `list`).
