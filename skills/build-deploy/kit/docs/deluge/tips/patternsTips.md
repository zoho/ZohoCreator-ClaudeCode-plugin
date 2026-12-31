# Deluge Patterns -- Tips & Tricks

Curated Deluge idioms and pitfalls from real customer cases. Read with `deluge/index.md`.

## Null & Empty Checks

### Use ifnull for safe comparison
**When:** A variable might be null, empty string, or whitespace.

```deluge
if (ifnull(var, "") != "") { ... }
// or
if (var not in ["", " ", "null"]) { ... }
```

Direct `var != null` returns true for empty strings -- usually not what you want.

### Field-type-specific null patterns
- Lookup / File / Date: `if (input.Field == null)`
- Multi-select: `if (input.Field.isEmpty())`
- String / number: `if (input.Field in ["", " ", "null"])`

## Fetch Patterns

### Never fetch a field directly from a criteria filter
**When:** Reading a field from a one-record fetch.

```deluge
// BAD -- crashes if no record matches
EmpID = Employees[Name == "TEST"].EmpID;

// GOOD
resp = Employees[Name == "Valan"];
if (resp.count() > 0)
{
    EmpID = resp.EmpID;
}
```

### Fetch once, reuse fields
```deluge
rec = Employees[ID == input.Emp_ID];
name = rec.Name;
email = rec.Email;
phone = rec.Phone;
```

Do not refetch per field.

### Iterate with .getAll() and count guard
```deluge
resp = Employees[Status == "Active"];
if (resp.count() > 0)
{
    NameList = resp.Name.getAll();
    for each name in NameList
    {
        info name;
    }
}
```

## 200-Record Fetch Limit

Standard collection fetches cap at 200 rows. To process more, use `range from X to Y`:

```deluge
resp = Employees[Status == "Active"];
total = resp.count();
if (total <= 200)
{
    r1 = Employees[Status == "Active"] range from 1 to 200;
}
else
{
    r1 = Employees[Status == "Active"] range from 1 to 200;
    r2 = Employees[Status == "Active"] range from 201 to 400;
    // ... define one variable per 200-row block
}
```

**Rules:**
- Filter criteria must be IDENTICAL across all range vars (otherwise records get skipped or duplicated).
- If more than 3 blocks (600+ records) are needed, switch to a Scheduled Workflow.
- Avoid `invokeurl` and `sendmail` inside long range loops -- risk of 40-second termination.

## Loop Safety

### Avoid nested loops
Nested loops compound execution time. Use maps as lookup tables instead:

```deluge
empMap = Map();
for each e in Employees[ID != 0]
{
    empMap.put(e.ID, e.Name);
}
for each o in Orders[ID != 0]
{
    info o.ID + " -> " + empMap.get(o.Emp_ID);
}
```

### Don't query inside loops
Fetch lookup data once before the loop; reference from a map.

### Break loops on match
```deluge
for each rec in list
{
    if (rec == "Match")
    {
        break;
    }
}
```

### Maximum 200 records per loop
Loops over 200+ records risk hitting the execution-statement limit. Process in batches via range fetches, or use a Scheduled Workflow.

## Division & Math

### Guard division by zero
```deluge
result = if (input.Total != 0, input.Amount / input.Total, 0);
```

## API & Map Safety

### Try-catch around invokeurl
```deluge
try
{
    response = invokeurl [ ... ];
}
catch (e)
{
    info e;
}
```

### Empty-response check
```deluge
if (response.isEmpty())
{
    // handle
}
```

### containsKey before get
```deluge
if (response.containsKey("data"))
{
    data = response.get("data");
}
```

### Extracting a list from a JSON map
```deluge
list = {"Data": [{"Name": "A"}, {"Name": "B"}]};
Datalist = list.getJSON("Data");
for each iter in Datalist
{
    info iter.get("Name");
}
```

## List Safety

### Check size before indexed access
```deluge
if (myList.size() > 0)
{
    val = myList.get(0);
}
```

### Generate a list of N iterations
```deluge
n = 10;
Array = ".".leftpad(n - 1).toList("");
for each i in Array
{
    // runs n times
}
```

## Update / Delete Safety

### Validate existence before update / delete
```deluge
rec = Orders[ID == input.ID];
if (rec.count() > 0)
{
    rec.Status = "Closed";
}
```

### Prevent deletion of locked records
```deluge
if (input.Status == "Approved")
{
    alert "Approved records cannot be deleted!";
    cancel delete;
}
```

### Use bulk update over per-record update
```deluge
// One DB call updating many rows
Orders[Status == "Pending"].Status = "Active";
```

