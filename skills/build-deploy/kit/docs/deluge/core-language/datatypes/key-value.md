# Key-Value data type

A Key-Value (also called a map) stores values addressable by unique keys.

## Constraints

- **Keys**: primitive datatypes only — `Text`, `Number`, `Decimal`, `Boolean`. Keys must be unique; re-assigning the same key overwrites the previous value.
- **Values**: any supported Deluge datatype, including lists and other maps.

## Syntax

**Empty map (constructor):**
```deluge
config = Map();
```

**Literal — single-type values:**
```deluge
ZohoProduct = {"Product" : "Creator", "Version" : 5};
```

**Literal — nested list as value:**
```deluge
catalog = {"Products" : {"Zoho Creator", "Zoho Chat", "Zoho CRM"}};
```

**Literal — nested map as value:**
```deluge
employee = {"Name" : "John", "Address" : {"City" : "Pleasanton", "State" : "CA"}};
```

## Notes

- For the built-in functions applicable to the Key-Value data type, see [built-in-functions/maps/index.md](../../built-in-functions/maps/index.md).
