# Permissions -- DS Reference

> Entry point for profiles, roles, and sharing rules. Read the detail pages for full syntax.

## Profiles

Profiles control what a user can **do** -- CRUD, field-level, report-level, and page access. They are flat, independent blocks. Custom profiles (`Predefined:false`) carry a `ModulePermissions` block; the syntax covers profile types, permission flags, `enabled` values, `allFieldsVisible`, FieldPermissions, ReportPermissions, page permissions, and portal profiles.

**MUST ReadDoc before writing profile permissions**: [profiles](profiles.md)

## Roles

Roles define a hierarchy that controls **data visibility** (whose records a user can see). Parent roles see data owned by child roles. The syntax covers the hierarchy structure, `share data with peers`, nesting rules, and examples.

**MUST ReadDoc before writing roles**: [roles](roles.md)

### Roles vs Profiles

| | Profiles | Roles |
|---|---|---|
| Controls | What a user can **do** (CRUD, field access) | What data a user can **see** |
| Structure | Flat (independent) | Tree (parent inherits child data) |
| Scope | Form, report, field level | Record ownership level |
