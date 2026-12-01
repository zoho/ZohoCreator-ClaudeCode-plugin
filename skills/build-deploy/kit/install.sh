#!/bin/sh
#
# install.sh -- run once, so nothing ever has to search for this kit again.
#
# Finding the kit is the most fragile part of a bundle. Each AI host puts it
# somewhere different, and the variable that is supposed to point at it is
# undocumented and sometimes unset. When that lookup fails the agent does not
# stop -- it quietly builds an app with no compiling and no documentation, which
# is the worst outcome available.
#
# So this records the path in one well-known place and, where it can, puts the
# `zohocreator` CLI on PATH. After that the host's own variable is a convenience rather than a
# dependency.
#
#   ./install.sh                 record the path, link the CLI, then check it runs
#   ./install.sh --no-symlink    record the path only, do not touch ~/.local/bin
#
# Engine-owned and identical in every bundle: the thing it records differs per
# host, the recording does not. Every host targeted so far installs into a
# directory the agent can be told about, so this is a convenience rather than the
# only route -- but a host that cannot be told one would depend on it.
#
# POSIX sh, no dependencies.

set -e

# --- locate the kit ($0 may be a symlink) ------------------------------------

src=$0
while [ -L "$src" ]; do
    dir=$(CDPATH= cd -- "$(dirname -- "$src")" && pwd)
    src=$(readlink "$src")
    case $src in
        /*) ;;
        *) src=$dir/$src ;;
    esac
done
KIT=$(CDPATH= cd -- "$(dirname -- "$src")" && pwd)

# --- arguments ---------------------------------------------------------------

no_symlink=0
for arg in "$@"; do
    case $arg in
        --no-symlink) no_symlink=1 ;;
        -h | --help)
            sed -n '3,21p' "$src" | sed 's/^# \{0,1\}//'
            exit 0
            ;;
        *)
            echo "install.sh: unknown option: $arg" >&2
            exit 2
            ;;
    esac
done

CLI=$KIT/cli/bin/zcreator.js
[ -f "$CLI" ] || {
    echo "install.sh: no cli/bin/zcreator.js under this script -- is $KIT really a kit?" >&2
    exit 2
}

# --- what to put on PATH -----------------------------------------------------
#
# The CLI runs fine when called directly, but some hosts wrap it in a `bin/` shim that
# also sets the per-host token-store namespace. Linking the shim instead means a login
# made by hand in a terminal and one made by the agent land in the SAME store -- link
# the bare CLI and the two would each need their own login.
#
# The bundle root is the directory holding BUNDLE.json, so look for the wrapper only
# there: any other `zohocreator` on the way up belongs to something else.
#
# Each host has its own convention for where an executable belongs -- `bin/` for Claude
# Code, `scripts/` for Cursor and Codex, inside the skill directory for Copilot. This
# file is engine-owned and copied verbatim into every bundle, so it cannot know which.
#
# So it does not guess: BUNDLE.json records the path, and the build fills it in from the
# same host.json entry that places the file. An earlier version tried `bin/` then
# `scripts/` -- correct for every host until Copilot, whose wrapper is in neither. It
# then fell through to the bare CLI and symlinked THAT, silently losing the isolation
# this whole block exists to preserve. A guessed path is wrong on the next host; a
# recorded one is not.
LINK=$CLI
dir=$KIT
while [ "$dir" != / ]; do
    if [ -f "$dir/BUNDLE.json" ]; then
        rel=$(sed -n 's/.*"wrapper": *"\([^"]*\)".*/\1/p' "$dir/BUNDLE.json" 2>/dev/null | head -1)
        # No `wrapper` key means a bundle built before this was recorded. Fall back to
        # the two old guesses rather than silently linking the bare CLI.
        if [ -n "$rel" ] && [ -x "$dir/$rel" ]; then
            LINK=$dir/$rel
        else
            for w in "$dir/bin/zohocreator" "$dir/scripts/zohocreator"; do
                [ -x "$w" ] && { LINK=$w; break; }
            done
        fi
        break
    fi
    dir=$(dirname -- "$dir")
done

# The bare CLI works, but a login made through it lands in the shared store. Say so
# rather than reporting a symlink that quietly does the wrong thing.
case $LINK in
    *"/cli/bin/zcreator.js")
        echo "install.sh: warning -- no wrapper found in $dir, linking the CLI directly." >&2
        echo "  A Creator login made through that link is NOT isolated to this host." >&2
        ;;
esac

echo "Zoho Creator agent bundle"
echo "  kit  $KIT"
echo

# --- 1. record the path ------------------------------------------------------
#
# ~/.zcreator is where the zohocreator CLI already keeps config.json and tokens.json
# (see src/core/profiles.ts), and it honours ZCREATOR_HOME. Reusing that means one
# directory for everything, not a second one invented here.

ZC_HOME=${ZCREATOR_HOME:-$HOME/.zcreator}
mkdir -p "$ZC_HOME"
printf '%s\n' "$KIT" > "$ZC_HOME/kit"
echo "recorded"
echo "  $ZC_HOME/kit"

# --- 2. put the CLI on PATH where possible -----------------------------------

BIN=$HOME/.local/bin
if [ "$no_symlink" -eq 1 ]; then
    echo
    echo "skipped the PATH link (--no-symlink)"
else
    mkdir -p "$BIN" 2>/dev/null || true
    if [ -d "$BIN" ] && [ -w "$BIN" ]; then
        # -f so re-running after an update repoints an existing link instead of
        # failing. Both targets resolve their own location through the symlink, so
        # being invoked this way is fine.
        ln -sf "$LINK" "$BIN/zohocreator"
        echo
        echo "linked"
        echo "  $BIN/zohocreator -> $LINK"
        # A link in a directory that is not on PATH looks like success and is not,
        # so say so rather than leaving it to be discovered.
        case ":$PATH:" in
            *":$BIN:"*) ;;
            *)
                echo
                echo "  note: $BIN is not on your PATH, so a bare \`zohocreator\` will not"
                echo "        resolve yet. Add it to your shell profile:"
                echo "          export PATH=\"\$HOME/.local/bin:\$PATH\""
                ;;
        esac
    else
        echo
        echo "  note: could not write to $BIN, so \`zohocreator\` was not linked."
        echo "        The recorded path above is enough; use the full path, or link it"
        echo "        yourself somewhere on your PATH:"
        echo "          ln -s \"$LINK\" /usr/local/bin/zohocreator"
    fi
fi

# --- 3. the path to hand back -----------------------------------------------
#
# Printed on its own, unadorned, because this is the line a user copies when an
# agent asks where the bundle is.

echo
echo "if anything asks where the bundle is, this is the answer:"
echo
echo "  $KIT"
echo

# --- 4. prove the CLI actually runs -----------------------------------------
#
# Installing and being usable are different things. `--version` is a smaller check
# than the old `doctor` -- it proves the binary starts and Node is present, but says
# nothing about the jars or the docs. Its exit code carries out, so a script can tell.

echo "checking the CLI..."
echo
exec "$CLI" --version
