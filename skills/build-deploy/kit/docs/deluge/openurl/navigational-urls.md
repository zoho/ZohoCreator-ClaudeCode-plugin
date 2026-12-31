# Navigational URLs

URL patterns to navigate, reload, close dialogs, or open forms/views from within a Zoho Creator application. All patterns work only inside the application — not in permalinks or embedded components.

| Pattern | Purpose |
|---------|---------|
| `#Script:page.back` | Navigate to the previous URL in the browser history. |
| `#Script:page.reload` / `#Script:page.refresh` | Reload the current page. |
| `#Script:page.close` / `#Script:dialog.close` | Close any open dialog on the page. |
| `#Script:dialog.closeAll` | Close all open dialogs. |
| `#Script:page.open(<url>, <openIn>)` | Open a URL inside Creator. `<openIn>` (optional): `new` or `popup`. Example: `#Script:page.open("http://www.zoho.com", new)` |
| `#Script:page.parent.close` | Close dialogs and open windows in the parent context. |
| `#Script:page.parent.back` | Load the parent window's previous URL. |
| `#Script:page.parent.refresh` / `#Script:page.parent.reload` | Reload the parent window. |
| `#Form:<form_link_name>` | Load any form in the same application. |
| `#View:<view_link_name>` | Load any view in the same application. |

`page.close` / `dialog.close` / `closeAll` do not close browser tabs or windows unless they were opened via the `openUrl` task.
