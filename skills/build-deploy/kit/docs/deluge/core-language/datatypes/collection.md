# Collection data type

A `Collection` is a unified container that holds **either** index-value entries (like a List) **or** key-value entries (like a Map) — never both at the same time. Once initialised with one shape it stays that shape.

## Sub-shapes

| Shape | Access | Keys / Indices | Order preserved? |
|---|---|---|---|
| Index-value | by numeric index starting at `0` | implicit `0, 1, 2, …` | Yes (insertion order) |
| Key-value | by key | unique keys; re-assigning overwrites | No |

## Constraints

- Max size: **25,000** in Zoho Creator; **50,000** in other Zoho services.
- **Keys** (key-value shape): primitive datatypes only — `Text`, `Number`, `Decimal`, `Boolean`. Must be unique.
- **Values** (both shapes): any Deluge datatype.
- A single Collection cannot mix index-value and key-value entries.

## Syntax

```deluge
items   = Collection();                                 // empty
gadgets = Collection("Mobile phone", "Laptop");         // index-value
details = Collection("Name":"Shawn", "Gender":"Male");  // key-value
```

## Common operations

```deluge
gadgets.insert("Hard disk", "Camera");        // append to index-value
details.insert("Company":"Zoho");             // add to key-value

first = gadgets.get(0);                       // fetch by index
name  = details.get("Name");                  // fetch by key

for each value in gadgets { info value; }     // iterate
```

## See also

- [built-in-functions/collections/index.md](../../built-in-functions/collections/index.md) — full collection function reference
- [list.md](list.md), [key-value.md](key-value.md) — typed alternatives when the shape is fixed up-front
