# App language identification

This task fetches the language in which a Zoho Creator application is accessed. The returned value can vary between users depending on their individual language settings. This task is only applicable to Zoho Creator and is supported in all events.

**Return type:** TEXT — the language in which the application is accessed.

## Syntax

```
<variable> = thisapp.localization.language();
```

| Parameter  | Data type | Description                      |
|------------|-----------|--------------------------------|
| `<variable>` <br> (optional)  | TEXT    | Variable that will hold the returned value |

## Example

```
language = thisapp.localization.language();
```
