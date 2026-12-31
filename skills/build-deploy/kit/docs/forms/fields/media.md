# Signature, Audio, Video, File Upload -- Detail

> **Parent**: [fields.md](../fields.md)
> **Image / Multi-Image** lives in its own file — see [image.md](image.md).

## Signature

```
type = signature
displayname = "<name>"
```

## Audio / Video

```
type = audio|video
displayname = "<name>"
duration = <int>                     -- max recording duration in SECONDS (number, unquoted)
```

> ⚠️ **`duration` limits** (value is in seconds):
> - `audio`: max **1800** seconds (30 minutes).
> - `video`: max **300** seconds (5 minutes).
> - Always a raw number — never quoted.

## File Upload / Multi-File

```
type = upload file
displayname = "<name>"
file count = <int>                   -- multi-file only. Max allowed: 10
browse = local_drive, google_docs, zoho_docs   -- comma-separated subset of allowed sources
```

> ⚠️ **Constraints**:
> - `file count` maximum supported value is **10**.
> - `browse` accepts only these values (any comma-separated subset): `local_drive`, `google_docs`, `zoho_docs`.
