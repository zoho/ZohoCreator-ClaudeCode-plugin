# Zoho Creator for Claude Code

This is the official Zoho Creator plugin for Claude Code, currently in beta. Describe the app you want, and
Claude builds it as **Deluge Script (DS)** files — forms, reports, pages, workflows,
permissions — and deploys it to your [Zoho Creator](https://creator.zoho.com/) account.

What comes with it:

- Three skills: build and deploy an app, write help docs for an app, and make a
  walkthrough video of an app.
- Everything those skills need, inside the plugin: the full DS documentation, the Deluge compiler and the `zohocreator` CLI.

Version 0.1.0-beta1 built on 2026-12-01

## Requirements

| Needs | Used for |
|---|---|
| **Node.js 26.12.1+** | the `zohocreator` CLI — everything runs through it |
| **Java 25+** | the Deluge compiler. Without Java 25 or later, the first compile downloads a JRE (~54 MB) |

Ask Claude to run `zohocreator --version` to see whether Node is in place; the
Java check happens on the first compile.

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
Creator app for purchase orders with an approval workflow", or "add a report to this
app". The skill does the rest — it reads the bundled documentation before writing, and
compiles what it produces.

| Command | What it does |
|---|---|
| `/zoho-creator:build-deploy` | build an app from your description, or import an existing one to edit, then deploy it to your Zoho Creator account |
| `/zoho-creator:app-demo-video` | make a walkthrough video of any app in your account |
| `/zoho-creator:app-user-guide` | write ready-to-share help docs for any app in your account |

**Drive the CLI directly** — ask Claude for `zohocreator list-apps` or
`zohocreator import-app my_app --out ./src`. It runs the bundle's own copy,
`scripts/zohocreator`, by its full path.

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
    ├── docs/           the full DS documentation, read from disk
    ├── resources/      the ZCS component library
    ├── lib/            the Deluge compiler and its jars
    └── cli/            the zohocreator CLI — compile, pack, components, account
scripts/zohocreator        the wrapper Claude runs that CLI through (by full path)
hooks/                  asks you before create-app, update-app, import-app and list-apps
BUNDLE.json             version, commit, and a checksum per file
```

Everything is local. The agent reads the documentation off disk rather than over the
network, so it works offline and cannot silently degrade when a server is unreachable.

## If something looks wrong

Ask Claude to run:

```
zohocreator --version
```

Claude runs the plugin's own copy of the CLI. Typing `zohocreator` in your own terminal does
not work, because the plugin does not add it to your PATH.

If that prints a version, the bundle is installed ,and Node works, so the problem is in
the app rather than the install. `BUNDLE.json` at the bundle root records which build
this is — version, commit, and date — which is what to quote when reporting a problem.
