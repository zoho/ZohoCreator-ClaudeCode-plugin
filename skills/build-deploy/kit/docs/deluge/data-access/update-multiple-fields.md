# Update multiple fields

The **Update Multiple Fields** Deluge task updates multiple field values of a record (or set of records) in Zoho Creator using a single statement, reducing execution time and improving performance when modifying data.

**Unsupported fields:** Auto Number, Formula, Notes, AR, fields within Subform, Prediction, Keyword Extraction, Sentiment Analysis, OCR, and Object Detection. System fields (`Added Time`, `Modified IP Address`, `ID`, etc.) should not be specified — Zoho Creator sets them automatically. Mandatory fields cannot be updated with null values.

## Syntax

Update fields in the first record stored in a collection variable:

```
update <collection_variable> 
[ 
<field_link_name_1> = <expression1> 
<field_link_name_2> = <expression2> 
<field_link_name_3> = <expression3>; 
... 
];
```

Update fields in every record of a form or collection (use a `for each` loop after fetching the required records):

```
for each <loop_variable> in <form_link_name>[<criteria>]       //<collection_variable> can also be used   
{ 
update <loop_variable> 
[ 
<field_link_name_1> = <expression_1> 
<field_link_name_2> = <expression_2>      
... 
]; 
}
```

Update fields in the first record from a set of filtered records of a form:

```
update <form_link_name>[<criteria>] 
[ 
<field_link_name_1> = <expression1> 
<field_link_name_2> = <expression2>     
...   
];
```

| Parameter | Data type | Description |
|-----------|-----------|-------------|
| `<form_link_name>` | STRING | Link name of the form containing the data to be updated. |
| `<criteria>` | - | Condition used to fetch and update a set of records. |
| `<collection_variable>` | STRING | Collection variable holding the fetched records. |
| `<field_link_name>` | STRING | Link name of the field to update. Unsupported fields: Auto number, Formula, Notes, AR, fields within Subform, Prediction, Keyword Extraction, Sentiment Analysis, OCR, Object Detection. Mandatory fields cannot be updated with null values. System fields like Added Time, Modified IP Address, ID, etc., should not be specified as Zoho Creator sets them automatically. |
| `<expression>` | Varies | Value or expression to assign to the field. Must conform to the field's properties and data type. |
| `<loop_variable>` | STRING | Variable holding an individual record during iteration. Unique loop variables are advised and need not be declared initially. |

## Supported events

| Event | Triggers |
|-------|----------|
| Created | On Validate, On Success |
| Created or Edited | On Validate, On Success |
| Edited | On Validate, On Success |
| Deleted | On Success |

Also available in: **On a Scheduled Date**, **During Approval Process**, **During Payment Process**, **Batch workflow**, **Custom Function**, and **Action item in report**.

## Examples

### Example 1: Update multiple fields in all records of a form

```
for each rec in Employees[ID != 0] 
{ 
    update rec 
    [ 
        Manager.first_name = "Scott"   // for composite fields, update each subfield 
        Manager.last_name = "Wasowski" 
        Assistant_Manager.first_name1 = "Alicia"  // subsequent subfields get appended with numbers 
        Assistant_Manager.last_name1 = "Tamizh" 
        Manager_Signature = <img src = "https://example.com/imageSource.jpg" border = "0"></img> // image field 
    ]; 
}
```

### Example 2: Update fields in a unique record

```
update Car_Evaluation[Owner = "Ms.Portia Lance"] 
[ 
    Vehicle_Condition = "Very Good" 
    Discount = 13 
];
```

## Note

- **Drop Down, Radio, Multi Select, and Checkbox fields**: Values other than those configured in the field properties can be specified for Multi Select and Checkbox fields. This also applies to Drop Down and Radio fields regardless of the "Allow Other Choice" setting. Such values are stored in the record but not added as choices in the field properties, and cannot be retrieved if modified again.
- **File Upload, Audio, and Video fields**: To update these fields, specify a file value fetched from another identical field type or use the `invokeURL` task to fetch a file object from another Creator application or external service.
- **URL fields**: Values can be given in two formats:
  - HTML format using an anchor tag:
    ```
    <a href="<URL>" title="<TITLE>" target="_blank"><linkname></a>
    ```
  - Plain text format (URLs in double quotes) in "On success", "On create", "On edit", and "On create or edit" workflow events.
- **Image fields**: Specify the URL of a public image as the field value regardless of the upload method configured in the field properties. Example:
  ```
  <a href="https://www.example.com"> 
  <img src="example.jpg" alt="Example Image"> 
  </a>
  ```
- **Lookup and Integration fields**: When updating data using lookup or integration fields, the field value should be the target record's ID.
- **Name and Address fields**: Direct update of the entire Name or Address field is allowed only when assigning a value fetched from another field of the same type. Otherwise, update subfields individually.
