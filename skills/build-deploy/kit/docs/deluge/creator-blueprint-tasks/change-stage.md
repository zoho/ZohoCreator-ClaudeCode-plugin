# Change Stage

The **thisapp.blueprint.changeStage** task in Zoho Creator changes the blueprint stage of a record directly to a specified stage, bypassing any intermediate transitions. This task can only be performed if the blueprint is active for the specified record. A maximum of 50 blueprint statements can be executed within a single function.

## Syntax

```
thisapp.blueprint.changeStage(<form_link_name>, <blueprint_link_name>, <stage_link_name>, <recordID>);
```

| Parameter               | Data Type | Description                                                                                       |
|-------------------------|-----------|---------------------------------------------------------------------------------------------------|
| `<form_link_name>`      | TEXT      | The link name of the form associated with the blueprint.                                          |
| `<blueprint_link_name>` | TEXT      | The link name of the blueprint where this task will be performed.                                 |
| `<stage_link_name>`     | TEXT      | The link name of the stage to which the record should be moved. This can be passed as a variable. |
| `<recordID>`            | NUMBER    | The ID of the record on which this task will be executed.                                         |

## Supported Events

| Event | Supported Triggers |
|-------|--------------------|
| Created | On Success |
| Created or Edited | On Success |
| Edited | On Success |
| Deleted | On Success |
| Scheduled date, Approval process, Payment process, Custom Function, Report action item | On Load |

## Examples

### Change the stage

```deluge
thisapp.blueprint.changeStage("orderManagement", "orders", "cancelled", input.ID);
```

### Change the stage using a variable

```deluge
targetStage = input.Override_Stage;
thisapp.blueprint.changeStage("Purchase_Orders", "PO_Lifecycle", targetStage, input.ID);
```

## Error Cases

- Errors may occur if a record is inserted manually or imported while a workflow with a *Change Stage* task runs on the same record.
- Errors can also occur if a workflow contains both an *Insert Record* task and a *Change Stage* task for the newly inserted record.

To avoid these errors, schedule workflows to run the *Change Stage* task after the blueprint is properly associated with the record.
