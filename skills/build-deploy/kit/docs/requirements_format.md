# requirements.md — Normalized Requirements Format

Every uploaded specification document (BRD, RTM, SOP walkthrough, PDF, DOCX, XLSX) is
normalized into ONE `.zcreator/requirements.md` file before planning. The planner reads
this file as its sole requirements input and maps every entry to a plan segment. The
original attachments stay in `.zcreator/attachments/` and every entry carries a source
pointer back to them — this file is the index, never the replacement.

## Rules

1. **Atomic, not short.** One entry = one independently testable statement. Split a source
   requirement that bundles several behaviours into several entries. Conciseness comes from
   dropping boilerplate (empty review columns, sign-off rows, repeated table headers) —
   never from shortening or generalizing a requirement statement.
2. **Constants verbatim.** Numeric thresholds, rates, formats, and named values are copied
   exactly ("red when overdue beyond 90 days", "SGST 9% + CGST 9%", "10 rows/page").
   Never paraphrase a constant into a vague form ("derive from credit data").
3. **Preconditions are entries.** A condition buried in prose ("a customer must be visible
   in Balance to be billed") becomes its own entry, not a clause lost inside another.
4. **Buried references surface.** Screens, modules, menu items, or integrations mentioned
   only in passing (e.g. a navigation list naming a screen no requirement describes) go in
   the `Referenced but unspecified` section — they are the easiest items to lose.
5. **Stable IDs.** `R-001`, `R-002`, ... in source order. On later revisions, append new
   entries and mark dropped ones `(withdrawn)` — never renumber.
6. **Open questions are preserved, not resolved.** If the source document contains its own
   unanswered questions (query columns, "TBD", "to confirm"), list them under the entry
   they belong to. The planner surfaces them to the user; extraction never picks an answer.

## Layout

```markdown
# Requirements — <App / project name>

Sources: <attachment filename(s), relative path under .zcreator/attachments/>

## <Module / area name>

### R-001 — <short title>  [src: <doc section / req no / page>]
<One testable requirement statement. Full sentences; constants verbatim.>
- Constant: <exact value, if any>
- Open: <unanswered question from the source, if any>

### R-002 — ...

## Referenced but unspecified
- <Screen/module/integration named in passing> [src: ...] — <where it was mentioned>

## Non-functional
### R-0NN — ... (same entry shape)
```

## Example entry

```markdown
### R-018 — Credit control gate on inspection  [src: RTM 18.0]
Automatic credit check using the customer's Credit Limit / Credit Days runs at Initial
Inspection save. Indicator is green within limits and red when overdue beyond 90 days;
red blocks save so the casing cannot proceed until cleared.
- Constant: 90 days overdue threshold
- Open: Is an override (with approval) permitted for blocked credit cases?
```
