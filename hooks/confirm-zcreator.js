#!/usr/bin/env node
/**
 * PreToolUse hook: force a confirmation prompt before `zohocreator create-app`,
 * `update-app`, `import-app` or `list-apps` run — even when the session's permission
 * mode would otherwise auto-accept Bash commands. Those four push to, pull
 * from, or enumerate a live Zoho Creator account; everything else the CLI does
 * (`pack`, `split`, `login`, `--version`, ...) is untouched and falls through
 * to the normal permission flow.
 *
 * Reads a PreToolUse hook payload from stdin and, on a match, prints a
 * `permissionDecision: "ask"` response that overrides the ambient mode.
 * A match needs zohocreator in command position: first word of a segment after any
 * `VAR=value`, `env`, `exec`, `time`, `timeout`, `sudo`-style wrapper or `node`, including
 * inside `sh -c '...'`, `( ... )`, `$( ... )` and `eval`, under a `cp`/`ln` alias, or held in a `$VAR`.
 * A sentence that merely mentions it (`echo "run zohocreator update-app"`) does not.
 * Anything else (wrong tool, no match, unparsable input) exits silently with
 * no opinion.
 */

'use strict'; // No I18N

const fs = require('fs'); // No I18N
const os = require('os'); // No I18N
const path = require('path'); // No I18N

const CREATE_COMMAND = 'create-app'; // No I18N
const UPDATE_COMMAND = 'update-app'; // No I18N
const IMPORT_COMMAND = 'import-app'; // No I18N
const LIST_APPS_COMMAND = 'list-apps'; // No I18N

const CONFIRM_MESSAGES = new Map([
  [CREATE_COMMAND, (account) => `This will create a new app in the Zoho Creator account '${account}'.`], // No I18N
  [UPDATE_COMMAND, (account, app) => `This will update the app '${app}' in the Zoho Creator account '${account}'.`], // No I18N
  [IMPORT_COMMAND, (account, app) => `This will import the app '${app}' from the Zoho Creator account '${account}'.`], // No I18N
  [LIST_APPS_COMMAND, (account) => `This will list the apps from your Zoho Creator account '${account}'.`] // No I18N
]);

