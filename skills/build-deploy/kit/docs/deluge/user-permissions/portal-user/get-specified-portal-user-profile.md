# Fetch profile name of portal user

This Deluge task fetches the profile name of a specified customer portal user in Zoho Creator. It is useful for identifying user roles or permissions based on their profile within the portal. This task is applicable for all workflow events.

**Return type:** TEXT

## Syntax

```
<variable> = thisapp.portal.profileForUser(<userDetail>);
```

| Parameter | Data type | Description |
|-----------|-----------|-------------|
| `<variable>` (optional) | TEXT | Variable to store the profile name of the specified customer portal user. If the user is not found, returns an empty text. |
| `<userDetail>` | TEXT | Email ID or Username of the customer portal user whose profile name you want to retrieve. |

## Example 1: Fetch profile name of a customer portal user

```
profName = thisapp.portal.profileForUser("john@zylker.com");
```

## Example 2: Separate customer portal users from a list of email addresses

```deluge
// List of Email IDs to process
email_list = {"shawn@zylker.com", "hailee@zylker.com", "harry@zylker.com", "kate@zylker.com"};

// List to store portal users
portal_users = List();

// Iterate through the list of email addresses
for each email in email_list
{
    // Check if email address is a customer portal user
    result = thisapp.portal.profileForUser(email);
    if(result != "")
    {
        portal_users.add(email);
    }
}
info portal_users;
```
