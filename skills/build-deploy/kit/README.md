# The kit

Everything a Zoho Creator agent bundle carries: the `zohocreator` CLI, the Deluge
language server, the documentation, and the ZCS component library.

One command drives all of it:

```
cli/bin/zcreator.js --version
```

If that prints a version, the kit works. It is directly executable, so it needs no
`node` prefix — and while the bundle is installed in an AI host, plain `zohocreator`
resolves too.

## What you can do with it

| Command | What it does |
|---|---|
| `zohocreator diagnostics <path>` | validate a DS app |
| `zohocreator pack <app-dir>` | combine a DS app into one uploadable file |
| `zohocreator components <args…>` | look up ZCS UI components |
| `zohocreator split <file>.ds` | explode a packed file back into fragments |
| `zohocreator login` / `list-apps` / `import-app` / `create-app` / `update-app` | talk to a live Creator account (`create-app` creates an app, `update-app` changes one) |
| `./install.sh` | record this kit's path so nothing has to find it again |

`zohocreator --help` prints the full list. `cli/README.md` documents it properly.

## What each one needs

| Command | Needs |
|---|---|
| `diagnostics` | **Node 26.12.1+**, and **Java 25** (found on PATH or downloaded) |
| everything else | **Node 26.12.1+** |
| `install.sh` | nothing |

`diagnostics` uses a system `java` when one reports 25 or newer, and downloads a JRE
into `~/.zcreator/jre` only when it has to. `JAVA_BIN` names one directly.

Nothing in the kit needs Python. Compiling and component lookup used to; each moved
into the CLI so the extension and the bundle share one implementation.

## The main commands in detail

### `zohocreator diagnostics <path>`

Validates a DS app and reports diagnostics.

```
zohocreator diagnostics /abs/path/to/app/components
```

Exit `0` means clean, `1` means the app has errors. Both are normal results — treat a
non-zero exit as "there is something to fix", not as a tool failure.

To send only the changed sections in an update, `zohocreator changes <app-dir>` lists what
changed since the last import-app or create-app.

**The first run on a machine without Java downloads a JRE** (~54 MB). That takes a
while and must not be interrupted. Later runs reuse it. Point `CREATOR_DS_JDK_DIR` at
an existing install to skip the download.

### `zohocreator pack <app-dir>`

Combines the many fragment files of an app into one `.ds` file, which is what you
upload. Writes `<app-dir>/<app-folder-name>.ds`.

Pack after `diagnostics` is clean. The fragment files stay the source of truth —
never hand-edit a packed file.

### `zohocreator components <args…>`

Looks up components in the ZCS UI library.

```
zohocreator components list [substring]
zohocreator components categories
zohocreator components get <id>
zohocreator components get <id> --out <dir>
```

Some components are large — `zcs-global` alone is ~166 KB of CSS. `get` caps what it
prints and tells you to use `--out <dir>`, which writes the files to disk instead.

### `./install.sh`

Records this kit's path in `~/.zcreator/kit` and links the CLI into `~/.local/bin`,
so `zohocreator` works from any terminal.

```
./install.sh                 # record the path, link the CLI, then check it runs
./install.sh --no-symlink    # record the path only
```

Optional. The bundle works without it — the agent is given an absolute path. Run it
if *you* want to use these commands yourself.

Safe to re-run: it repoints an existing link rather than failing, which is how you
update the link after rebuilding a bundle.

## Environment variables

All optional. Set one only when the default does not work.

| Variable | Affects | Effect |
|---|---|---|
| `JAVA_BIN` | `diagnostics` | path to the `java` binary, if it is not on `PATH` |
| `CREATOR_DS_JDK_DIR` | `diagnostics` | reuse an existing JRE instead of downloading one |
| `CREATOR_DS_JARS` | `diagnostics` | an alternative jar directory |
| `ZCS_COMPONENTS` | `components` | an alternative `components.json` |
| `ZCS_MAX_INLINE` | `components` | raise the size cap on `get`, default 20 KB |
| `ZCREATOR_HOME` | `install.sh` | config directory, default `~/.zcreator` |

The CLI does not need a variable to find the rest of the kit — it resolves its own
location. `CREATOR_KIT` appears in some host instructions as one of several ways for
an *agent* to locate the kit in the first place; the CLI itself never reads it.

## Exit codes

| Code | Meaning |
|---|---|
| `0` | success |
| `1` | the app has errors — a real result, not a failure |
| `2` | usage error, or a bad argument |
| `3` | setup problem: a runtime or a payload piece is missing |
| `4` | not logged in, or the session expired |
| `5` | network failure |

## What is in this kit

```
kit/
├── install.sh          records the kit path, links the CLI
├── docs/               the DS documentation
├── lib/
│   └── jars/                 the Deluge language server (Deluge built-ins packed inside)
├── cli/
│   ├── bin/zcreator.js       the zohocreator CLI
│   └── README.md             its documentation
└── resources/
    └── components.json       the ZCS component library
```
