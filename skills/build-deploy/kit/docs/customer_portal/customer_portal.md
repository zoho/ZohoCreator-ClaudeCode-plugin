# Customer Portal DS

A Portal allows external (non-Creator) users to log in to a dedicated interface, access restricted application data, and manage their own records — without requiring a custom authentication system. Only super admins and admins can create and configure portals.

---

## Top-Level Structure

```
Portal
{
    status = disable                        // optional; default enabled

    url                                     // optional; default type used if omitted
    (
        type  = "default" | "custom"
        value = "<subdomain or custom domain>"
    )

    authentication = Default | SAML         // optional; default is Default

    notify sign up = "Admin" | "user"       // optional; default none
    permissions    = "Customer"

    idle session timeout = "30 mins" | "1 hr"  // optional

    change email address = disable          // optional; default enabled
    change name          = disable          // optional; default enabled

    MFA                                     // omit block entirely to leave in default state
    [
        Trust days = "7 days"
    ]

    // To disable MFA explicitly:
    // MFA disable

    Google analytics
    [
        ID = "<trackingId>"
    ]

    favicon   = "<path>"
    home page = "Menu"                      // optional; default is Sign In

    Email Notifications                     // optional; only configured templates are applied
    (
        Invitation_Template
        (
            Subject = ""
            Message = ""
        )
        Send_Approval_Template
        (
            Subject = ""
            Message = ""
        )
        Reset_Password_Template
        (
            Subject = ""
            Message = ""
        )
        Change_Email_Address_Template
        (
            Subject = ""
            Message = ""
        )
        Notify_Admin_On_Email_Change_Template
        (
            Subject = ""
            Message = ""
        )
        MFA_Configured_Template
        (
            Subject = ""
            Message = ""
        )
        MFA_Deleted_Template
        (
            Subject = ""
            Message = ""
        )
        Verify_Email_Address_Template
        (
            Subject = ""
            Message = ""
        )
        Email_Change_by_Portal_User_Template
        (
            Subject = ""
            Message = ""
        )
    )

    Pages
    (
        page Sign_In_Page
        {
            display name = ""
            content      = ""
        }
        page Sign_Up_Page
        page Reset_Password_Page
        page Create_Password_Page
        page Custom_Pages
        {
            display name = ""
            type         = custom
            content      = ""
        }
    )
}
```

---

## Field Reference

### Status & URL

| Attribute  | Values / Notes |
|------------|----------------|
| `status`   | `disable` — disables the portal without deleting its configuration. Omit for default enabled. |
| `url`      | Optional block. Omit to use the default Zoho Creator domain. |
| `url.type` | `"default"` — Zoho-hosted domain with a custom subdomain. `"custom"` — your own domain (requires DNS verification). |
| `url.value`| The subdomain string (for default) or full custom domain (for custom). |

### Authentication & Access

| Attribute        | Values / Notes |
|------------------|----------------|
| `authentication` | `Default` — standard email/password login. `SAML` — enterprise SSO via SAML 2.0. Optional; defaults to `Default`. |
| `permissions`    | Role assigned to portal users on sign-up. Typically `"Customer"`. |
| `notify sign up` | `"Admin"` — notifies admins when a user signs up. `"user"` — notifies the user on approval. Optional; default is none. |

### Session & Security

| Attribute               | Values / Notes |
|-------------------------|----------------|
| `idle session timeout`  | `"30 mins"` \| `"1 hr"` — automatically logs out inactive users after this duration. Optional. |
| `change email address`  | `disable` — prevents portal users from updating their own email address. Optional; default is enabled. |
| `change name`           | `disable` — prevents portal users from updating their own display name. Optional; default is enabled. |

### MFA

Optional block. Omit entirely to leave MFA in its default state.

```
// Enable MFA with trust days:
MFA
[
    Trust days = "7 days"   // how long a trusted device skips MFA re-prompt
]

// Disable MFA explicitly:
MFA disable
```

### Google Analytics

Optional block. Enables usage tracking via Google Analytics.

```
Google analytics
[
    ID = "<GA-TRACKING-ID>"
]
```

### Branding

| Attribute   | Values / Notes |
|-------------|----------------|
| `favicon`   | Path to an `.ico` file displayed in the browser tab. |
| `home page` | `"Menu"` — lands portal users on the app menu after login. Omit to default to the Sign In page. |

---

## Email Notifications

The `Email Notifications ( )` block is optional. Only include the templates you want to customize; unconfigured templates use Creator's defaults.

