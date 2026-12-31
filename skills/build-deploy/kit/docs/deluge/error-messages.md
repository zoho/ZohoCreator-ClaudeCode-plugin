# Deluge Error Messages

Common error messages encountered while working with Deluge scripts, grouped by save errors, runtime errors, and built-in function errors.

## Save Errors

Save errors prevent the user from saving their script, usually due to syntax issues or incorrect variable declarations.

| Error Message | Description |
| --- | --- |
| (Line no: 3) In Criteria left expression is of type <Data type 1> and right expression is of type <data type 2> and the operator <Operator> is not valid | **Type mismatch:** An operation involves operands of incompatible data types. **Solution:** Ensure both operands are of compatible types (e.g., both numbers for multiplication). |
| (Line no: 2) Variable '<variable>' is not defined | A variable is used before it is defined. **Solution:** Define the variable using a set variable task before use. |
| (Line no: 5) Expecting '}' but found '<EOF>' | An unmatched opening parenthesis or brace. **Solution:** Ensure all opening braces `{` have corresponding closing braces `}`. |
| (Line no: 5) Comment Task is not closed properly | A comment block starting with `/*` is not properly closed with `*/`. **Solution:** Close all comment blocks correctly. |
| (Line no: 1) Improper Statement Error might be due to missing ';' at end of the line or incomplete expression | Every statement must end with a semicolon `;`. Text values must be enclosed in double quotes. Text ending with a backslash `\` must be properly escaped or closed. **Solution:** Add missing semicolons, enclose text in double quotes, and properly escape backslashes. |
| (Line no: 2) Number of Arguments mismatches | Number of arguments provided to a task does not match the expected count. **Solution:** Provide the correct number of arguments. |
| (Line no: 4) In cases where From: address is not a zoho.adminuserid or zoho.loginuserid, the To: address can only be zoho.adminuserid and the sendmail task cannot have any CC: or BCC: address. | For security, either the **From** or **To** address must be `zoho.adminuserid` or `zoho.loginuserid`. No CC or BCC allowed if **From** is not one of these. **Solution:** Use valid Zoho user IDs for **From** or **To** and avoid CC/BCC if restricted. |
| (Line no: 7) Invalid BCC: From address is not zoho.adminuserid or zoho.loginuserid so BCC address is not allowed | BCC is not allowed unless **From** is `zoho.adminuserid` or `zoho.loginuserid`. **Solution:** Change **From** address to a valid Zoho user ID or remove BCC. |
| (Line no: 7) Invalid CC: From address is not zoho.adminuserid or zoho.loginuserid so CC address is not allowed | CC is not allowed unless **From** is `zoho.adminuserid` or `zoho.loginuserid`. **Solution:** Change **From** address to a valid Zoho user ID or remove CC. |
| (Line no: 3) Invalid email address found | The **From** or **To** field in sendmail task is not a valid text (email) value. **Solution:** Provide valid email addresses. |
| (Line no: 3) 'FROM' message is missing for sendmail task | The **from** field is mandatory in sendmail tasks. **Solution:** Include the **from** field. |
| (Line no: 4) 'TO' message is missing for sendmail task | The **to** field is mandatory in sendmail tasks. **Solution:** Include the **to** field. |
| (Line no: 6) 'SUBJECT' message is missing for sendmail task | The **subject** field is mandatory in sendmail tasks. **Solution:** Include the **subject** field. |
| (Line no: 7) Error at 'SUBJECT' or 'MESSAGE' field | The **message** field is mandatory in sendmail tasks. **Solution:** Include the **message** field. |
| (Line no: 4) 'MESSAGE' is missing for sendsms task | The **Message** and **To** fields are mandatory in sendsms tasks. **Solution:** Include the **Message** field. |
| (Line no: 3) 'TO' message is missing for sendsms task | The **To** field is mandatory in sendsms tasks. **Solution:** Include the **To** field. |
| (Line no: 1) Missing return statement: Provide MAP expression to return | A return statement is defined but no value is returned. **Solution:** Return a valid MAP expression. |
| (Line no: 1) Not able to find '<Function name>' function | A called function is not defined or its return value is not assigned to a variable. **Solution:** Define the function or assign its return value to a variable. |

### Save Errors for Functions

| Error Message | Description |
| --- | --- |
| (Line no: 2) <function_name> function needs to be assigned to a variable | The return value of a function must be assigned to a variable or used in an expression. **Solution:** Assign the function's return value to a variable. |
| (Line no: 2) <function_name> function can't be assigned to variable or used in expression | Functions that do not return a value cannot be assigned or used in expressions. **Solution:** Do not assign such functions to variables. |
| (Line no: 2) No. of arguments mismatches for the function <function_name> | The number of arguments supplied does not match the function's expected count. **Solution:** Provide the correct number of arguments. |
| (Line no: 2) Argument type mismatches for the function <function_name> at index <index_number> | The data type of an argument does not match the expected type. **Solution:** Provide arguments with correct data types. |

### Save Errors for Integration Tasks

| Error Message | Description |
| --- | --- |
| (Line no: 1) Invalid module name for the function <integration_task_name> at index <index_number> | An unsupported or incorrect module name is supplied to a Zoho integration task. **Solution:** Use a valid module name (e.g., "Contacts"). |
| (Line no: 1) <integration_task_name> is not supported for this function | Integration tasks meant for specific Zoho services are used elsewhere, or the **connections** parameter is missing when required (e.g., in Zoho Cliq). **Solution:** Use integration tasks in the correct service context and include mandatory parameters like **connections**. |

## Runtime Errors

Runtime errors occur during script execution, often due to invalid operations or inappropriate user actions.

| Error Message | Description |
| --- | --- |
| (Line no: 2) Invalid JSON Format String | Occurs when converting a text value that is not valid JSON to a key-value collection. **Solution:** Provide properly formatted JSON text. |
| (Line no: 3) Error in performing the Operation / : Divide by zero error | Dividing a number by zero, which is mathematically invalid. **Solution:** Ensure the divisor is not zero. |
| (Line no: 2) Given string is lesser than the applied boundary, so index out of bounds exception arisen. | Text manipulation uses an index beyond the string length. **Solution:** Use index values within the string length. |
| (Line no: 2) Given index <Index value> is greater than the list size | Accessing a collection with an index larger than its size. **Solution:** Use valid index values within the collection size. |
| (Line no: 3) Null value occurred while performing <Operation> operation | Performing operations on null values. **Solution:** Ensure variables have valid non-null values. |
| (Line no: 3) On performing mod operation mismatch of data type expressions found | Modulo operation involves null or incompatible data types. **Solution:** Use valid number values for modulo operations. |
| (Line no: 1) An error occurred while performing this action | Comparing two non-numeric operands using relational operators. **Solution:** Use compatible data types for comparison. |
| (Line no: 1) '<Number value>' can not be cast to 'MAP'. | A number is used where a key-value collection (MAP) is expected. **Solution:** Provide a valid MAP where required. |

## Runtime Errors: Built-In Functions

### TEXT Functions

| Error Message | Description |
| --- | --- |
| (Line no: 2) Given string is lesser than the applied boundary, so index out of bounds exception arisen | The **index** parameter is outside the allowed range. **Solution:** Use index values within the string length. |
| (Line no: 2) 'TEXT' can not be cast to '[BIGINT]' for the function <Function name> | A parameter expected to be a number is provided as text. **Solution:** Provide number values for numeric parameters. |

### NUMBER Functions

| Error Message | Description |
| --- | --- |
| Parameter expected to be a number is provided as text | A text value is supplied where a number is required. **Solution:** Provide valid number values. |

### XML Functions

| Error Message | Description |
| --- | --- |
| (Line no: 2) Invalid XML or Invalid XPath | The provided XML or XPath is incorrect. **Solution:** Provide valid XML and XPath expressions. |

### Common Functions

| Error Message | Description |
| --- | --- |
| (Line no: 2) 'TEXT' can not be cast to '[DECIMAL, NUMBER, DATE, DATE-TIME]' for the function 'text' | A parameter expected to be numeric or date is provided as text. **Solution:** Provide values of the correct data type. |
| (Line no: 2) UnParsable date | The provided date value is not in a valid format. **Solution:** Provide a valid date format. |

### COLLECTION Functions

| Error Message | Description |
| --- | --- |
| (Line no: 2) 'TEXT' can not be cast to '[BOOLEAN]' for the function 'sort' | A parameter expected to be boolean is provided as text. **Solution:** Provide boolean values. |
| (Line no: 2) Given string is lesser than the applied boundary, so index out of bounds exception arisen | The **index** parameter is outside the allowed range. **Solution:** Use valid index values. |

### DATE-TIME Functions

| Error Message | Description |
| --- | --- |
| (Line no: 2) 'TEXT' can not be cast to '[DATE-TIME, DATE]' for the function '' | The provided value is not a valid date or datetime. **Solution:** Provide a valid date or datetime value. |
| (Line no: 2) 'TEXT' can not be cast to '[BIGINT]' for the function '' | A parameter expected to be a number is provided as text. **Solution:** Provide a number value. |
| (Line no: 2) Incompatible types for function at argument index 1 Required : [DATE-TIME, DATE] Found : NUMBER | A date parameter is provided as a number. **Solution:** Provide a valid date value. |
