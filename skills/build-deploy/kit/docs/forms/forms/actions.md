# Actions and Buttons -- Detail

> **Parent**: [forms.md](../forms.md)

## Stateful Form Actions

Actions contain ONLY button definitions. No Deluge scripts inside actions -- scripts go in separate workflow files.

```
actions
{
    on add
    {
        <button definitions>
    }
    on edit
    {
        <button definitions>
    }
}
```

### Button Definition

```
<Button_Label>
(
    type = submit|reset|cancel
    displayname = "<Display Text>"
    tooltip = "<description>"                -- if non-empty
)
```

### Button Type Rules

| Type | Stateful | Stateless | Description |
|---|:-:|:-:|---|
| `submit` | yes | yes | Submit / save the form |
| `reset` | yes | yes | Reset fields to defaults |
| `cancel` | yes | NO | Cancel editing. Stateful forms only. |
| `button` | NO | yes | Custom button. Stateless forms only. Multiple allowed. |

> ⚠️ **Stateful block constraints**:
> - `on add` block: only `submit` and `reset` buttons are allowed.
> - `on edit` block: only `submit` and `cancel` buttons are allowed.

**Stateless forms** list buttons directly under `actions { }` — no `on add`/`on edit` wrappers. See [stateless_forms](../../stateless_forms.md).
