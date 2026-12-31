# Page Onload Scripts

## Overview

New-style pages can include a **server-side Deluge script** that executes before the page is rendered. This "onload script" enables data pre-fetching, permission checks, variable initialization, and conditional logic that runs on every page load.

The onload script is stored as a separate script entity and is appended as a `script { ... }` block in the DS output.

---

## Using Page Variables

The onload script is the primary way to populate page variables. Values assigned in the script are available to all ZML elements on the page after execution.

```deluge
// Assign a simple variable
totalSales = Sales.sum(Amount);

// Assign a collection variable
topDeals = Deals[Stage == "Negotiation"].getJSON();
```

For variable data types, naming rules, and reference syntax, see [Page Variables](./pageVariables.md).

---

## Script Limitations

- Only **one script** per page is allowed
- Scripts **cannot be called across pages**
- Scripts **cannot perform write operations** — no adding, updating, or deleting records
- The following Deluge tasks are **not supported** in page scripts:
  - `postUrl` / `openUrl`
  - Send mail
  - Add / Update / Delete records
  - Assign profile
  - Call custom functions

---

## Authoring (Split Format)

Pages are authored in **split format**. The parent page file is `pages/<PageName>/<PageName>.zml`; the onload script is a separate `<PageLinkName>_onLoad.ds` file in `pages/<PageName>/scripts/` holding the raw Deluge body (no `<script>` tag, no `script { }` wrapper). The parent page references it with `<script><file name:<PageLinkName>_onLoad.ds/></script>` after `</content>`.

```xml
<!-- pages/Sales_Dashboard/Sales_Dashboard.zml -->
<page linkname = "Sales_Dashboard" displayname = "Sales Dashboard"/>
<content>
...
</content>
<script>
<file name:Sales_Dashboard_onLoad.ds/>
</script>
```
```
pages/Sales_Dashboard/scripts/Sales_Dashboard_onLoad.ds
records = Sales[Status == "Active"];
count = records.count();
total = Sales[Status == "Active"].sum(Amount);
```

If the page has page variables, declare them in the `parameters` attribute of the `<page>` tag in the parent `.zml` file and assign them in the script file:

```xml
<!-- pages/Revenue_Dashboard/Revenue_Dashboard.zml -->
<page linkname = "Revenue_Dashboard" parameters = "int totalSales, float threshold" displayname = "Revenue Dashboard"/>
<content>
...
</content>
<script>
<file name:Revenue_Dashboard_onLoad.ds/>
</script>
```
```
pages/Revenue_Dashboard/scripts/Revenue_Dashboard_onLoad.ds
totalSales = Sales.sum(Amount);
threshold = 50000;
```

Omit the `scripts/` file and the `<script>` block entirely when the page has no onload script.

---

## DS Syntax (Assembled Output)

The assembled DS output (after commit) places the script as a `script { ... }` block (`Content` is only present in the assembled form used for validation; App.ds itself carries no page `Content`):

```
page <PageLinkName>
{
    displayname = "..."
    Content="..."
    script
    {
        // Deluge script executed on page load
        <deluge_statements>
    }
}
```

See the worked examples below for how this looks with real ZML content and script statements.

---

## Examples

### Data Pre-fetching

```
page Sales_Dashboard
{
    displayname = "Sales Dashboard"
    Content="<zml><panel id=\"p1\" type=\"default\"><row><column width=\"100%\"><chart linkname=\"Sales_Chart\" /><\/column><\/row><\/panel><\/zml>"
    script
    {
        activeDeals = Deals[Stage != "Closed"];
        totalRevenue = Deals[Stage == "Won"].sum(Amount);
        avgDealSize = Deals[Stage == "Won"].avg(Amount);
        recentDeals = Deals[Created_Time > zoho.currentdate.subDay(30)];
    }
}
```

### Permission Flag

`openUrl`/`postUrl` redirects are **not supported** in page scripts (see Script Limitations above). Set a variable instead and let the ZML conditionally show/hide restricted elements:

```
page Admin_Panel
{
    displayname = "Admin Panel"
    Content="<zml><panel id=\"p1\" type=\"default\"><row><column width=\"100%\"><widget linkname=\"Admin_Widget\" /><\/column><\/row><\/panel><\/zml>"
    script
    {
        isAdmin = zoho.loginuserrole == "Admin";
        adminData = System_Config[Active == true];
    }
}
```

### Dynamic Filtering with Page Parameters

```
page Team_Dashboard(string Department, int Year)
{
    displayname = "Team Dashboard"
    Content="<zml><panel id=\"p1\" type=\"default\"><row><column width=\"50%\"><widget linkname=\"Team_Summary_Widget\" /><\/column><column width=\"50%\"><chart linkname=\"Budget_Chart\" /><\/column><\/row><\/panel><\/zml>"
    script
    {
        teamMembers = Employees[Department == input.Department];
        headcount = teamMembers.count();
        budgetData = Budget[Department == input.Department && Year == input.Year];
        totalSpent = budgetData.sum(Amount);
        remaining = budgetData.sum(Allocated) - totalSpent;
    }
}
```

### Variable Initialization with Conditional Logic

```
page Quarterly_Review
{
    displayname = "Quarterly Review"
    Content="<zml><panel id=\"p1\" type=\"default\"><row><column width=\"100%\"><chart linkname=\"Quarterly_Chart\" /><\/column><\/row><\/panel><\/zml>"
    script
    {
        currentMonth = zoho.currentdate.getMonth();
        currentQuarter = if(currentMonth <= 3, "Q1",
                         if(currentMonth <= 6, "Q2",
                         if(currentMonth <= 9, "Q3", "Q4")));
        quarterStart = if(currentQuarter == "Q1", "01-Jan",
                       if(currentQuarter == "Q2", "01-Apr",
                       if(currentQuarter == "Q3", "01-Jul", "01-Oct")));
        quarterData = Revenue[Quarter == currentQuarter];
    }
}
```

### Page Without Onload Script

When the page has no onload script, the `script` block is entirely omitted:

```
page Static_Info
{
    displayname = "Static Info"
    Content="<zml><panel id=\"p1\" type=\"default\"><row><column width=\"100%\">Welcome to the information portal.<\/column><\/row><\/panel><\/zml>"
}
```

### Empty Script Block

When the script exists but has no statements:

```
page Placeholder_Page
{
    displayname = "Placeholder Page"
    Content="<zml><panel id=\"p1\" type=\"default\"><row><column width=\"100%\">Coming soon.<\/column><\/row><\/panel><\/zml>"
    script
    {
    }
}
```

