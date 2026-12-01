# Zoho Connect Integration

Deluge tasks for interacting with Zoho Connect networks, groups, posts, and messages.

## Available Tasks

| Task | Description |
|------|-------------|
| [fetch-my-networks.md](fetch-my-networks.md) | Fetches all networks the user is associated with. |
| [fetch-my-groups.md](fetch-my-groups.md) | Fetches all groups within a specified network. |
| [add-post.md](add-post.md) | Posts a status update, event, or task to a group. |
| [get-post.md](get-post.md) | Fetches the content of a specified post. |
| [get-post-tpid.md](get-post-tpid.md) | Fetches a post using a third-party entity ID. |
| [update-post.md](update-post.md) | Updates an existing post. |
| [delete-post.md](delete-post.md) | Deletes a post. |
| [send-private-message.md](send-private-message.md) | Posts a private message in a network. |
| [add-comment.md](add-comment.md) | Adds a comment to a post. |
| [add-users-to-group.md](add-users-to-group.md) | Adds users to a group by email address. |

## Key Attributes

Three IDs are used across all Connect tasks:

| Attribute | Description | How to obtain |
|-----------|-------------|---------------|
| **Scope ID** | Identifies a Zoho Connect network. | Use `zoho.connect.myNetworks()` or navigate to the group → Settings → Developer Info tab. |
| **Partition ID** | Identifies a group within a network. | Use `zoho.connect.myGroups()` or navigate to the group → Settings → Developer Info tab. |
| **Stream ID** | Identifies a message within a group. | Use `zoho.connect.getPost()` or navigate to the message → click the three dots → Copy post URL. The last segment of the URL is the Stream ID (e.g., `https://connect.zoho.com/portal/intranet/stream/105000210987327`). |

## Related Links

- [invokeurl-task.md](../../../webhook/invokeurl-task.md)
- [invokeapitask.md](../../../webhook/invokeapitask.md)
