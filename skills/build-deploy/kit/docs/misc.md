# Variables, Contextual Messages, and Presets

## App Variables

Application-level variables. The `variables` block contains property assignment statements that set app-level variable values.

### Syntax

```
variables {
    thisapp.variables.<group>.<name> = "<value>";
    thisapp.variables.<group>.<name> = "<value>";
}
```

### Real-World Example (from Craft.ds)

```
variables
{
    thisapp.variables.urls.accountsURL = "https://accounts.zoho.in";
    thisapp.variables.urls.editURL = "https://creator.zoho.in";
    thisapp.variables.urls.liveURL = "https://creatorapp.zoho.in";
    thisapp.variables.urls.zohoapisURL = "https://www.zohoapis.in";
}
```

---

## Contextual Messages

In-app help messages attached to forms and their components.

### Syntax

```
contextual_messages {
    <FormName> {
        <ComponentName> {
            contents {
                <jsonExpression>
            }
            <key> = <value>
        }
    }
}
```

### Real-World Example (from Craft.ds)

```
contextual_messages
{
    Task
    {
        message
        {
            contents
            {
                {"en":{"zc.viewlive.norecordsmatchingcriteria":"No bugs/defects identified"}}
            }
            all_reports = false
        }
    }
}
```

### Structure

- Top level: form name
- Second level: component/message name
- Inside: `contents` block with JSON content (keyed by locale), plus optional attributes like `all_reports`

### Valid message keys

A contextual message OVERRIDES one of Creator's built-in UI strings. The key
names which string; it is not free text. **The complete set of keys the system
accepts is the table below — every one of them.** A key outside this table does
nothing: Creator has no such string to override.

Rules:

1. Use ONLY a key from this table. Never invent, guess, pluralise, or adapt one.
2. If no key matches what the user asked for, say so and write nothing. A
   plausible-looking key is worse than an absent block: it uploads clean and
   silently never appears.
3. Keep `{0}` / `{1}` placeholders in your replacement text wherever the default
   value has them — they are substituted at runtime with record counts. Dropping
   one leaves the user reading a sentence with a hole in it.
4. The value you write replaces the default for that form (or for one report when
   `all_reports = false`). Keep it short and in the app's own vocabulary
   ("No invoices yet" rather than "No records found").

| Key | Default value it replaces |
|---|---|
| `zc.viewlive.addarecord` | Add a Record |
| `zc.viewlive.haventaddedrecordsyet` | You haven't added any records yet! |
| `zc.viewlive.norecordsmatchingcriteria` | No records match your specified criteria! |
| `zc.viewlive.unabletodelete1000recs` | Unable to delete more than 1000 records |
| `zc.viewlive.unabletodup1000recs` | Unable to duplicate more than 1000 records |
| `zc.viewlive.duplicatemsg` | Record duplicated successfully |
| `zc.viewlive.recsduplicated` | Records duplicated successfully |
| `zc.viewlive.exportallrecords` | Export all Records |
| `zc.viewlive.exportdata` | Export Records |
| `zc.viewlive.norecords` | No records found |
| `zc.viewlive.duplicateinfomsg` | Duplicating Records |
| `zc.viewlive.deleteinfo` | Deleting Records |
| `zc.viewlive.deleteselrecsconf` | Are you sure you want to delete the selected {0} records? |
| `zc.viewlive.deleteselrecconf` | Are you sure you want to delete the selected {0} record? |
| `zc.viewlive.dupselrecsconf` | Are you sure you want to duplicate the selected {0} records? |
| `zc.viewlive.dupselrecconf` | Are you sure you want to duplicate the selected {0} record? |
| `zc.viewlive.printassummary` | Print as Summary |
| `zc.viewlive.nodataavailable` | No Data Available |
| `zc.viewedit.norecordselect` | No records selected |
| `zc.viewedit.updaterecord` | The changes will be applied to the selected record. Are you sure you want to continue? |
| `zc.viewedit.updaterecords` | The changes will be applied to the {0} selected records. Are you sure you want to continue? |
| `zc.alertmsg.recdeleted` | Record deleted successfully |
| `zc.alertmsg.recordsdeleted` | Records deleted successfully |
| `zc.mobile.reportembed.loadmorerecords` | Load more records |
| `zc.mobile.export.selectedrecords` | Export selected records |
| `zc.mobile.kanbanreport.updaterecordfailledondrag` | Update record failed |
| `zc.mobile.offline.download` | You are about to download all {0} records of this report |
| `zc.mobile.offline.download.singular` | You are about to download 1 record of this report |
| `zc.mobile.offline.download.confirmmsg` | You are about to download {0} records. Are you sure you want to save this report? |
| `zc.mobile.offline.download.confirmmsg.singular` | You are about to download 1 record. Are you sure you want to save this report? |
| `zc.mobile.offline.prepare` | Preparing to download 1 record |
| `zc.mobile.offline.prepare.plural` | Preparing to download {0} records |
| `zc.mobile.offline.downloading` | {0} of {1} records |
| `zc.mobile.bulkaction.recordsel` | 1 record selected |
| `zc.mobile.bulkaction.recordssel` | {0} records selected |

Singular/plural pairs are separate keys (`deleteselrecconf` vs `deleteselrecsconf`,
`prepare` vs `prepare.plural`): override both, or the untouched one still shows
Creator's default alongside your custom text. `zc.mobile.*` keys affect the mobile
apps only; the `zc.viewlive.*` / `zc.viewedit.*` / `zc.alertmsg.*` keys affect the
web live view.

---

## Panel Presets

Presets define reusable configuration sets for page panels.

### Syntax

```
Presets {
    <presetName> {
        <key> = <value>
        <key> = <value>
    }

    <anotherPreset> {
        <key> = <value>
    }
}
```

Each preset is identified by a link name and contains a set of key-value attributes.

### Real-World Example

```
Presets
{
    Preset_For_Sum
    {
        displayname = "Preset For Sum"
        value = All_Fields_Form.sum(Number)
    }
}
```

Write the keyword capitalised as `Presets` -- that is the form Creator's own export uses.

### File placement

The whole block lives in ONE file at `library/presets/presets.ds`, holding the
`Presets { }` wrapper and every entry. Contextual messages differ: they split
one file per form under `common/contextual-messages/<FormName>.ds`, each holding
the bare form entry without the `contextual_messages { }` wrapper.
