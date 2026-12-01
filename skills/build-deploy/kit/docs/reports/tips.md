# Reports -- Tips & Tricks

Curated platform pitfalls and idioms. Read with `reports/index.md`.

### Visible button `column header` must match the action's display name

**When:** Writing a `custom action` with `show action for each record = true`.
**Do NOT** default `column header` to `"Actions"`. Set it to the action's own display name:
```
custom action "Approve"
(
    workflow = WF_Approve
    show action for each record = true
    column header = "Approve"   ← matches the action name, NOT "Actions"
)
```
Only use a shared label (e.g. `"Actions"`) when you deliberately want multiple buttons to group under one column header.

---

### Search filters on large forms (>10k records)
**When:** Form has more than 10,000 records and you need to search a Multi-Select field in a report.
**Do:** Only these operators are available -- `Starts with`, `Ends With`, `Contains`, `Like`. Equality match is not available.

### Avoid loading large reports by default
**When:** A report with thousands of records would render on open.
**Do:** Configure search/criteria filters that must be set before data loads. Improves UI performance.

### Use conditional column visibility
**When:** Different users should see different columns/sections.
**Do:** Show only relevant columns per profile. Reduces clutter and improves usability.

### Building image URLs for templates / PDFs

**When:** An Image field needs to be embedded in HTML, a Record Template, or an email body.
**Do:** Use this reusable helper. Pass the raw Image value, the report name, the record ID, and the field link name:

```deluge
string GenerateImageUrl(string Image, string ReportName, int recid, string FieldName)
{
    suf_image_name = Image.getSuffix("image/");
    Imagename = suf_image_name.getPrefix("\" lowqual =");
    if (Imagename not in {"null", "", null})
    {
        url = zoho.appuri + "/report/" + ReportName + "/" + recid + "/" + FieldName + "/download-file?filepath=/" + Imagename + "&mediaType=1";
    }
    else
    {
        path = Image.getSuffix("src");
        path = path.getSuffix("\"").getPrefix("\"");
        pos = path.lastIndexOf("/");
        path = path.subString(pos + 1).trim();
        url = zoho.appuri + "/report/" + ReportName + "/" + recid + "/" + FieldName + "/download-file?filepath=/" + path + "&mediaType=1";
    }
    return url;
}
```

Usage:

```deluge
resp = Employees[Status == "Active"];
if (resp.count() > 0)
{
    EmpImage = resp.Image;
    if (EmpImage not in ["", " ", "null"])
    {
        ImageUrl = thisapp.GenerateImageUrl(EmpImage, "EmployeeReport", resp.ID, "Image");
    }
}
```