Avoid `for each o in Orders[...] { o.Status = "Active"; }`.

## Code Hygiene

### Use maps instead of many variables
```deluge
config = Map();
config.put("limit", 100);
config.put("retry", 3);
```

### Cache repeated values
Store computed/fetched values in local variables instead of recomputing across the script.

### Pass only required parameters
Don't pass the whole record map when only 2-3 fields are used.

### Maps over long parameter lists
Pass a single Map argument instead of 8 positional parameters -- cleaner call sites, easier to evolve.

### Custom functions for reusability
Extract repeated logic into a function (`thisapp.UtilFunc.SomeFn`). See `workflows/functions.md`.

## 40-Second Wall

Long-running scripts terminate at 40 seconds. To avoid hitting it:
- No `invokeurl` or `sendmail` inside large `for each` / `range` loops.
- Break work into Scheduled Workflows that process a batch per run.
- Cache fetches outside loops.

## URL & Field Tricks

### Pass a URL inside a URL field
```deluge
input.Url = "<a href=\"" + Payment_Link.toString() + "\" target=\"_blank\">Payment Link</a>";
```

For subforms / fetch updates:

```deluge
for each x in DD_Sub_Form
{
    x.Url = "https://creatorapp.zoho.com/.../" + x.ID + "/...";
    x.Url.linkname = "View";
}
```

For API payloads:

```deluge
url_map = Map();
url_map.put("url", invoice_link);
url_map.put("Url.linkname", "Invoice Link");
```

### Subform file download URL
```
zoho.appuri + "/report/<reportname>/<recordid>/<fieldname>/download-file?filepath=" + file + "&mediaType=3"
```

### URL-encode dynamic values
Always encode user-supplied strings (names, emails, query params) before concatenating into URLs -- special characters break parsing and API calls.

## Reusable Snippets

### Time difference between two date-times
```deluge
StartTime = zoho.currenttime;
EndTime = StartTime.addMinutes(87);
DifferenceInTime = EndTime - StartTime;
TempVariable = DifferenceInTime / (1000 * 60);
DifferenceInHour = TempVariable / 60;
DifferenceInMinutes = TempVariable % 60;
info DifferenceInHour.toLong() + " hours";
info DifferenceInMinutes + " minutes";
```

### Date list from start of month to today
```deluge
startDate = zoho.currentdate.toStartOfMonth();
datelist = List();
numberOfDays = days360(startDate, zoho.currentdate);
lis = "t".leftpad(numberOfDays).replaceAll(" ", "t,").toList();
for each rec in lis
{
    datelist.add(startDate);
    startDate = startDate.addDay(1);
}
info datelist;
```

### Phone-number regex validation
```deluge
if (input.PhoneNum.matches("^(\+\d{1,3})?[- .]?\(?\d{3}\)?[- .]?\d{3}[- .]?\d{4}$"))
{
    info "valid";
}
else
{
    info "invalid";
}
```

### Email regex validation
```deluge
if (input.Email.matches("[a-z0-9!#$%&'*+/=?^_`{|}~-]+(?:\.[a-z0-9!#$%&'*+/=?^_`{|}~-]+)*@(?:[a-z0-9](?:[a-z0-9-]*[a-z0-9])?\.)+[a-z0-9](?:[a-z0-9-]*[a-z0-9])?") == false)
{
    alert "Please enter a valid email";
    cancel submit;
}
```

### Extract all emails from a string
```deluge
x = "Hello, I am test1@zylker.com. CC test2@zylker.com, client1@test.com.";
y = x.replaceAll("(([a-zA-Z0-9+._-]+@[a-zA-Z0-9._-]+\.[a-zA-Z0-9_-]+)|(.))", "$2|");
yList = y.toList("|");
yList.removeAll({""});
info yList;
```

### Number to words (multi-language)
Supported codes: `en-gb`, `en-us`, `fr`, `de`, `it`, `ja`, `ko`, `zh`.

```deluge
num = 1989;
info num.toWords("en-us");
```

### Manual CSV export
```deluge
void Generate_CSV(Form x)
{
    a = "Name,Email,Phone_Number,Age,Date_field\n";
    b = "";
    for each y in x
    {
        b = b + y.Name + "," + y.Email + "," + y.Phone_Number + "," + y.Age + "," + y.Date_field + "\n";
    }
    c = a + b;
    d = c.toFile("file.csv");
    sendmail
    [
        from : zoho.adminuserid
        to : zoho.loginuserid
        subject : "CSV Attachment"
        message : "Exported file PFA"
        Attachments : file : d
    ]
}
```
