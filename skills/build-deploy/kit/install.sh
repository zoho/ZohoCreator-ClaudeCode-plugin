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
# So this records the path in one well-known place. After that the host's own variable
# is a convenience rather than a dependency.
#
#   ./install.sh                 record the path, then check the CLI runs
#
# The `zohocreator` CLI is not in the kit and is not linked from here: the user installs
# it with `npm install -g @zoho-corp/zohocreator`, and npm puts it on PATH.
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

for arg in "$@"; do
    case $arg in
        # Accepted for callers of an older install.sh, which linked the CLI; nothing is linked now.
        --no-symlink) ;;
        -h | --help)
            sed -n '3,22p' "$src" | sed 's/^# \{0,1\}//'
            exit 0
            ;;
        *)
            echo "install.sh: unknown option: $arg" >&2
            exit 2
            ;;
    esac
done

# --- the bundle's wrapper ------------------------------------------------------
#
# The wrapper is what starts the CLI for this bundle. Each host puts it somewhere
# different, and this file is copied verbatim into every bundle, so it cannot know
# where: BUNDLE.json, at the bundle root, records the path, filled in by the build from
# the same host.json entry that places the file.
WRAPPER=
dir=$KIT
while [ "$dir" != / ]; do
    if [ -f "$dir/BUNDLE.json" ]; then
        rel=$(sed -n 's/.*"wrapper": *"\([^"]*\)".*/\1/p' "$dir/BUNDLE.json" 2>/dev/null | head -1)
        if [ -n "$rel" ] && [ -x "$dir/$rel" ]; then
            WRAPPER=$dir/$rel
        fi
        break
    fi
    dir=$(dirname -- "$dir")
done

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

# --- 2. the path to hand back -----------------------------------------------
#
# Printed on its own, unadorned, because this is the line a user copies when an
# agent asks where the bundle is.

echo
echo "if anything asks where the bundle is, this is the answer:"
echo
echo "  $KIT"
echo

# --- 3. prove the CLI actually runs -----------------------------------------
#
# Recording the path and being usable are different things. `--version` through the
# wrapper proves the CLI is installed and Node is present; when the CLI is missing the
# wrapper says how to install it. Its exit code carries out, so a script can tell.

if [ -z "$WRAPPER" ]; then
    echo "  note: no wrapper found for this kit, so the CLI was not checked."
    exit 0
fi

echo "checking the CLI..."
echo
exec "$WRAPPER" --version
