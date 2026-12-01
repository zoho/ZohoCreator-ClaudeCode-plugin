# Call function

The **call function** Deluge task invokes a custom function from within another function or workflow. It enables code reuse and modular scripting across Zoho applications.

**Return type:** Matches the return type declared in the invoked function's signature. May be `void` if the function does not return a value.

## Syntax

**Function that returns a value:**

```
<variable> = <function_name>(<parameters>);
```

**Function with no return value:**

```
<function_name>(<parameters>);
```

**In Zoho Creator — function defined in the current application:**

```
<variable> = thisapp.<function_name>(<parameters>);
```

```
thisapp.<function_name>(<parameters>);
```

**In Zoho Creator — function defined in a different application:**

```
<variable> = <application_link_name>.<function_name>(<parameters>);
```

```
<application_link_name>.<function_name>(<parameters>);
```

| Parameter | Data type | Description |
|-----------|-----------|-------------|
| `<variable>` | Same as the function's return type | Holds the value returned by the invoked function. In Creator, a field can also be targeted using `input.<field_link_name>`. |
| `<function_name>` | TEXT | Name of the function to invoke. Include namespace (Creator) or category (CRM) when applicable — e.g. `<namespace>.<function_name>`. Use `thisapp.<function_name>` for the current Creator app. |
| `<parameters>` | Any data type | Values passed to the function. Must match the function's argument count and data types. Can be literals, variables, expressions, or field references. |
| `<application_link_name>` | TEXT | (Creator) Link name of the application containing the function, when calling across apps. |

## Examples

### Example 1: Send a welcome email via a reusable function

```
// Parent function
void send_mail(string to_address, string subject, string message)
{
    sendmail
    [
        from    : zoho.adminuserid
        to      : to_address
        subject : subject
        message : message
    ];
}

// Child function
void notification()
{
    send_mail("emily.kuy@zylker.com", "Welcome Aboard", "We welcome you aboard. Here's wishing you a great career with us.");
}
```

### Example 2: Create a CRM lead via a helper function

```
// Parent function
map create_lead(string fname, string lname, string email, string source)
{
    input_map = Map();
    input_map.put("First_Name", fname);
    input_map.put("Last_Name", lname);
    input_map.put("Email", email);
    input_map.put("Lead_Source", source);
    response = zoho.crm.createRecord("Leads", input_map);
    return response;
}

// Child function
void event_signup()
{
    lead_response = create_lead("John", "Doe", "john.doe@zylker.com", "Event Registration");
    info lead_response;
}
```

### Example 3: Call a function in the current Creator application

```
Average_Sales_Salary = thisapp.getAvgSalary("Sales");
```

### Example 4: Call a function in a different Creator application

```
Average_Sales_Salary = Employee_Management.getAvgSalary("Sales");
```

### Example 5: Reusable GST calculator returning a float

```deluge
// Function definition
float thisapp.Calculate_GST(float amount, float gst_rate)
{
    gst = amount * gst_rate / 100;
    return amount + gst;
}

// Calling the function
total = thisapp.Calculate_GST(5000, 18);
info total;
```

**Returns:** 5900.0

### Example 6: Pass a Creator record as a Form Object parameter

```deluge
// Function definition
void thisapp.Process_Order(Orders rec)
{
    if(rec.Status == "Pending")
    {
        info "Processing order: " + rec.Order_ID;
    }
}

// Calling the function — passing a form record as the argument
order_rec = Orders[ID == input.ID];
thisapp.Process_Order(order_rec);
```

A form record object or a fetch result (e.g., `FormName[ID == input.ID]`) can be passed as a `Form Object` parameter.

## Notes

- Parameter count and data types must match the function definition exactly; mismatches prevent the script from saving.
- In Zoho Creator, use `thisapp.` for functions in the current application and `<application_link_name>.` for functions in other applications within the same account.
- Not supported in **Zoho Sheets**, **Zoho Connect**, or **Zoho Cliq**.
- In Zoho Creator, supported across **On Load**, **On Validate**, **On Success**, **On User input**, subform operations, scheduled workflows, approval processes, and custom functions.
