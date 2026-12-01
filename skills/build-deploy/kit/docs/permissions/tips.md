# Permissions & Security -- Tips & Tricks

Curated platform pitfalls. Read with `permissions/index.md`.

### Login-user validation on submit
**When:** A form is filled in by a specific user and only they should be able to add/edit.
**Do:** In `on add` / `on edit` `on validate`, compare `zoho.loginuser` to the record's owner field. Reject mismatches:

```deluge
if (input.Owner_Email != zoho.loginuser)
{
    alert "You are not authorized to submit this record.";
    cancel submit;
}
```

### Restrict PDF / template URLs by role
**When:** Sensitive record templates / PDFs accessible by direct URL.
**Do:** Validate the calling user's role inside the template's onload Deluge before rendering. URL-based access bypasses report-level permissions otherwise.

### Hide unauthorized buttons via profile permissions
**When:** Action buttons should not appear for certain profiles.
**Do:** Hide via the profile's button permission, not via Deluge `hide`. Deluge-hidden buttons can still be invoked programmatically or via keyboard.

### Audit logs for critical actions
**When:** Approvals, role changes, financial transactions, deletions.
**Do:** Write to an Audit form in every critical workflow: user, timestamp, action, before/after values. Required for security monitoring and after-the-fact investigation.

### Form button access via direct record URL
**When:** A form is opened via its URL even by users who don't have menu access.
**Do:** Ensure form buttons are hidden or restricted at the profile level. URL access does not bypass profile button permissions, but only if the permissions are actually configured -- defaults are permissive.
