---
title: Deluge Task To Category Map
scope: Mapping common scripting intents to the first Deluge category/page to inspect
status: canonical
owner: ds-gen
last_verified: 2026-03-22
when_to_read: When writing Deluge and the correct category is not obvious
tokens_hint: medium
---

# Deluge Task To Category Map

| Intent | Start with |
|--------|------------|
| Create Creator record | `Integrations/Zoho/creator/create-record` |
| Read Creator records | `Integrations/Zoho/creator/get-records` |
| Update Creator records | `Integrations/Zoho/creator/update-record` or `Integrations/Zoho/creator/update-records` |
| Change blueprint stage | `creator-blueprint-tasks/change-stage` or `creator-blueprint-tasks/execute-transition` |
| Create CRM record | `zoho-product-integrations/crm-and-sales/crm/create-record` |
| Search CRM record | `zoho-product-integrations/crm-and-sales/crm/search-records` |
| Call external API | `webhook/invokeurl-task` or `webhook/invokeapitask` |
| Parse or transform text | `built-in-functions/text-and-strings` |
| Work with dates | `built-in-functions/date-and-time` |
| Work with lists | `built-in-functions/lists` |
| Work with maps | `built-in-functions/maps` or `built-in-functions/collections` |
| Numeric or math operations | `built-in-functions/numbers-and-math` |
| Type checks or conversions | `built-in-functions/common-functions` |
| Show client alert or reload | `ui-functions/alert` or `ui-functions/reload` |
| Send mail from Deluge | `core-language/statements/send-mail` |
| Handle `try-catch`, `break`, or `continue` | `core-language/statements` |
| Work with Zoho Bookings | `zoho-product-integrations/other/bookings` |

## Notes

- Use the exact page only when the code needs that task signature.
- When the path is still unclear, start from `deluge/index`, then read the relevant branch index before opening a leaf page.
