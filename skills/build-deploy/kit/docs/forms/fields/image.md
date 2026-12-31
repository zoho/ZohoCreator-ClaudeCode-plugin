# Image / Multi-Image Field -- Detail

> **Parent**: [fields.md](../fields.md)

## Syntax

```
type = image
displayname = "<name>"
source = <sources>                   -- file, camera, public_url (comma-separated combo)
annotation = true                    -- if annotation needed
compression = true                   -- if compression needed
file count = <int>                   -- multi-image only
aspect ratio = <ratio>               -- single image only
target = same window                 -- single-image only. if same-window display needed
enable = link, title                 -- single-image only. comma-separated subset.

-- Camera-related attributes (emit when source includes `camera`)
camera = primary|secondary           -- default camera to open
switch camera = true                 -- if user can switch front/rear
show gallery = true                  -- if gallery access needed
timer allowed = true                 -- if capture timer needed
preview duration = <int>             -- 0 = preview until user taps. Other allowed: 3, 5, 10, 15, 20 (auto-close after N seconds)
submit onscan = true                 -- if form should submit immediately after capture
show onload = true                   -- if camera should open before the form is shown
```

## Image Source Combinations

| Combo | `source` value | Notes |
|---|---|---|
| Link only | `public_url` | Single-image only |
| Upload only | `file` | |
| Camera only | `camera` | |
| Upload + camera | `file,camera` | |
| All three | `public_url,file,camera` | Single-image only |

> ⚠️ **Multi-image rules** (when `file count > 1`):
> - `source` does NOT accept `public_url` — use only `file`, `camera`, or `file,camera`.
> - `target` is NOT supported — do not emit.
> - `enable` is NOT supported — do not emit.

## Aspect Ratio Values (single image only)

Landscape: `original`, `square`, `3:2`, `5:3`, `4:3`, `5:4`, `7:5`, `16:9`
Portrait: `2:3`, `3:5`, `3:4`, `4:5`, `5:7`, `9:16`
