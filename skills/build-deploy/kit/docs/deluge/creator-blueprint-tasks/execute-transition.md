# Execute Transition

The **thisapp.blueprint.executeTransition** task in Zoho Creator programmatically performs any succeeding transition in a blueprint stage. Performing this task changes the stage to the succeeding stage of the executed transition. This task cannot be executed if the transition has already been executed manually from the report, and if the transition has condition criteria, those must be fulfilled. A maximum of 50 blueprint statements can be executed in one function.

## Syntax

```
thisapp.blueprint.executeTransition(<form_link_name>, <blueprint_link_name>, <transition_link_name>, <recordID>);
```

| Parameter                | Data Type | Description                                                                       |
|--------------------------|-----------|-----------------------------------------------------------------------------------|
| `<form_link_name>`       | TEXT      | The link name of the form associated with the blueprint.                          |
| `<blueprint_link_name>`  | TEXT      | The link name of the blueprint where this task will be performed.                 |
| `<transition_link_name>` | TEXT      | The link name of the transition to be executed. This can be passed as a variable. |
| `<recordID>`             | NUMBER    | The ID of the record on which this task will be performed.                        |

## Supported Events

| Event | Supported Triggers |
|-------|--------------------|
| Created | On Success |
| Created or Edited | On Success |
| Edited | On Success |
| Deleted | On Success |
| Scheduled date, Approval process, Payment process, Custom Function, Report action item | On Load |

## Examples

### Execute a transition

```
thisapp.blueprint.executeTransition("orderManagement", "orderFlow", "delivered", input.ID);
```

### Execute a transition using a variable

```
Target_Transition = input.Transition_To_Execute;
Subtasks = Tasks[Parent_taskID == input.ID];

for each task in Subtasks
{
    thisapp.blueprint.executeTransition("Tasks", "Tasks_Lifecycle", Target_Transition, task.ID);
}
```

## Error Cases

- Errors may occur if a record is inserted manually or imported and a workflow tied to that form includes an *Execute Transition* task for the same record.
- Errors may also occur if a workflow contains both an *Insert Record* task and an *Execute Transition* task for the newly inserted record.

These errors happen because the record is used before it is associated with the blueprint event. To avoid this, use scheduled workflows to run the *Execute Transition* task after the blueprint association is complete.
