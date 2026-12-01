# Form Restrictions -- Detail

> **Parent**: [forms.md](../forms.md)

Restrictions limit form submissions declaratively. Use these instead of writing validation workflows.

## Syntax

```
properties
{
    start time
    {
        time = '<formatted_date>'
        start message = "<message>"              -- if non-empty
    }
    end time
    {
        time = '<formatted_date>'
        expiration message = "<message>"         -- if non-empty
    }
    total entries
    {
        allowed count = <int>
        exceed message = "<message>"             -- if non-empty
    }
    entries per user
    {
        allowed count = <int>
        exceed message = "<message>"             -- if non-empty
    }
    entries per ip
    {
        allowed count = <int>
        exceed message = "<message>"             -- if non-empty
    }
}
```

Each sub-block appears only when its restriction is configured. Messages are emitted only when non-empty.

> ⚠️ **`start time` / `end time` date format**: The `time` value must use the application's configured date format (set via `date format` in the top-level `application` block). For example, if the app uses `dd-MMM-yyyy`, the value must be `'15-Jan-2025'`.

## Example

```
properties
{
    total entries
    {
        allowed count = 500
        exceed message = "Registration limit reached"
    }
    entries per user
    {
        allowed count = 1
        exceed message = "You have already registered"
    }
}
```
