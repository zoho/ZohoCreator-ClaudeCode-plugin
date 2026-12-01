# Convert Lead

Converts a lead into a contact, deal, and account in Zoho CRM. Allows creating new records or associating the lead with existing records during conversion.

**Required scope:** `ZohoCRM.modules.ALL` or `ZohoCRM.modules.leads.CREATE`

## Syntax

```
<variable> = zoho.crm.convertLead(<lead_id>, <values>, <connection>);
```

All parameters are mandatory.

| Parameter | Data Type | Description |
|-----------|-----------|-------------|
| `<variable>` | KEY-VALUE | Response returned by Zoho CRM, containing the IDs of the created or associated records. |
| `<lead_id>` | NUMBER | ID of the lead record to convert. |
| `<values>` | KEY-VALUE | Conversion options and module data. See keys below. |
| `<connection>` | TEXT | Name of the Zoho CRM connection. Not applicable in Zoho Creator. |

### values keys

| Key | Data Type | Required | Description |
|-----|-----------|----------|-------------|
| `overwrite` | BOOLEAN | No | Whether to overwrite existing account/contact data with lead data. Default: `false`. |
| `notify_lead_owner` | BOOLEAN | No | Send email notification to the lead owner on conversion. Default: `false`. |
| `notify_new_entity_owner` | BOOLEAN | No | Send email notification to the owner of the newly created contact/account. Default: `false`. |
| `Accounts` | KEY-VALUE | No | ID of an existing account to associate. If omitted, a new account is created. |
| `Contacts` | KEY-VALUE | No | ID of an existing contact to associate. If omitted, a new contact is created. |
| `Deals` | KEY-VALUE | No | Deal data for the new deal record. Required nested keys: `Deal_Name`, `Closing_Date`, `Stage`. |
| `assign_to` | KEY-VALUE | No | User ID to assign the new contact and account records to. |
| `carry_over_tags` | KEY-VALUE | No | Transfers lead tags to contact, account, and/or deal on conversion. |
| `move_attachments_to` | KEY-VALUE | No | Destination module for lead attachments: `Contacts`, `Deals`, or `Accounts`. |

## Example 1: Create New Records

```
response = zoho.crm.convertLead(4477000000056789, {"Deals": {"Deal_Name": "Zylker Enterprise Deal", "Closing_Date": '2024-12-31', "Stage": "Qualification"}}, "crm_connection");
```

## Example 2: Associate with Existing Records

```
response = zoho.crm.convertLead(4477000000056789, {"overwrite": true, "Accounts": {"id": "4477000000012300"}, "Contacts": {"id": "4477000000012400"}}, "crm_connection");
```

## Response

Success:
```json
{
  "Contacts": "4477000000056790",
  "Deals": "4477000000056791",
  "Accounts": "4477000000056792"
}
```
Failure:
| Cause | Response |
|-------|----------|
| Invalid or non-existent lead ID | `{"code": "INVALID_DATA", "details": {}, "message": "the related id given seems to be invalid", "status": "error"}` |
| Lead already converted | `{"code": "ID_ALREADY_CONVERTED", "details": {}, "message": "id already converted", "status": "error"}` |
