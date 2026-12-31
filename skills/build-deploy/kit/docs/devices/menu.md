# Device Menu

> The app menu is the primary navigation interface for users in the live application. It organizes components (forms, reports, pages) into spaces and sections, controlling what each user sees and how they navigate the app. Defined per device (`web`, `phone`, `tablet`) at `devices/<device>/menu-sections.ds` inside a `menu { ... }` block.
> The DS structure is IDENTICAL across all three devices.

```
menu
{
    unused { <unmapped components> }         -- omit if empty

    space <link_name>
    {
        displayname = "..."
        icon = "..."

        -- components can be placed directly in a space (without a section)
        page <link_name>   { icon = "..." }
        form <link_name>   { icon = "..." }
        report <link_name> { icon = "..." }
        chat <link_name>   { icon = "..." }

        section <link_name>
        {
            displayname = "..."
            icon = "..."

            page <link_name>   { icon = "..." }
            form <link_name>   { icon = "..." }
            report <link_name> { icon = "..." }
            chat <link_name>   { icon = "..." }
            systemcomponent
            {
                type = localization|connection|approval
                displayname = "..."
                icon = "..."
                approval status = pending|completed   -- required only when type = approval
            }
        }

        section SharedAnalytics_Section
        {
            type = shared_user_report_section
            displayname = "Reports"
            icon = "business-chart-bar-33"
        }

        -- Names must be designcomponent1, designcomponent2, ... (sequential, no custom names)
        -- See "Design Components" section below for all 4 separator types.
        designcomponent designcomponent1
        {
            type = separator
            separator = "blank"|"line"|"text"|"line-with-text"
            text = "<label>"    -- required for "text" and "line-with-text" only
        }
    }

    preference
    {
        icon
        {
            style = outline|solid
            show = {space,section,component}
        }
    }
}
```

## Menu Rules

- **SharedAnalytics_Section is MANDATORY** in the web device menu (and required across all device menus). It allows users who have the **Create Report** permission (configured by the admin) to create reports directly from the live application. It MUST appear exactly once per device, using this exact block verbatim:
  ```
  section SharedAnalytics_Section
  {
      type = shared_user_report_section
      displayname = "Reports"
      icon = "business-chart-bar-33"
  }
  ```
- Do not rename the section, change the `type`, or omit it. Missing this section is a validation error.
- **Every form MUST be mapped in the web block**: In the `web { menu { ... } }` block, every form defined in the application must be placed inside a `space` (either directly or inside a `space > section`), or if intentionally hidden, inside `unused`. No form may be left unmapped in the web menu. The same rule applies to reports and pages.
- **No empty sub-blocks**: Every `unused`, `space`, and `section` block must have content. Omit the block entirely if it would be empty. Empty spaces and sections are not shown to users in live mode — they must still be omitted from generated DS rather than left empty.
- **Hierarchy**: `menu` > `space` > components (directly) OR `menu` > `space` > `section` > components. Sections cannot appear directly under `menu`. Components (form, report, page, chat) may be placed directly in a `space` without a wrapping section.
- **Section order**: Within each space, page sections FIRST, then form/report sections.
- **Every component must be mapped exactly once**: Every form, report, and page must appear in exactly one `space` (directly or inside a section within it) or in `unused`. A component cannot reside in more than one space at a time.
- **Icons**: Read `icons/index` to browse categories. Use distinct icons for siblings. Prefer outline style.
- **Design component names**: `designcomponent` names MUST follow the pattern `designcomponent1`, `designcomponent2`, ... — sequential integers only. Custom names are invalid.

## Chat Agents in the Menu

Chat agents defined in `components/<AgentName>_Chat_Agent/` are surfaced in the menu using `chat <link_name> { icon = "..." }` entries. By default, all chat agents are grouped inside a dedicated `AI_Agents` section:

```
section AI_Agents
{
    displayname = "AI Agents"
    icon = "ui-2-chat-content"

    chat Data_Assistant
    {
        icon = "ui-1-database"
    }
    chat Sales_Analyst
    {
        icon = "business-chart-bar-33"
    }
}
```

- The section link name `AI_Agents` and display name `"AI Agents"` are the conventional defaults — use them unless the app has a specific reason to vary.
- Each `chat` entry's link name must match the `chat <Name>` declared in `components/<AgentName>_Chat_Agent/<Name>.ds`.
- Chat agents may also be placed directly in a `space` without a wrapping section, just like forms and pages.

## System Components

| `type` | `approval status` | UI Label | Description |
|---|---|---|---|
| `localization` | -- | Language Selection | Lets users switch the application UI language |
| `connection` | -- | Connection | Lets users view, switch, and revoke API/OAuth connections |
| `approval` | `pending` | Approvals | Shows pending approval tasks assigned to the user |
| `approval` | `completed` | Approvals | Shows completed approval tasks |

## Design Components (separators)

Placed directly inside a `space`, not inside a `section`.

> ⚠️ Names must follow the pattern `designcomponent1`, `designcomponent2`, ... — sequential integers, no custom names.

| `separator` | UI Label | `text` needed | Description |
|---|---|---|---|
| `blank` | Break | no | Invisible spacing element between menu items |
| `line` | Line | no | Visible horizontal divider line |
| `text` | Title | yes | Text-only label with no line |
| `line-with-text` | Title with Line | yes | Horizontal line combined with a text label |

**MUST ReadDoc for menu configuration examples**: [details/menu_examples](details/menu_examples.md)
