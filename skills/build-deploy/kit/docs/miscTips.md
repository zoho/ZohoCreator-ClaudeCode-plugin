# Miscellaneous Platform Notes -- Tips & Tricks

Curated platform limits and gotchas that don't belong to one specific area.

### Maximum execution-statement limits
- Production: 5000 statements.
- Development / Stage (when environments enabled): 1000 statements (20% of prod).

Plan workflows so a single execution stays well under the limit when promoting from dev to prod.

### getJSON requires string values quoted
**When:** Building or receiving a JSON string for `getJSON()` to parse.
**Do:** Wrap all string and Date / Date-Time values in double quotes. Numbers do not need quotes. If a date value is returned as a native Date type (not a quoted string), `getJSON` fails with `Invalid collection string`.

### iOS browser image capture is unsupported
**When:** A user on iOS Safari tries to capture an image directly into an Image field.
**Do:** Document this as a known limitation -- the iOS browser does not expose the media API. Workarounds:
- Have users select from the photo library instead.
- Use the Zoho Creator mobile app, which has native media access.

### 40-second script termination
Long-running scripts terminate at 40 seconds. Avoid:
- `invokeurl` or `sendmail` inside large `for each` or `range` loops.
- Nested fetches over 200+ records each.

Split into Scheduled Workflows. See `deluge/tips/patternsTips.md` for batching patterns.

### Custom-PDF filename character set
Special characters supported in custom PDF filenames:

```
-  _  *  @  /  \  !  :  |  ~  &  .
```

Any other special character will be stripped or cause the filename to be rejected.

### Compress function limits
- Maximum input file size: 2 MB.
- Maximum output zip size: 500 KB. Exceeding throws an error.
- Only applies to files fetched via `invokeUrl` -- cannot compress files read directly from Creator file fields.

### SVG in `sendmail` image content
**When:** Embedding an image into an outgoing email body.
**Do:** Avoid SVG URLs -- many mail clients (including Gmail) render them as broken images. Use JPG or PNG instead.