| Template Name                          | Sent when |
|----------------------------------------|-----------|
| `Invitation_Template`                  | Admin invites a user to the portal (Private portals). |
| `Send_Approval_Template`               | User's sign-up request is approved (Restricted portals). |
| `Reset_Password_Template`              | User requests a password reset. |
| `Change_Email_Address_Template`        | User initiates an email address change. |
| `Notify_Admin_On_Email_Change_Template`| Admin is notified of a user's email change. |
| `MFA_Configured_Template`              | User successfully sets up MFA. |
| `MFA_Deleted_Template`                 | User removes their MFA configuration. |
| `Verify_Email_Address_Template`        | Email verification is triggered for a new address. |
| `Email_Change_by_Portal_User_Template` | A portal user changes their own email address. |

Each template uses:
```
<TemplateName>
(
    Subject = "<email subject line>"
    Message = "<email body — supports HTML>"
)
```

---

## Pages

The `Pages ( )` block defines the portal's built-in and custom pages. All standard pages are optional; omit them to use Creator's defaults. `Custom_Pages` entries define additional branded pages.

| Page                  | Notes |
|-----------------------|-------|
| `Sign_In_Page`        | Login screen. Supports `display name` and `content` (HTML/ZML). |
| `Sign_Up_Page`        | Registration screen. Available for Public and Restricted portals. |
| `Reset_Password_Page` | Password reset flow page. |
| `Create_Password_Page`| First-time password creation page (sent via invitation link). |
| `Custom_Pages`        | Additional pages with `type = custom`; require `display name` and `content`. |

```
Pages
(
    page Sign_In_Page
    {
        display name = "Welcome Back"
        content      = "<h2>Sign in to continue</h2>"
    }
    page Sign_Up_Page
    page Custom_Pages
    {
        display name = "About Us"
        type         = custom
        content      = "<p>Learn more about our services.</p>"
    }
)
```

---

## Portal Access Types

The access type is set during portal creation in the Creator UI — there is no direct DS attribute for it. It determines who can sign up and how.

| Type         | Sign-up  | Admin approval required | Notes |
|--------------|----------|------------------------|-------|
| `Public`     | Open     | No                     | Any user can sign up and access immediately. `notify sign up` and `Send_Approval_Template` are available. |
| `Private`    | Disabled | N/A                    | Admin sends invitations only. `Invitation_Template` is used. |
| `Restricted` | Open     | Yes                    | Users sign up but require admin approval before access. `notify sign up` and `Send_Approval_Template` apply. |

---

## Examples

### Minimal public portal

```
Portal
{
    permissions = "Customer"
}
```

### Private portal with SAML and custom domain

```
Portal
{
    url
    (
        type  = "custom"
        value = "portal.mycompany.com"
    )
    authentication = SAML
    permissions    = "Customer"
    home page      = "Menu"

    Pages
    (
        page Sign_In_Page
        {
            display name = "Employee Portal"
            content      = "<h2>Sign in with your company account</h2>"
        }
    )
}
```

### Restricted portal with full configuration

```
Portal
{
    status = disable

    url
    (
        type  = "default"
        value = "myapp-customers"
    )

    authentication       = Default
    notify sign up       = "Admin"
    permissions          = "Customer"
    idle session timeout = "30 mins"
    change email address = disable
    change name          = disable

    MFA
    [
        Trust days = "7 days"
    ]

    Google analytics
    [
        ID = "G-XXXXXXXXXX"
    ]

    favicon   = "assets/favicon.ico"
    home page = "Menu"

    Email Notifications
    (
        Invitation_Template
        (
            Subject = "You're invited to MyApp Portal"
            Message = "Hello, click the link below to join."
        )
        Send_Approval_Template
        (
            Subject = "Your account has been approved"
            Message = "Welcome! You can now log in to the portal."
        )
        Reset_Password_Template
        (
            Subject = "Reset your password"
            Message = "Click the link to reset your password."
        )
    )

    Pages
    (
        page Sign_In_Page
        {
            display name = "Customer Login"
            content      = "<h2>Welcome to MyApp</h2>"
        }
        page Sign_Up_Page
        page Reset_Password_Page
    )
}
```

---

## Constraints and Notes

| Constraint | Detail |
|------------|--------|
| Who can configure | Super admins and admins only. |
| Custom domain | Requires DNS verification before use. |
| `notify sign up` | Only applicable for Public and Restricted portals. |
| Email templates | Only include templates you want to override; others use Creator defaults. |
| `Custom_Pages` | Must specify `type = custom`, `display name`, and `content`. |
| Favicon format | Must be an `.ico` file. |
| Portal disable | Disabling hides the portal from users but preserves all configuration. |
