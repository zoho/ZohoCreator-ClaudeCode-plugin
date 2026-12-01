# Blueprint Workflow — DS Script Reference

> **Container section:** `workflow → blueprint { … }`

A blueprint models a **state machine** on a form.  Records move through
*stages* via *transitions*, and each transition can enforce criteria,
designate owners, run before/during/after actions, and display confirmation
messages.

> ⚠️ **MANDATORY — Blueprint ↔ Form Stage Name Consistency**:
> All stage names used anywhere in this blueprint definition — including `start stage`, stage entries in the `stages` block, and `from stage` / `to stage` / `common stages` in transitions — **must exactly match** the stage names declared in the parent form's `blueprint components { stages = {…} }` block (see [forms.md §5](../forms/forms.md#5-blueprint-components)).
> The blueprint **does not** define its own independent stage vocabulary; it **references** the stages declared in the form definition. Any mismatch (typo, missing stage, extra stage) will cause a validation error. Always ensure both sides are in sync.

---

## 0  Workflow File Skeleton

Contains just the named blueprint block for that single blueprint.

```
<Blueprint_Link_Name> as "<Display Name>"
{
    type = blueprint
    form = <Form_Link_Name>
    ...
}
```

---

## 1  Syntax

```
<Blueprint_Link_Name> as "<Display Name>"
{
    type = blueprint
    form = <Form_Link_Name>[<criteria>]
    status = inactive                        ← only when disabled

    start
    {
        start stage = "<Stage Name>"
        chart data { … }                     ← optional
    }

    stages
    {
        "<Stage_1>" { chart data { … } }
        "<Stage_2>" { chart data { … } }
    }

    transitions
    {
        <Transition_Link_Name> as "<Display Name>"
        {
            type = normal | common | participant | parallel
            from stage = "<Source Stage>"
            to stage   = "<Destination Stage>"
            …
            before { … }                        ← required
            during { … }
            after  { … }                        ← required
        }
    }
}
```

---

## 2  Header Properties

| Property | Type | Description | When Emitted |
|----------|------|-------------|--------------|
| `type` | `string` | Always `blueprint` | Always |
| `form` | `string` | Base form link name + optional `[<criteria>]` | Always |
| `status` | `string` | `inactive` | When the blueprint is disabled |

### 2.1 Criteria

Present when the blueprint has a criteria expression configured. Criteria follows Deluge conditional operator syntax — see [filters-sorting.md](../reports/filters-sorting.md).

> **NEVER use aggregate functions** (`count`, `sum`, `avg`, `min`, `max`, etc.) in blueprint criteria. Criteria must use only field comparisons and standard conditional operators.

```
form = Leads[Source == "Web"]
```

## 3  Start Block

> The `start stage` value **must** match a stage name declared in the form's `blueprint components { stages = {…} }`.

```
start
{
    start stage = "<Stage Name>"
    chart data
    {
        from port : <int>
        to port   : <int>
        position  : "<x y>"
        path      : <path array>
    }
}
```

| Property | Type | Description | When Emitted |
|----------|------|-------------|--------------|
| `start stage` | `string` | Name of the initial stage (quoted) | When a start stage is configured |
| `chart data` | block | Visual chart positioning | When chart data is available |

Chart data sub-properties:

| Sub-property | Type | Description |
|--------------|------|-------------|
| `from port` | `int` | Source port index |
| `to port` | `int` | Destination port index |
| `position` | `string` | x/y coordinates (quoted) |
| `path` | `string` | SVG path array |

---

## 4  Stages Block

> ⚠️ **MANDATORY — Stage Name Consistency**: Every stage name defined here in the `stages` block, as well as the `start stage` name in the `start` block, **must exactly match** a stage listed in the form's `blueprint components { stages = {…} }` block. Conversely, all `from stage`, `to stage`, and `common stages` values used in transitions must refer to stages declared both here and in the form's blueprint components. A mismatch between blueprint stage names and the form's `blueprint components` will cause a validation error. See [forms.md §5](../forms/forms.md#5-blueprint-components).

```
stages
{
    "<Stage_Name>"
    {
        chart data
        {
            position : "<x y>"
        }
    }
}
```

Each stage is listed with its quoted name. Stage chart data is emitted when
available.

---

