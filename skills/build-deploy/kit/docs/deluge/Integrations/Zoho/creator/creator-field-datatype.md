# Data types of Zoho Creator fields

This document provides a comprehensive table listing the data types associated with each Zoho Creator field. Understanding these data types is essential for effective form design and scripting within Zoho Creator.

| Field Type                      | Data Type                                  |
|--------------------------------|--------------------------------------------|
| Name                           | TEXT                                       |
| Email                          | TEXT                                       |
| Address                        | TEXT                                       |
| Phone                          | TEXT                                       |
| Single Line                    | TEXT                                       |
| Multi Line                     | TEXT                                       |
| Number                         | NUMBER                                     |
| Date                           | DATE-TIME                                  |
| Time                           | TIME                                       |
| Drop Down                     | TEXT                                       |
| Radio                          | TEXT                                       |
| Multi Select                   | LIST (containing only text elements)       |
| Checkbox                       | LIST (containing only text elements)       |
| Decision box                   | BOOLEAN                                    |
| Rich Text                     | TEXT                                       |
| URL                            | TEXT (containing HTML)                      |
| Image                          | LIST (containing HTML)                      |
| Percent                        | DECIMAL                                    |
| Currency                       | DECIMAL                                    |
| Decimal                        | DECIMAL                                    |
| Date-Time                      | DATE-TIME                                  |
| Lookup - Dropdown/Radio        | NUMBER                                     |
| Lookup - Multiselect/Checkbox  | LIST (containing only number elements)     |
| Signature                     | TEXT                                       |
| File upload                   | TEXT                                       |
| Audio                          | AUDIO                                      |
| Video                          | VIDEO                                      |
| Auto Number                   | NUMBER                                     |
| Formula                       | TEXT/DECIMAL/NUMBER/BOOLEAN/DATE-TIME      |
| Add Notes                     | TEXT                                       |
| Users                         | TEXT                                       |
| Integration                   | TEXT                                       |
| Prediction                   | NUMBER/DECIMAL/LIST/TEXT/DATE-TIME          |
| Keyword Extraction            | TEXT                                       |
| Sentiment Analysis           | TEXT                                       |
| Text Analysis (OCR)          | TEXT                                       |
| Object Detection             | TEXT                                       |

**Note**:

- The **Subform** field is an advanced field type containing fields of varied data types. Therefore, a subform field itself does not have a single data type. Fields within a Subform can be referenced as **<SubForm_Name>.<SubForm_Field>**.
- The **Section** field is not intended to collect data and thus does not have a data type.
- The **Formula** field can contain expressions that resolve to decimal, number, text, boolean, date-time, or time values. The data type of the formula field corresponds to the resultant expression's data type.

## Related Links

- [Data Types](/deluge/help/datatypes.html)
- [Operators](/deluge/help/operators.html)
- [Creator fields and their applicable operators](/deluge/help/operators/creator-fields-and-their-applicable-operators.html)