# Update User

Updates the details of a user in a Zoho Directory organization. Applicable to all Zoho services except Zoho Creator.

**Required scope:** `ZohoDirectory.Users.UPDATE`

## Syntax

```
<variable> = zoho.directory.updateUser(<orgID>, <userID>, <userData>, <connection>);
```

All parameters are mandatory.

| Parameter | Data type | Description |
|-----------|-----------|-------------|
| `<variable>` | KEY-VALUE | Holds the response returned by Zoho Directory. |
| `<orgID>` | NUMBER | ID of the organization. |
| `<userID>` | NUMBER | ID of the user to update. |
| `<userData>` | KEY-VALUE | Updated user field values. See keys below. |
| `<connection>` | TEXT | Zoho Directory connection name. |

## userData Keys

| Key | Type | Mandatory | Description |
|-----|------|----------|-------------|
| `first_name` | TEXT | No | First name of the user. |
| `last_name` | TEXT | No | Last name of the user. |
| `employee_id` | TEXT | No | Employee ID. |
| `designation_id` | TEXT | No | Designation ID from the **get-designations** task. |
| `department_id` | TEXT | No | Department ID from the **get-departments** task. |
| `reporting_to` | TEXT | No | User ID of the manager. |
| `work_location` | TEXT | No | Work location name. |
| `language_code` | TEXT | No | Language code, e.g. `"en"`. |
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
response = zoho.directory.updateUser(720000001, 151000000001, {"gender": "M", "designation_id": "480000001", "language_code": "en"}, "zoho_directory_connection");
```

## Response

Success:
```json
{
  "status_code": 200,
  "resource_name": "users",
  "message": "Profile has been updated successfully.",
  "users": {
    "first_name": "John",
    "last_name": "Smith",
    "gender": "M",
    "designation_id": "480000001",
    "language_code": "en",
    "timezone": "Asia/Kolkata",
    "employee_id": "EMP001"
  }
}
```
