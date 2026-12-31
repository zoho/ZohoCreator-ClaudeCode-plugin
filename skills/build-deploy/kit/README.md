# The kit

What a Zoho Creator agent bundle carries for the agent: the DS documentation, and a
script that records where the kit is.

The `zohocreator` CLI is not in the kit. The user installs it once, and the bundle's
wrapper runs it:

```
npm install -g @zoho-corp/zohocreator
```

The CLI documents its own commands: `zohocreator --help`.

## `./install.sh`

Records this kit's path in `~/.zcreator/kit` (or in `ZCREATOR_HOME`), so no session has
to search for it, then checks the CLI by running the bundle's wrapper with `--version`.

```
./install.sh
```

Optional on a host that gives the agent the bundle's path. Safe to re-run. When the CLI
is not installed it exits `3` and names the install command.

`CREATOR_KIT` appears in some host instructions as one of several ways for an *agent* to
locate the kit; nothing in the kit reads it.

## What is in this kit

```
kit/
├── install.sh          records the kit path, checks the CLI
└── docs/               the DS documentation
```
