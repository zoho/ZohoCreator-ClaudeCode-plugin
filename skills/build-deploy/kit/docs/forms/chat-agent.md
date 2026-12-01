# Chat Agent

A **Chat Agent** is an AI-powered assistant that lets end users interact with application data via natural language — querying records, gaining insights, and performing actions through a chat interface.

## Key Configuration

| Setting | Options / Notes |
|---|---|
| **Access Level** | `read` — query only; `read_write` — query + create/update records |
| **Connected Forms** | The forms whose data the agent can access |
| **Instructions** | Natural language instructions that define the agent's scope and behavior |
| **Linked AI Agents** | Optional — link AI Agents for multi-step operations beyond basic querying/updating |

---

## Generation Rules

- **Chat agents are NOT related to the `Chat` permission flag in profiles.** The `permissions = { Chat:<bool>, ... }` entry in a profile controls a separate in-app messaging feature and has no connection to chat agents defined here. Do NOT link, reference, or infer any relationship between the two when generating DS files.

---

## File Structure

Each chat agent gets its own folder directly under `components/`, a sibling of the form module folders. The folder holds exactly one `.ds` file — the agent definition. There is no index file and no shared `chat-agent/` grouping folder.

```
<AppFolder>/
    components/
        Sales_Chat_Agent/             ← one folder per agent
            salesAssistant.ds         ← the agent definition
        Data_Chat_Agent/
            Data_Assistant.ds
        Sales_Orders/                 ← form modules sit alongside them
            form/
                Sales_Orders.ds
```

**Naming**

| Path part | Rule |
|---|---|
| Folder | The agent's link name with a trailing `Agent` / `Assistant` / `Bot` word dropped, `Title_Cased`, plus a `_Chat_Agent` suffix |
| File | The link name exactly as written in `chat <LinkName>`, plus `.ds` |

| Link name | Folder | File |
|---|---|---|
| `salesAssistant` | `Sales_Chat_Agent/` | `salesAssistant.ds` |
| `Sales_Module_Agent` | `Sales_Module_Chat_Agent/` | `Sales_Module_Agent.ds` |
| `Data_Assistant` | `Data_Chat_Agent/` | `Data_Assistant.ds` |

**`components/<AgentName>_Chat_Agent/<LinkName>.ds`**:
```
chat Data_Assistant
{
    display name = "Data Assistant"
    access level = read_write
    ...
}
```

At pack time every `components/<AgentName>_Chat_Agent/*.ds` file is collected and wrapped in a single `chats { }` block in the final application DS. The link name is read back from the `chat <LinkName>` block header, not from the folder name.

---

## DS Syntax

Chat agents live inside a top-level `chats` block:

```
chats
{
    chat <AgentName>
    {
        display name = "<Display Name>"
        access level = read | read_write

        instructions
        (
            value = "<natural language instructions>"
        )

        personalization
        (
            welcome message = "<message shown to users when they open the chat>"
            response tone = "<tone>"
        )

        forms
        (
            <FormName1>
            <FormName2>
        )

        guardrails
        (
            pii access = true | false
            file upload = true | false
        )

        ai agents
        (
            <AIAgentName1>
            <AIAgentName2>
        )
    }
}
```

---

## Property Reference

### Top-level chat properties

| Property | Required | Description |
|---|---|---|
| `display name` | Yes | Human-readable name shown in the UI |
| `access level` | Yes | `read` for query-only; `read_write` for query + add/update |

### `instructions` block — **required**

| Property | Required | Description |
|---|---|---|
| `value` | Yes | Natural language prompt that defines the agent's role, scope, and restrictions |

### `personalization` block

| Property | Description |
|---|---|
| `welcome message` | Greeting shown when a user opens the chat |
| `response tone` | Tone of the agent's responses — e.g. `"Supportive"`, `"Professional"`, `"Friendly"` |

### `forms` block

Lists the form names (one per line) whose data the agent can access. Forms referenced here must be defined in the same application.

### `guardrails` block

| Property | Values | Description |
|---|---|---|
| `pii access` | `true` / `false` | Whether the agent can access personally identifiable information |
| `file upload` | `true` / `false` | Whether users can upload files through the chat |

### `ai agents` block (optional)

Lists AI Agent names (one per line) that can be invoked by this chat agent for multi-step operations. Omit the block entirely if no agents are linked.

---

## Example

```
chats
{
    chat Data_Assistant
    {
        display name = "Data Assistant"
        access level = read_write

        instructions
        (
            value = "You are a Business Analyst agent designed to help users query and analyze existing data within the application.\nYou can only access and report on data stored in the available modules.\nYou cannot create, modify, or configure application structures, forms, workflows, or metadata.\nYour responses should be based strictly on the data retrieved from the specified modules.\nIf a user asks for actions outside of data retrieval or analysis, politely inform them of your limitations."
        )

        personalization
        (
            welcome message = "I can help you query and analyze data within the Add_Order module."
            response tone = "Supportive"
        )

        forms
        (
            Add_Order
        )

        guardrails
        (
            pii access = true
            file upload = true
        )
    }
}
```