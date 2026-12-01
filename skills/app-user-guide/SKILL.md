---
name: app-user-guide
description: Create interactive, ready-to-share HTML help guides for apps in your connected Zoho Creator account. Generate separate guides for each user permission profile, illustrated with real screenshots from the live app. Create user guides, feature explanations, onboarding and training material, or update existing guides when the app changes or add screenshots to them.
---

# Creator guide pages

- **Source:** read the app's DS files (forms, reports, workflows, profiles, pages, menu, `common/app-settings.ds`); every claim must trace to them or the live app, practice tools copy the real workflow logic and messages, and say what the app doesn't do or what is currently blocked.
- **Profiles:** write one guide per user profile (`Users_Permissions`, plus `Customer_Portal` if there is a portal), skip `Administrator` and `Developer` profiles, write a single guide if only default profiles exist, and cover only what each profile's `ModulePermissions` allow.
- **Ask once:** confirm the list of profiles and whether to use real screenshots (which may need sample data in the live app), then build.
- **Screenshots:** follow `../shared/capture-screens.md` first, choose zoom regions that leave out menu items or buttons the guide's profile can't use, or name them in the caption.
- **Build:** write each guide as one standalone HTML file in the project's `docs/` folder, with `<!doctype html>`, charset and viewport metas, and every screenshot embedded as a base64 `data:` URI; run `node --check` on its script and confirm no `src="shots/` reference is left.
- **Hand-over:** give the file paths with each guide's profile.
