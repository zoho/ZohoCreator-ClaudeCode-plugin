# For each element

The **for each element** task in Deluge allows you to iterate through all elements in a list or a CSV file. After the iteration, the element variable holds the last element in the list.

## Syntax

```
for each <elementVariable> in <variable>
{
}
```

| Parameter | Data type | Description |
|-----------|-----------|-------------|
| `<elementVariable>` | Any datatype | Variable to hold an element for each iteration. No prior declaration needed. Note: If declared, ensure the value's data type matches the declared type of the list |
| `<variable>` | LIST/ CSV file | The variable containing the elements to be iterated. The size of the input CSV file cannot exceed 2MB. |

## Example 1: Iterate through a list

```deluge
numbers = {"One", "Two", "Three"};

for each item in numbers
{
    info item;
}
```

## Example 2: Send mail for every iteration

```deluge
teamList = {"Zoho Creator", "Zoho CRM"};

for each temp in teamList
{
    sendMail
    [
        from: zoho.adminuserid
        to: Employees[Team == temp].EmailID.getAll();
        Subject: "Working day for " + temp
        Message: "Coming Saturday will be a working day"
    ];
}
```

## Example 3: Iterate values of a CSV file

```deluge
csv_file_zip = invokeurl
[
    url: "https://www.stats.govt.nz/assets/Uploads/Business-financial-data/Business-financial-data-June-2021-quarter/Download-data/wholesale-trade-survey-june-2021-quarter-csv.zip"
    type: GET
];

csv_file = csv_file_zip.extract().get("wholesale-trade-survey-jun-2021-quarter-csv.csv");

for each val in csv_file
{
    info val;
}
```
