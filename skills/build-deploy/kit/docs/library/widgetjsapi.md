# Widget JS API v2

Reference for the Zoho Creator **JS API v2** used inside a widget's `app/widget.html` (and any JS it loads). Source: https://www.zoho.com/creator/help/js-api/v2/ — based on REST API v2.1.

## Setup (v2)

Include the v2 SDK. **No `ZOHO.CREATOR.init()` call is needed** — initialisation is a v1-only step. Call the tasks directly.

```html
<script src="https://static.zohocdn.com/creator/widgets/version/2.0/widgetsdk-min.js"></script>
<script>
    ZOHO.CREATOR.UTIL.getInitParams().then(function (response) {
        // widget logic
    });
</script>
```

Rules:
- Use the `version/2.0` URL. **Do not** use `js.zohostatic.com/.../version/1.0/...` and **do not** mix v1 (`ZOHO.CREATOR.API.*`, `ZOHO.CREATOR.init()`) with v2 calls — v1 tasks stop working once the URL is v2.
- Every task is `ZOHO.CREATOR.<GROUP>.<task>(config).then(function (response) { ... })`.
- `app_name` is optional everywhere: only set it to reach another app in the same Creator account; it defaults to the current app.
- A response `code` of `3000` is success. Error codes: https://www.zoho.com/creator/help/api/v2/status-codes.html
- Re-upload the widget package after any JS change.

## Search criteria (`criteria` strings)

Every `criteria` value in this API (`DATA.getRecords`, `DATA.getRecordCount`, `DATA.deleteRecords`, ...) MUST follow the REST API v2.1 search-criteria syntax: https://www.zoho.com/creator/help/api/v2.1/get-records.html#search_criteria — **not** Deluge `[field == value]` syntax, SQL, or JS.

**Shape:** one or more expressions, each `<field link name> <operator> <value>`, joined by `&&` (AND) / `||` (OR), grouped with `()`. Section and add-notes fields cannot be used.

**Operators:** `==`, `!=`, `=`, `>`, `>=`, `<`, `<=`, and string methods `.contains()`, `.startsWith()`, `.endsWith()`.

**Value formatting by field type:**

| Field type | Value format | Example |
|---|---|---|
| Single line, email, phone, drop-down, radio | double-quoted string | `Order_Status == "Open"` |
| Multi-line | double-quoted, use `.contains()` | `Feedback.contains("it's awesome")` |
| Number, decimal, currency | unquoted number | `Total >= 100.00`, `Total < 50` |
| Decision box (boolean) | unquoted `true` / `false` | `Expedited_Delivery = false` |
| Date / time / date-time | **single-quoted**, in the app's date/time format | `Appointment_Date = '13-Apr-2020'` |
| Lookup / integration | the looked-up **record ID**, unquoted — never the display value | `Product == 3888832000000113058` |
| Multi-select, checkbox, multi-select lookup | ONE value per expression; AND needs two expressions | `Hobbies.contains("Reading")`, `Hobbies = "Reading" && Hobbies = "Hiking"` |
| Name (sub-fields) | dot notation | `Name.last_name == "Boyle"`, `Name.first_name.startsWith("Pat")` |

**More examples:**
- Not empty: `Name.last_name != ""`
- Range: `Appointment_Date >= '13-Apr-2020' && Appointment_Date <= '18-Apr-2020'`
- OR: `Order_Status == "Open" || Order_Status == "In-progress"`
- Mixed: `Status == "Open" && Total > 250.00`
- Match-all (e.g. `deleteRecords`): `ID != 0`

