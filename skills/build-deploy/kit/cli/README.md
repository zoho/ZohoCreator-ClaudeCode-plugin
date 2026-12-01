# zohocreator

Command-line interface for Zoho Creator applications. Pack and split Definition
Script (DS) apps locally, and download or upload them from a Creator account.

Zero runtime dependencies, single file, Node 26.12.1+.

## Install

```
npm install -g zohocreator
zohocreator --version
```

Shell completion:

```
zohocreator completion zsh  > "${fpath[1]}/_zohocreator"
zohocreator completion bash > /usr/local/etc/bash_completion.d/zohocreator
zohocreator completion fish > ~/.config/fish/completions/zohocreator.fish
```

## Local commands (no account needed)

A Creator app is a tree of small `.ds` fragments — one file per form, report,
workflow, page. The Creator import API accepts a single packed file. These two
commands convert between the two shapes:

```
zohocreator pack  ./MyApp                # -> ./MyApp/MyApp.ds
zohocreator split ./MyApp/MyApp.ds       # -> ./MyApp/  (fragment tree)
```

`pack` warns about content it had to drop, which is the failure mode worth
knowing about: a page whose definition sits at `Pages/Foo/Foo.ds` instead of
`Pages/Foo.ds` is not a page as far as the packer is concerned, and its panels
and charts silently never reach the server. Read the warnings.

## Connecting an account

Just log in — `login` works out everything else (auth server, Creator host,
OAuth client) for you:

```
$ zohocreator login
```

Zoho's accounts server redirects you to your own data centre based on your
email, so there is nothing to choose and nothing to type. The answers are saved
as a profile, and earlier answers come back as prefilled defaults.

`--dc <name>` names the environment explicitly (with `--resource-server`,
`--account`, `--client-id` as needed), and `--profile <name>` reuses a stored
profile untouched. Non-interactive contexts (CI) must use one of those.

For an environment the presets don't cover (a different accounts server, a
custom OAuth client), `zohocreator profile add` still takes everything explicitly:

```
zohocreator profile add prod \
    --accounts-url https://accounts.zoho.com \
    --base-url     https://creator.zoho.com \
    --account      your_account \
    --client-id    1000.XXXXXXXX
```

Every accounts and Creator URL, whether from a profile, a flag or an
environment variable, must be one of Zoho's production data-centre hosts
(`accounts.zoho.com`, `creator.zoho.eu`, …) over https on the default port.
Anything else is refused with exit code 3 before a token is read or sent.
During `login`, the accounts server that Zoho reports in the sign-in redirect
is checked the same way before the code exchange; a refusal there exits with
code 4, like any other failed sign-in. `logout` still clears local tokens for
a refused profile, but skips the server-side revoke.

This rule applies to customer builds. Internal builds (`--internal`) accept
any host, so local and development servers keep working.

`login` then uses the OAuth **authorization-code grant with a loopback
redirect** — the same shape as `catalyst login`: it prints an accounts URL,
opens your browser, and waits on the first free loopback port of `27979`,
`27980`, `27981` (pin one with `--callback-port`; the URI must be registered on
the OAuth client) for the redirect carrying the code. The port is held for the
whole sign-in, so the list is what lets a second login start while an abandoned
one is still waiting out its timeout. The OAuth client is public and uses PKCE, so
the code exchange and later token refreshes need no client secret.

Credentials go to the OS credential store (macOS Keychain, Windows DPAPI, Linux
Secret Service), falling back to an obfuscated 0600 file (login warns when it does); see
`ZCREATOR_TOKEN_STORE` below. `zohocreator status` always reports which. Nothing
sensitive is ever printed, passed as a command-line argument, or written to the
config file.

## Working with applications

```
zohocreator list-apps                    # link names + display names
zohocreator import-app my_app --out ~/src  # export, then split into fragments
zohocreator create-app ./MyApp           # create a NEW app from the app folder
zohocreator update-app  ./MyApp --only components/Orders/form/Orders.ds
                                      # update an EXISTING app with the changed files
```

`import-app` writes the fragment tree into the app folder; it does not keep the packed
file. `update-app` takes that app folder, not a packed file. `--only` lists the changed
files, separated by commas or line breaks, and `zohocreator changes ./MyApp` prints
them one per line, ready to pass as they are.

## Profiles

A profile bundles an accounts server, Creator host, account name, and OAuth
client, which is useful when you work with more than one account or data centre:

```
zohocreator profile list                 # * marks the current one
zohocreator profile use prod
zohocreator create-app ./MyApp --profile prod # one-off override
```

## Scripting

Every command accepts `--json` and writes a single JSON object to stdout;
progress and warnings go to stderr, so `zohocreator list-apps --json | jq` is safe.

Exit codes are stable:

| Code | Meaning | What to do |
|---|---|---|
| 0 | success | — |
| 1 | the app or DS content was rejected | fix the DS and retry |
| 2 | bad invocation | fix the command |
| 3 | missing or incomplete configuration | `zohocreator profile add …` |
| 4 | not logged in, or the session expired | `zohocreator login` |
| 5 | network failure or server 5xx | retry |

The distinction that matters for automation is 1 versus 4: one means your
application is wrong, the other means your session is. Never retry a 1 blindly.

## Environment variables

| Variable | Effect |
|---|---|
| `ZCREATOR_HOME` | config directory (default `~/.zcreator`) |
| `ZCREATOR_ACCOUNTS_URL`, `ZCREATOR_BASE_URL`, `ZCREATOR_ACCOUNT`, `ZCREATOR_CLIENT_ID` | override the active profile, for CI |
| `ZCREATOR_TOKEN_STORE` | force a token-store tier: `file` (plaintext 0600, for CI/headless), `encrypted` (obfuscated 0600 file), or `native` (OS store: macOS Keychain / Windows DPAPI / Linux Secret Service). Default auto-selects the native store, falling back to `encrypted` — never plaintext |
| `ZCREATOR_NO_BROWSER=1` | print the login URL without opening a browser |

## Notes on uploads

If your account requires an activation key for uploads, set it on the profile
with `zohocreator profile add … --activation-key KEY`, or for a single run with
`ZCREATOR_ACTIVATION_KEY`.

A successful import returns code `3000`. Code `3200` means the import engine
rejected the content — `zohocreator` prints the engine's log and exits 1. That is a
content problem, not an authentication or transport one.
