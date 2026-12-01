# Custom Functions

Custom functions (also called *standalone functions*) are named, reusable
Deluge routines that can be called from any workflow, report action, or external API.

> **Only Deluge functions are supported.** Creator also allows functions in Java and Node.js,
> but they are not supported yet: write every function in Deluge.

## 1  Function File Skeleton

Contains just the bare function definition — one function per file.

```
<returnType> <functionLinkName>(<paramType> <paramName>, ...)
{
    ...Deluge script...
    return <expression>;
}
```

### File Path & Namespacing

- Plain: `library/functions/deluge/default/<functionLinkName>.ds`
- Namespaced: `library/functions/deluge/<nameSpace>/<functionLinkName>.ds`, signature `<returnType> <nameSpace>.<functionLinkName>(...)`

```
void Waitlist.Waitlist_Import()
{
    ...Deluge script...
}
```
(`library/functions/deluge/Waitlist/Waitlist_Import.ds`)

### Return Types

The `<returnType>` specifies the data type of the value returned by the function.

| Return Type    | Description                                      |
|----------------|--------------------------------------------------|
| `void`         | Function does not return a value                 |
| `string`       | Returns a text / string value                    |
| `int`          | Returns an integer number                        |
| `float`        | Returns a decimal / floating-point number        |
| `bool`         | Returns a boolean (`true` / `false`)             |
| `date`         | Returns a date value                             |
| `list`         | Returns a list of values                         |
| `map`          | Returns a key-value map                          |
| `collection`   | Returns a collection — an ordered index-value or keyed key-value group holding values of any data type |

### Parameter Types

Each parameter is declared as `<paramType> <paramName>`.

| Param Type     | Description                                                                                             |
|----------------|---------------------------------------------------------------------------------------------------------|
| `string`       | Text / string argument                                                                                  |
| `int`          | Integer number argument                                                                                 |
| `float`        | Decimal / floating-point number argument                                                                |
| `bool`         | Boolean argument (`true` / `false`)                                                                     |
| `date`         | Date value argument                                                                                     |
| `list`         | List of values argument                                                                                 |
| `map`          | Key-value map argument                                                                                  |
| `collection`   | A collection argument — an index-value or key-value group of values of any data type                    |

## 2  Calling a Custom Function from a Workflow

Inside any workflow `actions` block, custom functions are called.

```
    thisapp.My_Function(arg1, arg2)
```

For cross-application calls:

```
    OtherApp.My_Function(arg1)
```

| Condition | Output Prefix |
|-----------|---------------|
| Function belongs to the current application | `thisapp.` |
| Function belongs to another application | `<OtherApp_Link>.` |
| Function has a namespace | `thisapp.<nameSpace>.` |

See [`formWorkflows.md`](formWorkflows.md) §4 for the full `customProcess` task reference.

## 3  Sample — Deluge Functions

```
float Calculate_GST(float amount, float gst_rate)
{
    gst = amount * gst_rate / 100;
    return amount + gst;
}
```

```
void Send_Notification(int userId, string message)
{
    sendmail
    (
        from : noreply@example.com
        to   : zoho.loginuserid
        subject : "Notification"
        message : message
    );
}
```

## 4  Sample — Function Called from Workflow

The functions from §3 can then be invoked inside a workflow:

```
workflow
{
    form
    {
        Order_Post_Submit as "Order Post Submit"
        {
            type = form
            form = Orders

            on success
            {
                actions
                {
                    custom deluge script
                    (
                        thisapp.Calculate_GST(input.Amount, 18);
                        thisapp.Send_Notification(input.Owner_ID, "New order placed");
                    )
                }
            }
        }
    }
}
```

---

## 5  Related Documents

| Document | Description |
|----------|-------------|
| [`overview.md`](overview.md) | Top-level container structure |
| [`formWorkflows.md`](formWorkflows.md) | Form workflow — where functions are most commonly called |
