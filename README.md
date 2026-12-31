# Zoho Creator for Claude Code

This is the official Zoho Creator plugin for Claude Code. Describe the app you want, and
Claude builds it as **Deluge Script (DS)** files — forms, reports, pages, workflows,
permissions — and deploys it to your [Zoho Creator](https://creator.zoho.com/) account.

What comes with it:

- Three skills: build and deploy an app, write help docs for an app, and make a
  walkthrough video of an app.
- The full DS documentation, inside the plugin. Everything else runs through the `zohocreator` CLI, which you install once from npm.

Version 0.1.0-beta1 built on 2026-12-31

## Requirements

| Needs | Used for |
|---|---|
| **Node.js 26.12.1+** | the `zohocreator` CLI runs on it |
| **The `zohocreator` CLI** | everything runs through it. Install it once: `npm install -g @zoho-corp/zohocreator` |
| **Java** | compiling. The CLI downloads it on the first compile when your machine has none it can use |

Ask Claude to run `zohocreator --version` to see whether the CLI and Node are in place.

## Install

Add the plugin from the plugin directory in Claude:

1. In the Claude desktop app or on claude.ai, open **Customize > Plugins**.
2. Under **Discover**, select **Zoho Creator**.
3. Select **Add**.

**Claude Code in a terminal** needs no separate install. The plugin is saved to your
Claude account, so it arrives the next time you start Claude Code signed in to the same
account; run `/reload-plugins` to load it at once. It is listed in `/plugin` as
`zoho-creator@synced`.

## Using it

**Just describe what you want.** Type `/zoho-creator` in Claude's chat (recommended),
pick one of the commands Claude suggests, and add your request after it: "Build a
Creator app for purchase orders with an approval workflow", "add a report to this
app", or "import my Leave Tracker app and fix its approval workflow". The skill does the
rest — it reads the bundled documentation before writing, and compiles what it produces.

| Command | What it does |
|---|---|
| `/zoho-creator:build-deploy` | build an app from your description, or import an existing one to edit, then deploy it to your Zoho Creator account |
| `/zoho-creator:app-demo-video` | make a walkthrough video of any app in your account |
| `/zoho-creator:app-user-guide` | write ready-to-share help docs for any app in your account |

**Drive the CLI directly** — ask Claude for `zohocreator list-apps` or
`zohocreator import-app my_app --out ./src`. It runs the installed CLI through the
plugin's wrapper, `scripts/zohocreator`, by its full path.

`create-app`, `update-app`, `import-app`, and `list-apps` reach your live Zoho Creator account, so
a hook makes Claude ask you first, in every permission mode. It is a safety check, not
a guarantee: it may miss a command written in an unusual way, and it does not run when
hooks are turned off in your settings. Everything else (`pack`, `split`, `login`,
`--version`, ...) follows the session's normal mode.

## What is in here

```
skills/app-user-guide/  user guide pages for a live app, one per user profile
skills/app-demo-video/  a short walkthrough video of a live app (claude.ai Motion)
skills/shared/          capture-screens.md: screenshots, sample data, privacy crop
skills/build-deploy/
├── SKILL.md            the instructions the agent follows
└── kit/
    ├── install.sh      records this bundle's location
    └── docs/           the full DS documentation, read from disk
scripts/zohocreator        the wrapper Claude runs the installed CLI through (by full path)
hooks/                  asks you before create-app, update-app, import-app and list-apps
BUNDLE.json             version, commit, and a checksum per file
```

The documentation is local. The agent reads it off disk rather than over the network,
so it works offline and cannot silently degrade when a server is unreachable.

## If something looks wrong

Ask Claude to run:

```
zohocreator --version
```

Claude runs the CLI through the plugin's wrapper, which keeps the plugin's Creator login
separate. Typing `zohocreator` in your own terminal runs the same CLI with its own login.

If it says `zohocreator is not installed`, run `npm install -g @zoho-corp/zohocreator`.
If that prints a version, the CLI is installed and Node works, so the problem is in
the app rather than the install. `BUNDLE.json` at the bundle root records which build
this is — version, commit, and date — which is what to quote when reporting a problem.
