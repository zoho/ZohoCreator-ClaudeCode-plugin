# Add User

Adds a user to a Zoho Directory organization. Applicable to all Zoho services except Zoho Creator.

**Required scope:** `ZohoDirectory.Users.CREATE`

## Syntax

```
<variable> = zoho.directory.addUser(<orgID>, <userData>, <connection>);
```

All parameters are mandatory.

| Parameter | Data type | Description |
|-----------|-----------|-------------|
| `<variable>` | KEY-VALUE | Holds the response returned by Zoho Directory. |
| `<orgID>` | NUMBER | ID of the organization. |
| `<userData>` | KEY-VALUE | User field values. See keys below. |
| `<connection>` | TEXT | Zoho Directory connection name. |

## userData Keys

| Key | Type | Mandatory | Description |
|-----|------|----------|-------------|
| `first_name` | TEXT | Yes | First name of the user. |
| `email_id` | TEXT | Yes | Email address of the user. |
| `last_name` | TEXT | No | Last name of the user. |
| `employee_id` | TEXT | No | Employee ID. |
| `designation_id` | TEXT | No | Designation ID from the **get-designations** task. |
| `department_id` | TEXT | No | Department ID from the **get-departments** task. |
| `reporting_to` | TEXT | No | User ID of the manager. |
| `work_location` | TEXT | No | Work location name. |
| `language_code` | TEXT | No | Language code, e.g. `"en-us"`. |
| `country` | TEXT | No | Country code, e.g. `"in"`. |
| `timezone` | TEXT | No | Timezone, e.g. `"Asia/Kolkata"`. |
| `date_of_birth` | TEXT | No | Date of birth. |
| `gender` | TEXT | No | Allowed values: `"M"`, `"F"`. |
| `date_of_joining` | TEXT | No | Date of joining. |
| `seating_location` | TEXT | No | Seating location. |
| `street_address` | TEXT | No | Street address. |
| `city` | TEXT | No | City. |
| `state` | TEXT | No | State. |
| `postal_code` | TEXT | No | Postal code. |
| `extension` | TEXT | No | Phone extension. |
| `mobile` | TEXT | No | Mobile number. |
| `phone` | TEXT | No | Phone number. |

## Example

```deluge
response = zoho.directory.addUser(720000001, {"first_name": "John", "email_id": "john@zylker.com", "designation_id": "480000001"}, "zoho_directory_connection");
```

## Response

Success:
```json
{
  "status_code": 201,
  "resource_name": "users",
  "message": "Success",
  "users": {
    "is_active": true,
    "user_id": "151000000001",
    "href": "https://directory.zoho.com/api/v1/orgs/720000001/users/151000000001"
  }
}
```
