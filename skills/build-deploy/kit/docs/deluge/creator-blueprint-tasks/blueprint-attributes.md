# Blueprint Attributes

Blueprint attributes provide details about the blueprint associated with a specific record in a report, such as the blueprint's name, current stage, and status. These attributes help manage and automate workflows by allowing you to fetch and manipulate blueprint-related information programmatically. They are applicable for all workflow events.

## Available Attributes

| Attribute                       | Return Type | Description                                                             |
|---------------------------------|-------------|-------------------------------------------------------------------------|
| `input.Blueprint.Name`          | TEXT        | Display name of the blueprint associated with the record.               |
| `input.Blueprint.Current_Stage` | TEXT        | Current stage of the blueprint in the specified record.                 |
| `input.Blueprint.Status`        | TEXT        | Status of the blueprint (Active / Completed / Suspended) in the record. |

## Syntax

### In fetched collection variables with the fetch records task

```
<collection_variable> = <form_link_name>[<criteria>].Blueprint.<attribute>;
```

### As criteria in conditional statements and when fetching records

```
<collection_variable> = <form_link_name>[Blueprint.Current_Stage <operator> <expression>];
```

## Examples

### Read an attribute value in a conditional

```
variable = task[ID != 0];
for each record in variable
{
    if (record.Blueprint.Status == "Active")
    {
        dueDate = '10-Mar-2023';
    }
}
```

### Use an attribute as fetch criteria

```
variable = orders[Blueprint.Current_Stage == "Out for delivery"];
for each order in variable
{
    performTransition = thisapp.blueprint.executeTransition("orders", "delivery process", "update delivery date", order.ID);
}
```
