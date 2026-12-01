# Introduction to Deluge

Deluge (Data Enriched Language for the Universal Grid Environment) is Zoho's proprietary online scripting language integrated with Zoho services. It allows users to add custom logic and automate actions within Zoho applications — sending emails on form submission, fetching or updating data, integrating with third-party services, and more — without managing dependencies or infrastructure.

## Is Deluge a Programming Language or a Scripting Language?

Deluge is a scripting language.

- **Programming languages** involve writing comprehensive instructions to perform tasks, often requiring managing dependencies and complex structures.
- **Scripting languages** are simpler, designed to automate specific tasks or enhance features, often embedded within larger applications.

Deluge scripts run at runtime, directing the behavior of Zoho services without requiring extensive programming knowledge.

## Where Can You Use Deluge?

Deluge is supported across over forty Zoho products. When an event occurs in any of these services, it can trigger a Deluge script to perform custom workflow actions.

| Category | Deluge Supported Products |
|----------|---------------------------|
| **Sales** | Zoho CRM, Zoho Bookings, Bigin, Zoho Forms, SalesIQ |
| **Services** | FSM, Zoho Desk |
| **IT Solutions** | Zoho One, Zoho Directory, Service Desk Plus |
| **Collaboration** | Zoho Mail, Zoho Cliq, Zoho Writer, Zoho Voice, Zoho Sheet, Zoho Connect, Zoho Workdrive, Zoho Tables |
| **Finance** | Zoho Books, Zoho Invoice, Zoho Inventory, Zoho Billing, Zoho Payroll |
| **Project Management** | Zoho Projects, Zoho Sprints, Zoho BugTracker |
| **HR Operations** | Zoho People, Zoho Recruit, Zoho Expense, Zoho Workerly |
| **Developer Platform** | Zoho Creator, Zoho Flow, Zoho QEngine, Zoho RPA, CRM-Platform, Zoho IOT, Qntrl, Sigma |
| **Marketing** | Zoho Survey, Zoho Sites, Zoho Backstage, Zoho Commerce |
| **AI** | Zia Platform |

Deluge scripts typically manipulate data by creating, updating, or deleting records in Zoho or external applications. The timing of these actions is controlled by predefined events within Zoho applications.

## Unique Features of Deluge Scripting

- **Automation:** Automate tasks such as sending notifications, applying discounts, or performing calculations based on business logic.
- **Integration:** Seamlessly connect Zoho services with each other or with third-party applications via API calls.
- **User-friendly Syntax:** Easy to read and write, making scripting accessible and efficient.
- **Code is Data:** The underlying code is stored as abstract syntax in databases, allowing future flexibility in editing scripts in different syntaxes.
- **Query Integrated Language:** Combines programming logic with SQL-like query capabilities for efficient data manipulation.
- **Built-in Functions:** A wide range of pre-built functions tailored for different data types and common actions.

## Use Cases of Deluge in Various Zoho Services

| Zoho Service | Use Cases |
|--------------|-----------|
| **Zoho Creator** | Automate workflows like sending emails or updating records; dynamically control form fields based on user input; validate data in real-time; integrate with external APIs; perform dynamic calculations; build custom widgets and dashboards. |
| **Zoho People** | Push candidate status updates between forms; automate travel expense calculations and reimbursements; schedule and send attendance or leave reports; trigger emails based on candidate status changes; update asset counts and leave balances; integrate with Zoho Recruit for job openings. |
| **Zoho Cliq** | Build interactive widgets and bots; automate workflows like shift management and visitor tracking; use slash commands and message actions to interact with data; integrate with third-party apps for notifications and data retrieval. |
| **Zoho CRM** | Assign tasks based on lead region; trigger notifications based on appointment dates; alert admins when product stock is low; send SMS reminders for events; schedule automated reports on sales activities. |
| **Zoho Billing** | Charge late fees and send subscription reports; schedule subscription cancellations; prevent duplicate contacts; send SMS reminders; customize approval workflows for billing dates. |
| **Zoho SalesIQ** | Create custom widgets and forms; build reusable function snippets (plugs) for bots; automate chat interactions and workflows; collect and manipulate customer data in real-time. |
| **Zoho Orchestly** | Update company website with job openings; calculate and email time spent on workflow stages; integrate with calendars and Jira for interview scheduling and project management. |
| **Zoho Survey** | Create support tickets from negative feedback; send thank-you emails after survey submission; create leads in Zoho CRM based on survey responses; update integrated Zoho services with survey data. |
| **Zoho Projects** | Notify project managers of escalated issues; add comments based on issue severity; integrate with third-party apps via custom functions. |
| **Zoho Invoice** | Apply discounts and late fees based on invoice conditions; automatically set due dates; cancel estimates after a set period; extend due dates based on partial payments. |
| **Zoho Desk** | Send automatic replies during non-business hours; assign tickets and add followers dynamically; associate tickets with accounts based on email domains; prioritize tickets by sales probability; sync contacts and accounts with Zoho CRM; push tasks to Zoho Projects. |
| **Zoho Bug Tracker** | Notify managers of escalated bugs; add comments on severity updates; email non-project users when bugs close; generate reports on bug status timelines; push processed bug data to analytics databases. |
| **Zoho Mail** | Create leads from specific email addresses; post email content to Zoho Cliq; auto-reply based on email subject; filter and tag emails; manage folders and move emails automatically. |
| **Zoho Books** | Convert sales orders to invoices; record payments automatically; apply discounts and late fees; extend invoice due dates; bring custom field values to transactions. |
| **Zoho Inventory** | Create package and shipment records; convert sales orders to invoices; notify vendors on goods receipt; notify teams via Cliq; calculate item weights; apply credit card charges and discounts. |
| **Zoho Sheet** | Calculate simple interest; populate sheets with CRM lead data; fetch and format task lists from Zoho Projects. |
| **Zoho Recruit** | Send notifications about idle candidates; notify candidates of upcoming interviews; screen resumes based on custom criteria. |
| **Zoho Connect** | Notify channels on new events; format data for posts; create tasks from external apps like Trello. |
| **Zoho Flow** | Fetch deals and calculate estimates; create tasks from purchase orders; duplicate task lists for new projects. |
