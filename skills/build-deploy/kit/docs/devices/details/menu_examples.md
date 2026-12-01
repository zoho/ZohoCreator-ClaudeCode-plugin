# Menu Configuration Example -- Detail

> **Parent**: [devices.md](../devices.md)

Menu structure is identical across web, phone, and tablet. This example works for all three.

```
menu
{
    unused
    {
        systemcomponent
        {
            type = approval
            approval status = pending
            displayname = "Pending Tasks"
            icon = "ui-2-hourglass"
        }
    }

    space HR_Space
    {
        displayname = "Human Resources"
        icon = "users-multiple-11"

        section Dashboard_Section
        {
            displayname = "Dashboards"
            icon = "business-chart-bar-33"

            page HR_Dashboard
            {
                icon = "business-chart-pie-36"
            }
        }

        section Employees_Section
        {
            displayname = "Employee Management"
            icon = "users-single-body"

            form Employee_Registration
            {
                icon = "users-single-body"
            }
            report All_Employees
            {
                icon = "tech-desktop"
            }
            report Employee_Directory
            {
                icon = "users-multiple-19"
            }
        }

        section Departments_Section
        {
            displayname = "Departments"
            icon = "business-hierarchy-53"

            form Department
            {
                icon = "business-hierarchy-53"
            }
            report All_Departments
            {
                icon = "tech-desktop"
            }
        }

        section SharedAnalytics_Section
        {
            type = shared_user_report_section
            displayname = "Reports"
            icon = "business-chart-bar-33"
        }

        designcomponent designcomponent1
        {
            type = separator
            separator = "line"
        }

        section App_Preferences
        {
            displayname = "Settings"
            icon = "design-app"

            systemcomponent
            {
                type = localization
                displayname = "Language"
                icon = "education-language"
            }
            systemcomponent
            {
                type = connection
                displayname = "Connections"
                icon = "tech-2-connection"
            }
        }
    }

    preference
    {
        icon
        {
            style = outline
            show = {space,section,component}
        }
    }
}
```

Key points demonstrated:
- Page sections (`Dashboard_Section`) placed FIRST within the space
- `SharedAnalytics_Section` with exact mandatory properties
- System components inside a section
- Design component (separator) placed directly in space, not in section
- `unused` block for unmapped components
- Preference block for icon style

## Chat Agents Example

When the application has chat agents, group them in an `AI_Agents` section inside the appropriate space:

```
space HR_Space
{
    displayname = "Human Resources"
    icon = "users-multiple-11"

    section AI_Agents
    {
        displayname = "AI Agents"
        icon = "ui-2-chat-content"

        chat HR_Data_Assistant
        {
            icon = "ui-1-database"
        }
        chat Employee_Insights_Agent
        {
            icon = "users-single-body"
        }
        chat Leave_Analysis_Agent
        {
            icon = "travel-info"
        }
    }

    section SharedAnalytics_Section
    {
        type = shared_user_report_section
        displayname = "Reports"
        icon = "business-chart-bar-33"
    }
}
```