**Rules for widget code:**
- Always use field **link names**, never display names.
- Build the string from variables with the right quoting for the field type (dates in single quotes in the app's format, lookups as IDs). Escape or reject user-typed values that contain a double quote before concatenating into a criteria string.
- Wrap compound expressions in `()` when mixing `&&` and `||`.
- `criteria` cannot filter an integration form's report.
- Without `criteria`, `getRecords` returns the first batch of the report in its predefined sort order.

## Tasks

| Group | Tasks |
|---|---|
| `DATA` | `addRecords`, `getRecordById`, `getRecords`, `getRecordCount`, `updateRecordById`, `updateRecords`, `deleteRecordById`, `deleteRecords` |
| `PUBLISH` | `addRecords`, `getRecordById`, `getRecords` — for published pages usable without a Creator account; need `private_link` |
| `FILE` | `uploadFile`, `readFile` |
| `META` | `getFields`, `getForms`, `getReports`, `getPages`, `getSections`, `getApplications`, `getApplicationsByWorkspace` |
| `UTIL` | `setImageData`, `navigateParentURL`, `getInitParams`, `getQueryParams`, `getWidgetParams` |

Only the tasks with a section below were checked against their official pages. The other names in the table (`updateRecordById`, `updateRecords`, `deleteRecordById`, `getReports`, `getPages`, `getSections`, `getApplications`, `getApplicationsByWorkspace`, `uploadFile`, `readFile`, `setImageData`, `navigateParentURL`) are derived from the official task titles and their exact spelling and parameters are **unverified** — confirm on the task's page under `https://www.zoho.com/creator/help/js-api/v2/` before relying on them, using the same `config` + `.then` pattern.

### DATA.getRecords

```javascript
ZOHO.CREATOR.DATA.getRecords({ app_name: "zylker", report_name: "All-Timesheet", criteria: "(Status == \"Open\")" })
  .then(function (response) { /* response.data = [ { ID, <Field_Link_Name>: ... }, ... ] */ });
```

| Param | Required | Notes |
|---|---|---|
| `report_name` | yes | Report link name |
| `criteria` | no | Filter string — see [Search criteria](#search-criteria-criteria-strings) |
| `field_config` | no | `detail_view`, `quick_view` (default), `custom`, `all` |
| `fields` | with `custom` | Comma-separated field link names |
| `max_records` | no | 200, 500 or 1000 (default) |
| `record_cursor` | no | Cursor from the previous response to fetch the next batch (there is no `page`/`pageSize`) |

**No records is NOT an error — always handle codes `9220`, `9280` and `9290`.** When nothing matches (an empty report, or a `criteria` that matches no rows), Creator does not return an empty `data` array: the request fails with **HTTP 400** and error code `9220`, `9280` or `9290` in the response body, so the promise **rejects**. Left unhandled, the request shows as failed and the widget surfaces an error in the UI for what is a perfectly normal state. Every `getRecords` call (`DATA` and `PUBLISH`) MUST catch the rejection, treat `9220`, `9280` and `9290` — and only those three — as an empty result, and rethrow/show anything else:

```javascript
function isNoRecords(err) {
  // The 400 body may arrive parsed, as a JSON string, or nested; look for the code in all of them.
  var body = err && (err.responseText || err.response || err.data || err);
  var text = typeof body === "string" ? body : JSON.stringify(body || {});
  return /^(9220|9280|9290)$/.test(String(err && err.code)) || /"code"\s*:\s*"?(9220|9280|9290)"?/.test(text);
}

function fetchRecords(config) {
  return ZOHO.CREATOR.DATA.getRecords(config)
    .then(function (response) { return response.data || []; })
    .catch(function (err) {
      if (isNoRecords(err)) { return []; }   // HTTP 400 + code 9220/9280/9290: render the empty state
      throw err;                                                // real failure: let the caller show it
    });
}
```

Render an empty state (e.g. "No records found") from the `[]`, not an error message. Do not swallow other codes, and do not treat a missing `data` as the signal. The 400 is expected for these codes only — do not treat other 400s as empty. The exact shape of the rejected value is unverified, which is why `isNoRecords` checks several places; if it never matches, log the rejected value once and read the code from where it actually sits.

### DATA.getRecordById

```javascript
ZOHO.CREATOR.DATA.getRecordById({ report_name: "All-Timesheet", id: "2000000193171" })
  .then(function (response) { /* response.data = { ID, ... } */ });
```

Params: `report_name` (yes), `id` (yes), optional `field_config` and `fields` as above.

### DATA.getRecordCount

```javascript
ZOHO.CREATOR.DATA.getRecordCount({ report_name: "All-Timesheet", criteria: "(Single_Line == \"High\")" })
  .then(function (response) { var n = Number(response.result.records_count); });
```

`records_count` is a **string**.

### DATA.addRecords

```javascript
ZOHO.CREATOR.DATA.addRecords({
    form_name: "timesheet",
    payload: { data: { Name: { first_name: "James", last_name: "Kyle" } } }
}).then(function (response) { if (response.code == 3000) { /* response.data.ID */ } });
```

- Keys inside `data` are field **link names**.
- Max 200 records per request.
- Optional `payload.skip_workflow`: list of `form_workflow`, `schedules`, `all`.

### DATA.deleteRecords

```javascript
ZOHO.CREATOR.DATA.deleteRecords({
    report_name: "All-Timesheet",
    process_until_limit: "true",
    payload: { criteria: "(Status == \"Invalid\")", skip_workflow: ["schedules"] }
}).then(function (response) { /* response.result[] per record; response.more_records if more remain */ });
```

- `payload.criteria` is **required** (use `"ID!=0"` to match all). Max 200 per call; pass `more_records` back to continue.

### PUBLISH.addRecords

Same as `DATA.addRecords` plus a required `private_link` (the alphanumeric string after the form link name in the form's permalink).

### META.getForms / META.getFields

```javascript
ZOHO.CREATOR.META.getForms({ app_name: "zylker" }).then(function (r) { /* r.forms = [{ display_name, link_name, type }] */ });
ZOHO.CREATOR.META.getFields({ form_name: "timesheet" }).then(function (r) { /* r.fields = [{ display_name, link_name, type, mandatory, unique }] */ });
```

### UTIL

```javascript
ZOHO.CREATOR.UTIL.getInitParams().then(function (r) { /* { scope, envUrlFragment, appLinkName, loginUser, themeBrandColor } */ });
ZOHO.CREATOR.UTIL.getQueryParams().then(function (r) { /* query parameters configured in the page that holds the widget, e.g. { Name: "Zylker" } */ });
ZOHO.CREATOR.UTIL.getWidgetParams().then(function (r) { /* the widget's declared config parameters, e.g. r.Title */ });
```

`getQueryParams` returns the query parameters and values configured in the page that holds the widget. Whether a page's typed parameters (e.g. `Booking_Date`) are exposed through it has not been confirmed — verify in a real page, or pass values to the widget as `getWidgetParams` config fields.

### Opening a Creator form/report with prefilled values (`#Form:` / `#Report:` URLs)

```javascript
// Parameters are prefilled by field link name: #Form:<FormLinkName>?<Field_Link_Name>=<value>
ZOHO.CREATOR.UTIL.navigateParentURL({ action: "open", url: "#Form:Bookings?Bed_Spot=" + label, window: "same" });
```

- **Do NOT wrap the value in `encodeURIComponent()`** (or any other encoder) when building a `#Form:` / `#Report:` / `#Page:` URL. Creator encodes query-parameter values itself when it opens the component, so a pre-encoded value is encoded twice (`Window Seat` -> `Window%20Seat` -> `Window%2520Seat`) and the field is prefilled with the literal `%20` text. Pass the raw value.
- The same applies to values read back with `getQueryParams()` / `getWidgetParams()`: treat them as already-decoded text and do not decode or re-encode them.
- Raw values are only safe for plain text. If a value can contain `&`, `#`, `=`, `%` or `+`, do not put the label in the URL — look up the record `ID` (for a lookup field) or use a different prefill mechanism, because those characters would break the query string.
- Only ever encode once, and only for a real external URL (`https://...?q=`) that Creator is not going to process.
- This `navigateParentURL` page only documents `action`, `url` and `window`; it says nothing about encoding, so this rule is based on observed behaviour — re-verify if Creator's behaviour changes.

## Notes for generated widgets

- Prefer `getQueryParams` for page parameters and `getWidgetParams` for widget-level config; do not hardcode either.
- Build UI in plain HTML/CSS/JS inside `app/`; do not rely on build tooling.
- Use report/form/field **link names**, never display names.
- Never apply `encodeURIComponent` to values placed in `#Form:`/`#Report:`/`#Page:` URLs (double encoding) — see "Opening a Creator form/report with prefilled values".
- Any `criteria` string must follow the [Search criteria](#search-criteria-criteria-strings) rules above.
