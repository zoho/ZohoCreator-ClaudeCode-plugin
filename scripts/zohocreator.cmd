@echo off
rem
rem zohocreator.cmd -- the Windows half of the bundle's entry point to the CLI.
rem
rem The sibling `zohocreator` is a POSIX shell script, which Windows cannot execute: it
rem has no extension, so the OS offers to open it in an editor instead of running it.
rem PATHEXT makes `.cmd` the file Windows picks when the agent types `zohocreator`, so
rem this has to exist for the plugin to work there at all.
rem
rem It mirrors the sh wrapper exactly, and for the same reason: this is the one place
rem that can set the per-host token-store namespace, so a login here never satisfies
rem another host. The per-host path is substituted from the same host.json value the
rem sh version uses -- the build derives this file's form from it, so there is nothing
rem extra to keep in step.
rem
setlocal EnableDelayedExpansion

set "HERE=%~dp0"
if "%HERE:~-1%"=="\" set "HERE=%HERE:~0,-1%"

rem The one per-host line. ROOT is the bundle root, where BUNDLE.json sits. Derived by
rem the build from WRAPPER_ROOT.
set "ROOT=%HERE%\.."

rem The CLI is not in the bundle: it is the zohocreator the user installed from npm,
rem the first one in the folders of PATH that is not this file. Only an absolute folder
rem counts, as the CLI does for the programs it runs: any other entry means the working
rem folder, which is the project. No label is used: this file has LF line endings, and
rem cmd can miss a label in such a file.
set "SELF=%~f0"
set "REAL="
for %%D in ("%PATH:;=" "%") do if not defined REAL (
    set "FOLDER=%%~D"
    set "ABSOLUTE="
    if defined FOLDER (
        if "!FOLDER:~1,2!"==":\" set "ABSOLUTE=1"
        if "!FOLDER:~0,2!"=="\\" set "ABSOLUTE=1"
        if "!FOLDER:~-1!"=="\" set "FOLDER=!FOLDER:~0,-1!"
    )
    if defined ABSOLUTE for %%E in (.com .exe .bat .cmd) do if not defined REAL if exist "!FOLDER!\zohocreator%%E" if not exist "!FOLDER!\zohocreator%%E\" if /i not "!FOLDER!\zohocreator%%E"=="!SELF!" set "REAL=!FOLDER!\zohocreator%%E"
)
if not defined REAL (
    >&2 echo zohocreator is not installed.
    >&2 echo   Install it with: npm install -g @zoho-corp/zohocreator
    exit /b 3
)

rem Read one string field out of BUNDLE.json. Not a JSON parser -- adequate here for
rem the same reason it is in the sh wrapper: each field appears exactly once, and a
rem miss yields an empty string, which every caller treats as "not set".
set "MANIFEST=%ROOT%\BUNDLE.json"

if not defined ZCREATOR_STORE_NAMESPACE (
    set "HOSTID="
    for /f "usebackq tokens=2 delims=:, " %%A in (`findstr /c:"\"host\"" "%MANIFEST%" 2^>nul`) do (
        if not defined HOSTID set "HOSTID=%%~A"
    )
    if not defined HOSTID set "HOSTID=plugin"
    rem Same shape as the extension's 'vscode-creator-ai-studio', so every host reads
    rem as one family. With no BUNDLE.json -- a source checkout -- still isolate:
    rem falling back to the shared store would silently share credentials.
    set "ZCREATOR_STORE_NAMESPACE=!HOSTID!-creator-ai-studio"
)

rem The `Agent-Type` header every Creator API call carries, so the backend can tell
rem which AI host issued a request. Mapped from the same host id as the namespace
rem above, not from displayName -- displayName is a login-page label, this is a wire
rem value the backend parses. A host with no mapping below sends no header at all
rem rather than guessing at a name the backend doesn't expect.
if not defined ZCREATOR_AGENT_TYPE (
    set "AGENTHOST="
    for /f "usebackq tokens=2 delims=:, " %%A in (`findstr /c:"\"host\"" "%MANIFEST%" 2^>nul`) do (
        if not defined AGENTHOST set "AGENTHOST=%%~A"
    )
    if "!AGENTHOST!"=="claude"  set "ZCREATOR_AGENT_TYPE=ClaudeCode-ZohoCreatorPlugin"
    if "!AGENTHOST!"=="codex"   set "ZCREATOR_AGENT_TYPE=Codex-ZohoCreatorPlugin"
    if "!AGENTHOST!"=="copilot" set "ZCREATOR_AGENT_TYPE=Copilot-ZohoCreatorPlugin"
    if "!AGENTHOST!"=="cursor"  set "ZCREATOR_AGENT_TYPE=Cursor-ZohoCreatorPlugin"
    if "!AGENTHOST!"=="devin"   set "ZCREATOR_AGENT_TYPE=Devin-ZohoCreatorPlugin"
)

rem The login landing page shows a button: this name on it, that URL behind it.
if not defined ZCREATOR_HOST_LABEL (
    for /f "usebackq tokens=2 delims=:," %%A in (`findstr /c:"\"displayName\"" "%MANIFEST%" 2^>nul`) do (
        if not defined ZCREATOR_HOST_LABEL set "ZCREATOR_HOST_LABEL=%%~A"
    )
)
if not defined ZCREATOR_RETURN_URL (
    for /f "usebackq tokens=1,* delims=:" %%A in (`findstr /c:"\"returnUrl\"" "%MANIFEST%" 2^>nul`) do (
        set "RAW=%%B"
    )
    if defined RAW (
        set "RAW=!RAW: =!"
        set "RAW=!RAW:"=!"
        set "RAW=!RAW:,=!"
        if not "!RAW!"=="null" set "ZCREATOR_RETURN_URL=!RAW!"
    )
)

rem No `exec` in batch: run the CLI and pass its exit code straight back, so callers see
rem the CLI's own status rather than the wrapper's. Not through `call`, which would
rem read the arguments a second time and change a percent sign or a caret in them.
"%REAL%" %*
exit /b %ERRORLEVEL%