## 5  Transitions Block

Each transition is defined within the `transitions` block. Unassociated
transitions are skipped.

> **Mandatory blocks:** Every transition **must** include both a `before`
> block and an `after` block. Omitting either block is a validation error.
> The `during` block remains optional.

### 5.1  Transition Header

> ⚠️ **MANDATORY**: The stage names used in `from stage`, `to stage`, and `common stages` **must** be present in the form's `blueprint components { stages = {…} }`. See [forms.md §5](../forms/forms.md#5-blueprint-components).

| Property | Type | Description | When Emitted |
|----------|------|-------------|--------------|
| `type` | `string` | `normal`, `common`, `participant`, or `parallel` | Always |
| `from stage` | `string` | Source stage name (quoted) — **must match a stage in the form's `blueprint components`** | Non-participant transitions; also present on the outer `parallel` transition |
| `to stage` | `string` | Destination stage name (quoted) — **must match a stage in the form's `blueprint components`** | Non-participant transitions; also present on the outer `parallel` transition |
| `common stages` | `string` | Comma-separated stage names — **each must match a stage in the form's `blueprint components`** | Common transitions with non-empty source list |

### 5.2  Type Resolution

| Condition | Type Value | Builder term |
|-----------|-----------|--------------|
| Reachable from multiple stages (e.g. a "Reject"/"Cancel" available anywhere) | `common` | Common transition |
| Part of a parallel/group transition (see [§10](#10-group-transitions-branches)) | `participant` | Parallel transition |
| A direct link between two adjacent stages | `normal` | Standard transition |

- A `common` transition lists its extra source stages via
  `common stages = { … }` ([§5.1](#51-transition-header)).
- A `participant` transition does **not** carry its own
  `before`/`during`/`after`; it is nested inside a `branches` block of a
  parallel transition ([§10](#10-group-transitions-branches)).

### 5.3  Builder Limits

Do not generate structures that exceed these platform limits:

| Aspect | Maximum |
|--------|---------|
| Stages per blueprint | 100 |
| Transitions per blueprint | 100 |
| Transitions per stage | 12 |
| Common transitions per blueprint | 5 |
| Parallel transitions per blueprint | 5 |
| `visible fields` in a `update_fields` during-action | 100 |
| `set values` mappings in an `open_form` during-action | 15 |

### 5.3  Parallel Transitions

A **parallel transition** allows multiple transitions to be configured between the same two stages. In live mode, a record advances to the next stage only when **all** parallel transitions are fulfilled.

**Constraints:**
- A maximum of **5** parallel transitions can be defined between two stages.
- Each branch has its own independent `before`, `during`, and `after` configuration blocks, following the same structure as a regular transition.

> **Note:** Parallel transitions enforce that multiple conditions are all satisfied before a record progresses — they are not interchangeable with common transitions, which operate across multiple stages.

A parallel transition uses `type = parallel` and contains a `branches` block with named branch transitions:

```
Group_Transition as "Group Transition"
{
    type = parallel
    from stage = "Stage1"
    to stage = "Stage2"

    branches
    {
        Parallel_Review as "Parallel Review"
        {
            type = normal
            before
            {...}
            after
            {...}
            chart data
            {
                from port : B3
                to port   : T3
                path      : [...]
            }
        }

        Business_Review as "Business Review"
        {
            type = normal
            before
            {...}
            after
            {...}
            chart data
            {
                from port : B3
                to port   : T3
                path      : [...]
            }
        }
    }
}
```

#### `branches` Block

Contains the individual parallel branch transitions. Each branch is a named transition block with:

| Property | Description |
|----------|-------------|
| `type` | Always `normal` for individual branches |
| `before` | Mandatory — same structure as a regular transition `before` block |
| `after` | Mandatory — same structure as a regular transition `after` block |
| `chart data` | Visual positioning data for the blueprint canvas (`from port`, `to port`, `path`) |

---

## 6  Transition — `before` Block *(mandatory)*

> The `before` block is **required** for every transition. It must be
> present even when none of its sub-properties (owner, criteria, tooltip,
> confirmation) are needed — in that case emit an empty block: `before { }`.

```
before
{
    transition owner
    (
        permissions = {"Admin", "Manager"}
        userfields = {Assigned_To, Reviewer}
    )

    transition criteria = ( Status != "Closed" )

    tooltip message = "Move to next stage"

    confirmation before execution
    (
        message = "Are you sure you want to proceed?"
        confirm button text = "Yes, proceed"
        cancel button text = "Cancel"
    )
}
```

#### 6.1  Transition Owner

Designates who may perform the transition. Emit only the sub-properties that
the requirement actually specifies.

| Sub-property | Type | When Emitted |
|--------------|------|--------------|
| `permissions` | `string set` | When permission profiles / roles are named (e.g. `{"Admin", "Manager"}`) |
| `userfields` | `field set` | When user-type fields hold the owners (e.g. `{Assigned_To, Reviewer}`) — reference field **link names** |

> ⚠️ **Do NOT emit `users = { … }`.** Although the platform supports a
> `users = {"a@x.com", …}` set of literal user emails/IDs, the agent has **no
> knowledge of the actual users** in the target app and must never invent or
> hard-code email addresses. Express ownership via `permissions` (roles) or
> `userfields` (user fields on the form) instead. Only emit `users` if the
> user's request supplies the exact addresses verbatim.

#### 6.2  Transition Criteria

```
transition criteria = ( <criteria expression> )
```

Rendered when the transition has a criteria expression configured — it
controls whether the transition button is shown (builder: **"On condition"**
display criteria; `Always` = no `transition criteria` line). The expression
is wrapped in parentheses and uses the criteria grammar in [§2.1](#21-criteria)
(e.g. `( Email is not null )`, `( Status != "Closed" )`).

> **NEVER use aggregate functions** (`count`, `sum`, `avg`, `min`, `max`, etc.) in transition criteria.

#### 6.3  Tooltip Message

Emitted when the transition has a description.

#### 6.4  Confirmation Before Execution

Emitted when a confirmation message is configured:

| Sub-property | Type | Description |
|--------------|------|-------------|
| `message` | `string` | Confirmation dialog message (quoted) |
| `confirm button text` | `string` | Confirm button label (quoted) |
| `cancel button text` | `string` | Cancel button label (quoted) |

---

## 7  Transition — `during` Block

The `during` block appears when the transition has a during-action configured:

```
during
{
    action = open_form | update_fields
    …
}
```

### 7.1  `open_form` Action

| Property | Type | Description |
|----------|------|-------------|
| `action` | `string` | `open_form` |
| `form` | `string` | Link name of the form to open |
| `set values ( … )` | block | Field mappings from blueprint form to during-action form |

```
during
{
    action = open_form
    form = Approval_Form
    set values
    (
        Approver_Name = input.Manager
        Amount = input.Total
    )
}
```

### 7.2  `update_fields` Action

| Property | Type | Description |
|----------|------|-------------|
| `action` | `string` | `update_fields` |
| `workflow status` | `boolean` | Whether during-transition workflows are enabled |
| `visible fields` | `string` | Comma-separated field link names in `[…]` |

```
during
{
    action = update_fields
    workflow status = true
    visible fields = [Status, Comments, Priority]
}
```

---

## 8  Transition — `after` Block *(mandatory)*

> The `after` block is **required** for every transition. It must be
> present even when no post-transition actions are configured — in that
> case emit an empty block: `after { }`.

Post-transition actions use the standard task pipeline. The `after` block
holds **zero or more `actions` blocks**, each corresponding to one
"After Settings" group in the blueprint builder:

```
after
{
    actions                              ← unconditional group ("Always")
    {
        custom deluge script
        (
        sendmail ( … );
        Stage_Date = zoho.currentdate;
        )
    }
}
```

### 8.1  Conditional actions (`actions ( <criteria> )`)

An `actions` block may carry an **optional criteria expression** in
parentheses. This maps to the builder's **"On condition"** execution
setting — the group's actions run only when the criteria evaluates true.
Omitting the parentheses (`actions { … }`) means **"Always"**.

```
after
{
    actions                              ← runs always
    {
        custom deluge script
        (
        info "always runs";
        )
    }
    actions ( Email != null )            ← runs only when criteria is true
    {
        custom deluge script
        (
        info "runs only when Email is set";
        )
    }
}
```

- **Multiple `actions` blocks** may appear in a single `after` block — one
  per configured after-group. Emit them in order.
- Do **not** invent a criteria: emit `actions ( … )` **only** when the
  group has a condition configured; otherwise emit the bare `actions { … }`.
- The same `actions ( <criteria> ) { … }` structure and criteria-operator
  rules apply here as everywhere else — see
  [§2.1](#21-criteria) and [`tasks.md` §1](tasks.md#1-action-block-structure).

See [`tasks.md`](tasks.md) for the full task / action reference (sendmail,
field actions, data access, custom deluge script, …).

---

## 9  Transition — `chart data` Block

Visual chart positioning for the transition link:

```
chart data
{
    from port : 2
    to port   : 0
    path      : [ … ]
}
```

Emitted when chart data is available for the transition.

---

## 10  Group Transitions (Branches)

When a transition is a group transition, the `before`/`during`/`after`
blocks are replaced by a `branches` block containing nested
participant transitions:

```
Parallel_Review as "Parallel Review"
{
    type = participant

    branches
    {
        Technical_Review as "Technical Review"
        {
            type = normal
            from stage = "Under Review"
            to stage   = "Tech Approved"
            before { … }
            after  { … }
        }

        Business_Review as "Business Review"
        {
            type = normal
            from stage = "Under Review"
            to stage   = "Biz Approved"
            before { … }
            after  { … }
        }
    }
}
```

Each participant transition uses the same structure recursively.

---

## 11  Sample

> The stages below (`"New"`, `"Contacted"`, `"Qualified"`, `"Converted"`, `"Lost"`) must all
> appear in the `Leads` form's `blueprint components { stages = {…} }`.

```
Lead_Lifecycle as "Lead Lifecycle"
{
    type = blueprint
    form = Leads                 ← the Leads form MUST have: blueprint components { stages = {"New","Contacted","Qualified","Converted","Lost"} }

    start
    {
        start stage = "New"      ← must exist in form's blueprint components
    }

    stages                       ← every stage here must match form's blueprint components
    {
        "New"           { }
        "Contacted"     { }
        "Qualified"     { }
        "Converted"     { }
        "Lost"          { }
    }

    transitions
    {
        Contact_Lead as "Contact Lead"
        {
            type = normal
            from stage = "New"
            to stage   = "Contacted"

            before
            {
                transition owner
                (
                    permissions = {"Sales Rep"}
                )
                transition criteria = ( Assigned_To != null )
            }

            during
            {
                action = update_fields
                workflow status = true
                visible fields = [Contact_Method, Contact_Notes]
            }

            after
            {
                actions
                {
                    custom deluge script
                    (
                    Last_Contacted = zoho.currentdate;
                    )
                }
            }
        }

        Qualify_Lead as "Qualify Lead"
        {
            type = normal
            from stage = "Contacted"
            to stage   = "Qualified"

            before
            {
                confirmation before execution
                (
                    message = "Are you sure this lead is qualified?"
                    confirm button text = "Yes"
                    cancel button text = "No"
                )
            }

            after
            {
                actions                          ← "Always" group (no criteria)
                {
                    custom deluge script
                    (
                    sendmail
                    (
                        from : sales@example.com
                        to   : input.Owner_Email
                        subject : "Lead Qualified"
                        message : "Lead has been qualified."
                    )
                    )
                }
                actions ( Owner_Email is not null )  ← "On condition" group
                {
                    custom deluge script
                    (
                    Qualified_On = zoho.currentdate;
                    )
                }
            }
        }

        Lose_Lead as "Lose Lead"
        {
            type = common
            from stage = "New"
            to stage   = "Lost"
            common stages = {"Contacted", "Qualified"}

            before
            {
                tooltip message = "Mark this lead as lost"
            }

            after
            {
                actions
                {
                    custom deluge script
                    (
                    Status = "Lost";
                    Lost_Date = zoho.currentdate;
                    )
                }
            }
        }
    }
}
```

---

## 12  Related Documents

| Document | Description |
|----------|-------------|
| [`tasks.md`](tasks.md) | Full task / action macro reference |
| [`overview.md`](overview.md) | Workflow container structure |
| [`approval.md`](approval.md) | Approval workflow details |
| [`filters-sorting.md`](../reports/filters-sorting.md) | Deluge conditional operator syntax for criteria expressions |