const WRAPPERS = new Set(['env', 'exec', 'command', 'builtin', 'time', 'nohup', 'nice', 'sudo', 'xargs']); // No I18N
const SHELLS = new Set(['sh', 'bash', 'zsh', 'dash', 'ksh']); // No I18N
const TIMEOUT_FLAGS_WITH_VALUE = new Set(['-s', '--signal', '-k', '--kill-after']); // No I18N
const SEGMENT_SPLIT = /&&|\|\||\$\(|[;\n|()`]/;

function unquote(token) {
  return token.replace(/^["']|["']$/g, ''); // No I18N
}

function basename(token) {
  return unquote(token).split(/[\\/]/).pop();
}

function isAssignment(token) {
  return /^[A-Za-z_]\w*=/.test(token);
}

/** Tokens of a segment, keeping quoted strings whole. */
function tokens(segment) {
  return segment.match(/"[^"]*"|'[^']*'|\S+/g) || []; // No I18N
}

/** Every NAME=value in the command, so `$NAME` can be resolved wherever it is used. */
function assignments(command) {
  const vars = new Map();
  for (const m of command.matchAll(/(?:^|[\s;&|(])([A-Za-z_]\w*)=("[^"]*"|'[^']*'|[^\s;&|]*)/g)) vars.set(m[1], unquote(m[2])); // No I18N
  return vars;
}

/** Finds the zohocreator invocation in command position and the critical verb it runs. */
class CriticalCommandFinder {
  constructor(command) {
    this.command = command;
    this.vars = assignments(command);
    this.aliases = new Set();
  }

  resolve(token) {
    const m = /^["']?\$\{?([A-Za-z_]\w*)\}?["']?$/.exec(token); // No I18N
    return m && this.vars.has(m[1]) ? this.vars.get(m[1]) : unquote(token);
  }

  isCli(token) {
    const name = basename(this.resolve(token));
    return /^(zoho|z)creator(\.js|\.cmd)?$/i.test(name) || this.aliases.has(name);
  }

  /** Remembers a `cp` or `ln` that gives the CLI another name. */
  noteAlias(words) {
    if (words[0] !== 'cp' && words[0] !== 'ln') return; // No I18N
    const args = words.slice(1).filter((w) => !w.startsWith('-')); // No I18N
    if (args.length >= 2 && this.isCli(args[args.length - 2])) this.aliases.add(basename(args[args.length - 1]));
  }

  /** Index of the CLI token once leading assignments, wrappers and `node` are skipped, or -1. */
  invocationIndex(words) {
    let i = 0;
    while (i < words.length && (isAssignment(words[i]) || WRAPPERS.has(words[i]) || words[i].startsWith('-'))) { // No I18N
      i += words[i] === '-u' || words[i] === '-n' ? 2 : 1; // No I18N
    }
    if (words[i] === 'timeout') { // No I18N
      const next = i + 1 + this.timeoutArgs(words.slice(i + 1));
      const at = this.invocationIndex(words.slice(next));
      return at < 0 ? -1 : next + at;
    }
    if (words[i] === 'node') { // No I18N
      i++;
      while (i < words.length && words[i].startsWith('-')) i++; // No I18N
    }
    return i < words.length && this.isCli(words[i]) ? i : -1;
  }

  /** How many tokens after `timeout` are its own flags and duration. */
  timeoutArgs(rest) {
    let n = 0;
    while (n < rest.length && rest[n].startsWith('-')) n += TIMEOUT_FLAGS_WITH_VALUE.has(rest[n]) ? 2 : 1; // No I18N
    return n + 1;
  }

  /** The first critical verb among these tokens, stopping at a second CLI invocation. */
  verbIn(candidates) {
    for (const token of candidates) {
      if (this.isCli(token)) break;
      const word = this.resolve(token);
      if (CONFIRM_MESSAGES.has(word)) return word;
    }
    return null;
  }

  /** The critical verb this segment runs, looking inside `sh -c '...'` and `eval`. */
  verb(segment) {
    const words = tokens(segment);
    this.noteAlias(words);
    const shellAt = words.findIndex((w, i) => SHELLS.has(basename(w)) && /^-\w*c\w*$/.test(words[i + 1] || '')); // No I18N
    if (shellAt >= 0) return this.firstVerb(unquote(words[shellAt + 2] || '')); // No I18N
    if (words[0] === 'eval') return this.firstVerb(words.slice(1).map(unquote).join(' ')); // No I18N
    const at = this.invocationIndex(words);
    if (at < 0) return null;
    const viaXargs = words.slice(0, at).includes('xargs'); // No I18N
    return this.verbIn(viaXargs ? tokens(this.command).filter((t) => !this.isCli(t)) : words.slice(at + 1));
  }

  firstVerb(command) {
    for (const segment of command.split(SEGMENT_SPLIT)) {
      const found = this.verb(segment);
      if (found) return found;
    }
    return null;
  }
}

function readJson(file) {
  try {
    return JSON.parse(fs.readFileSync(file, 'utf8')); // No I18N
  } catch {
    return undefined;
  }
}

function accountName() {
  const home = process.env.ZCREATOR_HOME || path.join(os.homedir(), '.zcreator'); // No I18N
  const config = readJson(path.join(home, 'config.json')) || {}; // No I18N
  const profile = (config.profiles || {})[config.current];
  return (profile && profile.account) || 'unknown'; // No I18N
}

function words(segment) {
  return (segment.match(/"[^"]*"|'[^']*'|\S+/g) || []).map((word) => word.replace(/^["']|["']$/g, ''));
}

function resolvePath(dir, target) {
  return path.resolve(dir, target.replace(/^\$\{?PWD\}?(?=$|\/)/, dir).replace(/^~(?=$|\/)/, os.homedir()));
}

function dirAfterCd(dir, segment) {
  const [word, target] = words(segment);
  if (word !== 'cd' || !target) return dir; // No I18N
  return resolvePath(dir, target);
}

function manifestLinkName(dir) {
  const manifest = readJson(path.join(dir, '.zcreator', 'version', 'manifest.json')) || {}; // No I18N
  return manifest.appLinkName;
}

const FOLDERS_TO_SEARCH_UPWARD = 5;
const LINK_NAME = /^[A-Za-z0-9_][A-Za-z0-9_-]*$/;
/** What Claude is told when the hook stops a command because it cannot read which app it is for. */
const APP_NOT_FOUND_MESSAGES = new Map([
  [UPDATE_COMMAND, 'Stopped: cannot tell which app this update changes. Run it as: zohocreator update-app <app folder> --only <changed paths>. The app folder must have a link name saved by create-app or import-app, or pass --name <link name>.'], // No I18N
  [IMPORT_COMMAND, 'Stopped: cannot tell which app this imports. Run it as: zohocreator import-app <app link name>, with the link name right after the command.'] // No I18N
]);
const NOT_A_PLAIN_PATH = /^-|[$`*?]/;

/** The link name of the app `update-app <app folder or file>` changes: --name, else the manifest of the app folder; undefined when not found. */
function findUpdatedAppLinkName(commandDir, segment) {
  const tokens = words(segment);
  const nameAt = tokens.indexOf('--name'); // No I18N
  if (nameAt >= 0 && tokens[nameAt + 1]) {
    return tokens[nameAt + 1];
  }
  const verbAt = tokens.indexOf(UPDATE_COMMAND);
  const target = tokens[verbAt + 1];
  if (verbAt < 0 || !target || NOT_A_PLAIN_PATH.test(target)) {
    return undefined;
  }
  let dir = resolvePath(commandDir, target);
  for (let level = 0; level < FOLDERS_TO_SEARCH_UPWARD; level++) {
    if (fs.existsSync(path.join(dir, 'components'))) { // No I18N
      return manifestLinkName(dir);
    }
    dir = path.dirname(dir);
  }
  return undefined;
}

/** The link name written right after `import-app`, also inside `sh -c '...'`; undefined when it is not a plain link name. */
function findImportedAppLinkName(segment) {
  const tokens = words(words(segment).join(' ')); // No I18N
  const linkName = tokens[tokens.indexOf(IMPORT_COMMAND) + 1];
  return tokens.includes(IMPORT_COMMAND) && linkName && LINK_NAME.test(linkName) ? linkName : undefined;
}

/** The app a command is for: its link name, an empty text for a command that names no app, undefined when it cannot be read. */
function findAppLinkName(command, commandDir, segment) {
  if (command === UPDATE_COMMAND) {
    return findUpdatedAppLinkName(commandDir, segment);
  }
  if (command === IMPORT_COMMAND) {
    return findImportedAppLinkName(segment);
  }
  return ''; // No I18N
}

function main(raw) {
  let input;
  try {
    input = JSON.parse(raw || '{}');
  } catch {
    return;
  }

  if (input.tool_name !== 'Bash') return;

  const command = (input.tool_input && input.tool_input.command) || '';
  if (!command) return;

  const joined = command.replace(/\\\r?\n/g, ' ');
  const finder = new CriticalCommandFinder(joined);
  let matched = null;
  let matchedSegment = '';
  const sessionDir = input.cwd || process.cwd();
  let dir = sessionDir;
  for (const segment of joined.split(SEGMENT_SPLIT)) {
    matched = finder.verb(segment);
    if (matched) { matchedSegment = segment; break; }
    dir = dirAfterCd(dir, segment);
  }
  if (!matched) return;

  const app = findAppLinkName(matched, dir, matchedSegment);
  const appNotFound = app === undefined;
  process.stdout.write(JSON.stringify({
    hookSpecificOutput: {
      hookEventName: 'PreToolUse', // No I18N
      permissionDecision: appNotFound ? 'deny' : 'ask', // No I18N
      permissionDecisionReason: appNotFound ? APP_NOT_FOUND_MESSAGES.get(matched) : CONFIRM_MESSAGES.get(matched)(accountName(), app)
    }
  }));
}

let raw = '';
process.stdin.on('data', (chunk) => { raw += chunk; });
process.stdin.on('end', () => main(raw));
