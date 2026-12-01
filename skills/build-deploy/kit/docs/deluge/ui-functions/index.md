# UI Functions

Deluge client functions modify form fields and UI behavior at runtime.

| File | Task | Purpose |
|------|------|---------|
| [add-append.md](add-append.md) | Add / Append | Replace or append choices in a single-select, multi-select, or lookup field. |
| [alert.md](alert.md) | Alert | Display a message in a pop-up window or inline below a field. |
| [clear.md](clear.md) | Clear | Remove all choices from a single-select, multi-select, or lookup field. |
| [clear-subform-rows.md](../data-access/subform/clear-subform-rows.md) | Clear rows in Subform | Dynamically delete all rows in a subform. *(lives in `data-access/subform/`)* |
| [enable-disable.md](enable-disable.md) | Enable / Disable | Enable or disable a form, subform, or specific-row field. |
| [focus.md](focus.md) | Focus | Position the cursor on a specified form or subform field. |
| [hide-show.md](hide-show.md) | Hide / Show | Hide or unhide a form, subform, or specific-row field. |
| [insert-subform-row.md](../data-access/subform/insert-subform-row.md) | Insert rows in Subform | Dynamically add rows to a subform within a parent form. *(lives in `data-access/subform/`)* |
| [reload.md](reload.md) | Reload | Reload the form (unsubmitted entries are lost). |
| [select-deselect.md](select-deselect.md) | Select / Deselect | Select or deselect a choice in a single-select, multi-select, or lookup field. |
| [selectall-deselectall.md](selectall-deselectall.md) | SelectAll / DeselectAll | Select or deselect all choices in a multi-select, checkbox, or lookup field. |

## Consolidated Supported Events

Applies to **When a record is Created**, **When a record is Created or Edited**, and **When a record is Edited** record events.

| Task | On Load | On Validate | On Success | On User Input | Subform on Add Row | Subform on Delete Row |
|------|---------|-------------|------------|---------------|--------------------|-----------------------|
| Add / Append | Yes | No | No | Yes | Yes | Yes |
| Alert | Yes | Yes | No | Yes | Yes | Yes |
| Clear | Yes | No | No | Yes | Yes | Yes |
| Enable / Disable | Yes | No | No | Yes | Yes | Yes |
| Focus | Yes (form fields) | No | No | Yes (form fields) | Yes (subform fields) | No |
| Hide / Show | Yes | No | No | Yes | Yes (specific row) | Yes (specific row) |
| Reload | Yes | No | No | Yes | No | No |
| Select / Deselect | Yes | No | No | Yes | Yes | Yes |
| SelectAll / DeselectAll | Yes | No | No | Yes | Yes | Yes |

**Notes:**

- **Reload** and **Alert** (pop-up variant) additionally support **On Update** for the **When a record is Edited** event.
- **Alert** with `<field_link_name>` (inline alert) is supported only in the **On Validate** event of **When a record is Created**, **Created or Edited**, or **Edited** record events.
- None of these tasks are supported in **On a scheduled date**, **During approval process**, **During payment process**, **In a Custom Function**, or **In an Action item in report**. **Focus** is also unsupported in **Stateless form button-click**.
- For **When a record is Deleted**, only **Alert** is supported — on the **On Validate** event (pop-up variant only). All other tasks are unsupported in this record event.
