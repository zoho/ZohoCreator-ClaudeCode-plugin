# Try-Catch

The `try-catch` statement handles runtime errors. Code that may throw an error goes in the `try` block; if an error occurs, the `catch` block executes. If no error occurs, the `catch` block is skipped.

Supported in all Zoho Creator workflow events.

## Syntax

```
try
{
    <code>
}
catch(<exception_variable>)
{
    <code>
}
```

The `<exception_variable>` exposes two attributes:

| Attribute | Description |
|-----------|-------------|
| `<exception_variable>.message` | Error message. |
| `<exception_variable>.lineNo` | Line number where the error occurred. |

## Throws

The `throws` statement can be used inside a `catch` block to fail execution and return a custom error message. It accepts either a hardcoded message or an exception attribute.

```
throws <message>;
```

```
catch(e)
{
    throws "Something went wrong: " + e.message;
}
```

## Examples

### Example 1: Catch an out-of-bounds error

```
try
{
    products = {"Creator", "CRM", "Cliq"};
    products = products.get(10);
}
catch(e)
{
    info e.lineNo;
    info e.message;
}
```

**Returns:** `Error at line : 4, Given index 10 is greater than the list size`

### Example 2: Send error details to support on failure

```
try
{
    order = {"item": "Candy", "quantity": ""};
    for each product in products
    {
        if(product.get("item") == order.get("item"))
        {
            total_price = product.get("price") * order.get("quantity").toLong();
        }
    }
}
catch(e)
{
    sendmail
    [
        from: zoho.loginuserid
        to: "support@zylker.com"
        subject: "Order processing error"
        message: "Error: " + e.message + " at line " + e.lineNo
    ]
}
```
