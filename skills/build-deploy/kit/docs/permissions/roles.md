# Roles -- Detail

> **Parent**: [index.md](index.md)

Roles define an organizational hierarchy controlling **data visibility**. Parent roles see records owned by child roles.

## Structure
The roles file contains just the `roles { ... }` block. Do NOT wrap in `share_settings { }`.

```
roles
{
    "<Root_Role>"
    {
        description            = "<desc>"
        share data with peers  = true           -- only if enabled

        "<Child_Role>"
        {
            description = "<desc>"
            "<Grandchild>"
            {
                ...                             -- any depth
            }
        }
    }
}
```

## Properties

| Property | Condition | Description |
|---|---|---|
| `description` | Present in metadata | Human-readable role description |
| `share data with peers` | Value is `true` | Users at same level see each other's records. Omitted when false. |

## Rules

- Single root role. All others are nested children.
- Roles can nest to any depth.
- `share data with peers = true` is only emitted when explicitly true.
- `description` is only emitted when present.

## Examples

**Two-level:**
```
roles
{
    "Manager"
    {
        description = "Department manager"
        "Employee"
        {
            description = "Standard employee"
        }
    }
}
```

**Branching with peer sharing:**
```
roles
{
    "CEO"
    {
        description = "Chief Executive"
        "VP_Sales"
        {
            description            = "Sales head"
            share data with peers  = true
            "Sales_Manager"
            {
                description            = "Regional manager"
                share data with peers  = true
                "Sales_Rep"
                {
                    description = "Sales representative"
                }
            }
        }
        "VP_Engineering"
        {
            description = "Engineering head"
            "Tech_Lead"
            {
                description = "Team lead"
                "Developer"
                {
                    description = "Software developer"
                }
            }
        }
    }
}
```
