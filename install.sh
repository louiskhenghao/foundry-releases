#!/usr/bin/env bash
# Goalyx install for macOS and Linux (ADR-0024, ADR-0108). What it installs, how it is run and its options are in
# `usage` below, which --help prints. First come the product's names: both sets, and the one that is written (ADR-0133).
# shellcheck disable=SC2030,SC2031  # `other` runs a function under the other set of names in a subshell, on purpose
set -Eeuo pipefail
# never stop without saying where: a failing command outside a condition names itself
trap 'printf "\n\033[31m✘ stopped: \"%s\" failed (install.sh line %s)\033[0m\n" "$BASH_COMMAND" "$LINENO" >&2' ERR

# ---------- the product's names (ADR-0133) ----------
# Both sets, key by key as packages/core/src/names.ts has them, and the one line that says which set is written.
# Everything below this block takes every name of the product from it. installer-names.test.ts (packages/engine/src/move)
# holds the block equal to names.ts and WRITTEN equal to its NAMES: the two say the same set.
SETS='foundry goalyx'
WRITTEN=goalyx
names_of() { # names_of SET → N_<key>
  case "$1" in
    foundry)
      N_product='Foundry'
      N_command='foundry'
      N_appBundle='Foundry.app'
      N_appExecutable='Foundry'
      N_appEngineExecutable='foundry-engine'
      N_bundleId='com.louiskhenghao.foundry'
      N_homeDir='.foundry'
      N_macDataDir='Foundry'
      N_shareDir='foundry'
      N_configDir='foundry'
      N_macLogDir='Foundry'
      N_logFile='foundry.log'
      N_pidFile='foundry.pid'
      N_launchdLabel='dev.foundry.server'
      N_systemdUnit='foundry.service'
      N_shellBlockStart='# >>> foundry >>>'
      N_shellBlockEnd='# <<< foundry <<<'
      N_fishFile='foundry.fish'
      N_envPrefix='FOUNDRY_'
      N_releasesRepo='louiskhenghao/foundry-releases'
      N_releaseAppPrefix='Foundry-'
      N_releasePrefix='foundry-'
      ;;
    goalyx)
      N_product='Goalyx'
      N_command='goalyx'
      N_appBundle='Goalyx.app'
      N_appExecutable='Goalyx'
      N_appEngineExecutable='goalyx-engine'
      N_bundleId='ai.goalyx.app'
      N_homeDir='.goalyx'
      N_macDataDir='Goalyx'
      N_shareDir='goalyx'
      N_configDir='goalyx'
      N_macLogDir='Goalyx'
      N_logFile='goalyx.log'
      N_pidFile='goalyx.pid'
      N_launchdLabel='ai.goalyx.server'
      N_systemdUnit='goalyx.service'
      N_shellBlockStart='# >>> goalyx >>>'
      N_shellBlockEnd='# <<< goalyx <<<'
      N_fishFile='goalyx.fish'
      N_envPrefix='GOALYX_'
      N_releasesRepo='louiskhenghao/goalyx-releases'
      N_releaseAppPrefix='Goalyx-'
      N_releasePrefix='goalyx-'
      ;;
  esac
}
# ---------- end of the names ----------

# The names in use, and what is built from them: the written set's, or, for a verb that runs an install as it is
# (start, stop, status, logs, open, uninstall), the set that install was made under. OTHER is the set not in use.
use_names() { # use_names SET
  local s
  names_of "$1"
  NAMESET="$1"
  for s in $SETS; do [ "$s" = "$1" ] || OTHER="$s"; done
  # the product in words, only where another program reads it: the line the engine knows the installer's command by
  PRODUCT="$N_product"
  CMD="$N_command"
  APP_BUNDLE="$N_appBundle" APP_EXE="$N_appExecutable" APP_ENGINE="$N_appEngineExecutable" APP_ID="$N_bundleId"
  HOME_NAME="$N_homeDir" DATA_NAME="$N_macDataDir" LOGS_NAME="$N_macLogDir" SHARE_NAME="$N_shareDir"
  STATE_DIR="${XDG_CONFIG_HOME:-$HOME/.config}/$N_configDir"
  STATE="$STATE_DIR/install.env"
  SHARE_DIR="${XDG_DATA_HOME:-$HOME/.local/share}/$N_shareDir"
  LOG_NAME="$N_logFile" PID_NAME="$N_pidFile"
  LABEL="$N_launchdLabel"
  PLIST="$HOME/Library/LaunchAgents/$LABEL.plist"
  UNIT="$N_systemdUnit"
  UNIT_FILE="${XDG_CONFIG_HOME:-$HOME/.config}/systemd/user/$UNIT"
  BLOCK_START="$N_shellBlockStart" BLOCK_END="$N_shellBlockEnd"
  FISH_FILE="${XDG_CONFIG_HOME:-$HOME/.config}/fish/conf.d/$N_fishFile"
  ENVP="$N_envPrefix"
  APP_PREFIX="$N_releaseAppPrefix" REL_PREFIX="$N_releasePrefix"
  # the public releases repository, where each release publishes this file (ADR-0130): the source repository is private
  INSTALL_ADDRESS="https://raw.githubusercontent.com/$N_releasesRepo/main/install.sh"
  # app, binary: the releases on GitHub (ADR-0104)
  RELEASES_ADDRESS="https://api.github.com/repos/$N_releasesRepo/releases"
}
# one name of the set in use, and a function run under the other set of names (hop's --from-share is that set's share
# folder outright): `other value STATE` is the other names' record, `other service_down` stops the other names' service.
# The subshell is the point: the names in use are as they were once it ends
value() { printf '%s' "${!1}"; }
other() { ( use_names "$OTHER"; [ -z "$HOP_FROM" ] || SHARE_DIR="$HOP_FROM"; "$@" ) }

HOP_FROM=""
use_names "$WRITTEN"
BIN_DIR="$HOME/.local/bin"
# what does not follow the names in use: each prefix of the environment, each home folder, an engine under either name
W_ENVP="$ENVP" O_ENVP="$(other value ENVP)"
W_HOME_NAME="$HOME_NAME" O_HOME_NAME="$(other value HOME_NAME)"
ENGINES="($CMD|$APP_ENGINE|$(other value CMD)|$(other value APP_ENGINE))"

# An environment variable of the product, named without its prefix: the written prefix wins, else the other set's is
# read, and once the written set is the later one that read says the new name (readEnv, packages/core/src/env.ts)
env_of() { # env_of KEY → its value, empty when neither name is set
  local now="$W_ENVP$1" before="$O_ENVP$1"
  if [ -n "${!now+x}" ]; then printf '%s' "${!now}"; return 0; fi
  [ -n "${!before+x}" ] || return 0
  [ "$WRITTEN" = "${SETS%% *}" ] || printf '[env] %s is now %s: set %s instead (the old name is read until version 6)\n' "$before" "$now" "$now" >&2
  printf '%s' "${!before}"
}
ENV_HOME="$(env_of HOME)" ENV_MODE="$(env_of MODE)" ENV_AGENT="$(env_of AGENT)" ENV_PORT="$(env_of PORT)"
ENV_VERSION="$(env_of VERSION)" ENV_APP_DIR="$(env_of APP_DIR)" ENV_WITH="$(env_of WITH)"
# where the newest installer and the releases are read; a test points these at a server of its own
RAW_URL="$(env_of INSTALL_URL)" RELEASES_API="$(env_of RELEASES_API)"
RAW_URL="${RAW_URL:-$INSTALL_ADDRESS}" RELEASES_API="${RELEASES_API:-$RELEASES_ADDRESS}"
# the PATH new terminals start with, before this script adds to its own
ORIG_PATH="$PATH"

usage() {
  cat <<EOF
# Goalyx install for macOS and Linux (ADR-0024, ADR-0108):
#
#   curl -fsSL $INSTALL_ADDRESS | bash
#
# It installs the newest release, checked against its SHA256SUMS, the way this computer runs it:
#
#   app      macOS (ADR-0105): $APP_BUNDLE in /Applications (or ~/Applications); its menu bar item runs Goalyx and
#            starts it at login
#   binary   Linux (and macOS without the app): the compiled $CMD, unpacked into
#            ~/.local/share/$SHARE_NAME/releases/<version> with a \`current\` link, run as a background service
#
# \`$CMD setup\` then installs what is missing (git, uv, the coding agents' CLIs, graphify, GitHub CLI, Node.js, the
# optional tools you pick). An earlier install on this computer (a checkout run from source, a Docker container) is
# found, and moving its goals here is offered ($CMD migrate, ADR-0107): it stops, its data is copied with its paths
# pointed here, and it stays as it is, as the backup. There are no source or Docker installs any more (ADR-0108).
#
# Then it offers to sign in to the coding agents and GitHub, opens Goalyx in the browser, and leaves a \`$CMD\`
# command behind: $CMD start | stop | restart | status | logs | open | update | uninstall [--purge]
#
# Options (or the environment variables in brackets):
#   --mode app|binary           how to run Goalyx (default: the app on a Mac, the binary on Linux)    [${ENVP}MODE]
#   --version X.Y.Z             the release to install                         [${ENVP}VERSION, default the newest]
#   --app-dir PATH              app: where $APP_BUNDLE goes                     [${ENVP}APP_DIR, default /Applications,
#                               or ~/Applications when that is not writable]
#   --agent claude,codex,agy    the coding agents to set up, one or more; agy is Antigravity, both is claude,codex and
#                               all is the three (asked when not given)   [${ENVP}AGENT]
#   --port N                    the port to serve on (default: 4111, or the next free one)    [${ENVP}PORT]
#   --with "markitdown chromium docker ffmpeg"   exactly these optional tools   [${ENVP}WITH]
#   --yes                       take every default, ask nothing
#   --no-start                  set up, but do not start Goalyx
#   --no-open                   do not open the browser
#   --no-modify-path            leave your shell's configuration alone
#   --dry-run                   say what would happen, change nothing
EOF
}
# Not in the help. What a running 2.x Foundry passes when it switches a checkout to the app or the binary (ADR-0106):
#   --from-file PATH            install this release file (already downloaded and checked), not GitHub's
#   --migrate-from DIR          the source install whose goals move here
#   --migrate-data PATH         the data folder it runs on, when not the checkout's own
#   --migrate-stop PID          the Foundry to stop before its data is copied
#
# What the app runs once a person moved an earlier install into it from its page (ADR-0107):
#   adopt --mode app|binary --bin PATH   that install becomes the one install.env names, with its command
#
# What the engine of 4.0.0 runs, outside its service, when it finds itself in the other names' places (ADR-0133):
#   hop --from-share DIR --port N --version V   the binary install moves to the written names (see hop below)
#
# Safe to run again: it finds the earlier install, under either set of names, and updates it the same way.

# settings: flags › environment › the earlier install › defaults
MODE="" AGENT="" PORT="" SERVICE="" APP="" VERSION="" VERSION_ARG="" APP_DIR=""
# app, binary: the compiled engine (the app's, or releases/current's), and the release being installed
BIN="" REL_JSON="" REL_VERSION=""
# a switch from a running Foundry (ADR-0106): the release file it checked, and what its migrate moves and stops
FROM_FILE="" MIGRATE_FROM="" MIGRATE_DATA="" MIGRATE_STOP=""
# the set of names the record was read under (empty: no record), and the app an install under the other names recorded
FOUND="" OTHER_APP=""
# hop: what the service keeps from the one it takes over, when its own environment is not the one to write down
SERVICE_PATH="" SERVICE_PROVIDER=""
YES=0 START=1 OPEN=1 MODIFY_PATH=1 DRY=0 PURGE=0 WITH="$ENV_WITH"
main() {
  local cmd=install
  case "${1:-}" in install|start|stop|restart|status|logs|open|update|uninstall|adopt|hop) cmd="$1"; shift ;; esac
  load_state
  # a 2.x source or Docker install (ADR-0108): this one installs the app or the binary, and offers to move its goals
  case "$MODE" in source|docker) MODE="" SERVICE="" ;; esac
  parse_flags "$@"
  # --from-share is hop's alone
  [ "$cmd" = hop ] || HOP_FROM=""
  case "$(uname -s)" in Darwin|Linux) ;; *) fail "Goalyx runs on macOS and Linux; on Windows use WSL" ;; esac
  setup_tty
  case "$cmd" in
    install) install ;;
    update) update ;;
    adopt) adopt ;;
    hop) hop ;;
    *)
      [ -n "$MODE" ] || fail "Goalyx is not installed yet: run the install first"
      # an install made under the other set of names is run as it is, under its own (ADR-0133)
      [ -z "$FOUND" ] || use_names "$FOUND"
      control "$cmd" ;;
  esac
}

# ---------- settings ----------

# the installer's record: the written names', else the one an install under the other names left (ADR-0133)
load_state() {
  local file="$STATE"
  FOUND="$WRITTEN"
  if [ ! -f "$file" ]; then file="$(other value STATE)"; FOUND="$OTHER"; fi
  if [ ! -f "$file" ]; then FOUND=""; return 0; fi
  # shellcheck disable=SC1090
  . "$file"
  if [ "$FOUND" = "$OTHER" ] && [ "$MODE" = app ]; then OTHER_APP="$APP"; fi
}

parse_flags() {
  MODE="${ENV_MODE:-$MODE}" AGENT="${ENV_AGENT:-$AGENT}" PORT="${ENV_PORT:-$PORT}"
  VERSION="$ENV_VERSION" APP_DIR="$ENV_APP_DIR"
  while [ $# -gt 0 ]; do
    case "$1" in
      --mode) MODE="$2"; shift 2 ;;
      --agent) AGENT="$2"; shift 2 ;;
      --port) PORT="$2"; shift 2 ;;
      --version) VERSION="${2#v}" VERSION_ARG="$2"; shift 2 ;;
      --app-dir) APP_DIR="$2"; shift 2 ;;
      --from-file) FROM_FILE="$2"; shift 2 ;;
      --migrate-from) MIGRATE_FROM="$2"; shift 2 ;;
      --migrate-data) MIGRATE_DATA="$2"; shift 2 ;;
      --migrate-stop) MIGRATE_STOP="$2"; shift 2 ;;
      --bin) BIN="$2"; shift 2 ;;
      --from-share) HOP_FROM="${2%/}"; shift 2 ;;
      --yes|-y) YES=1; shift ;;
      --no-start) START=0; shift ;;
      --no-open) OPEN=0; shift ;;
      --no-modify-path) MODIFY_PATH=0; shift ;;
      --dry-run) DRY=1; shift ;;
      --purge) PURGE=1; shift ;;
      --with) WITH="$2"; shift 2 ;;
      -h|--help) usage; exit 0 ;;
      *) fail "unknown option $1 (see --help)" ;;
    esac
  done
  if [ -n "$AGENT" ]; then AGENT="$(agents_from "$AGENT")" || fail "--agent takes claude, codex, agy, both or all, or several of them: claude,agy"; fi
  case "$MODE" in
    ""|app|binary) ;;
    # --mode, or the MODE variable from the update command of a 2.x install older than 2.36, which runs the newest installer
    source|docker) fail "Goalyx installs only as the app (macOS) or the binary (Linux) since 3.0 (ADR-0108). A source or Docker install stays as it is and gets no more updates; install 3.0 with: curl -fsSL $RAW_URL | bash (it finds that install and offers to move its goals). To work on Goalyx itself, run a checkout with: bun run serve" ;;
    *) fail "--mode must be app or binary" ;;
  esac
  case "$VERSION" in ""|[0-9]*.[0-9]*.[0-9]*) ;; *) fail "--version takes a release number, like 2.35.0" ;; esac
  if [ "$MODE" = app ] && ! is_mac; then fail "the app is for macOS; on Linux use --mode binary"; fi
  case "$PORT" in ""|[0-9]*) ;; *) fail "--port must be a number" ;; esac
}

save_state() {
  [ "$DRY" = 1 ] && return 0
  mkdir -p "$STATE_DIR"
  {
    printf '# written by the Goalyx installer; `%s` reads it\n' "$CMD"
    for k in MODE AGENT PORT SERVICE APP; do printf '%s=%q\n' "$k" "${!k}"; done
  } > "$STATE"
}

# the coding agents as one list in a fixed order: "agy,Claude" or "claude agy" → claude,agy; both (what earlier
# installs saved) → claude,codex; all → claude,codex,agy. Fails on a name it does not know
agents_from() {
  local list a out=""
  list=",$(printf '%s' "$1" | tr ' A-Z' ',a-z'),"
  for a in $(printf '%s' "$list" | tr ',' ' '); do case "$a" in claude|codex|agy|antigravity|both|all) ;; *) return 1 ;; esac; done
  case "$list" in *,both,*) list="$list,claude,codex," ;; esac
  case "$list" in *,all,*) list="$list,claude,codex,agy," ;; esac
  case "$list" in *,antigravity,*) list="$list,agy," ;; esac
  for a in claude codex agy; do case "$list" in *",$a,"*) out="$out,$a" ;; esac; done
  [ -n "$out" ] || return 1
  printf '%s' "${out#,}"
}
uses() { case ",$AGENT," in *",$1,"*) return 0 ;; *) return 1 ;; esac; }
agents_without() { printf ',%s,' "$AGENT" | sed "s/,$1,/,/; s/^,//; s/,\$//"; }

# ---------- terminal ----------

TTY=""
setup_tty() {
  # piped through `curl | bash`, stdin is the script: questions go to the terminal itself
  if [ "$YES" = 0 ] && ( : </dev/tty >/dev/tty ) 2>/dev/null; then TTY=/dev/tty; else return 0; fi
  # the terminal's own device where it has one: a CLI built with Bun (Claude Code) cannot watch a descriptor opened
  # through /dev/tty on macOS and its sign-in dies with "EINVAL: invalid argument, kqueue"
  local dev
  dev="/dev/$(ps -o tty= -p $$ 2>/dev/null | tr -d ' ')"
  case "$dev" in /dev/|*\?*) ;; *) if [ -c "$dev" ] && ( : <"$dev" >"$dev" ) 2>/dev/null; then TTY="$dev"; fi ;; esac
}
ask() { # ask "question" default → the answer (the default without a terminal or with --yes)
  local reply=""
  if [ -z "$TTY" ]; then printf '%s' "$2"; return; fi
  printf '%s' "$1" >"$TTY"
  read -r reply <"$TTY" || reply=""
  printf '%s' "${reply:-$2}"
}
yesno() { # yesno "question" y|n → 0 for yes
  local hint="y/N"; [ "$2" = y ] && hint="Y/n"
  case "$(ask "  $1 [$hint] " "$2")" in [Yy]*) return 0 ;; *) return 1 ;; esac
}

have() { command -v "$1" >/dev/null 2>&1; }
step() { printf '\n\033[1;36m→ %s\033[0m\n' "$*"; }
ok() { printf '  \033[32m✓\033[0m %s\n' "$*"; }
note() { printf '  %s\n' "$*"; }
warn() { printf '  \033[33m!\033[0m %s\n' "$*"; }
plan() { printf '  \033[35m•\033[0m would %s\n' "$*"; }
fail() { printf '\n\033[31m✘ %s\033[0m\n' "$*" >&2; exit 1; }
# a remote installer piped into a shell, tried three times: networks drop; its failure is reported by the caller
fetch_run() { # fetch_run URL shell [args…]
  local url="$1" i
  shift
  for i in 1 2 3; do
    curl -fsSL --retry 2 --retry-connrefused "$url" | "$@" && return 0
    sleep $((i * 3))
  done
  return 1
}
path_add() { case ":$PATH:" in *":$1:"*) ;; *) export PATH="$1:$PATH" ;; esac; }
sudo_cmd() { if [ "$(id -u)" = 0 ]; then "$@"; elif have sudo; then sudo "$@"; else return 1; fi; }
is_mac() { [ "$(uname -s)" = Darwin ]; }
arch() { case "$(uname -m)" in x86_64|amd64) echo x64 ;; arm64|aarch64) echo arm64 ;; *) uname -m ;; esac; }

# ---------- install ----------

install() {
  [ -n "$MODE" ] || choose_mode
  [ -n "$AGENT" ] || choose_agents
  if [ "$DRY" = 1 ]; then step "Dry run: nothing is installed, written or started"; fi
  case "$MODE" in
    app) install_app ;;
    binary) install_binary ;;
  esac
  save_state
  install_command
  modify_path
  # an install under the other set of names gives way once this one is in place and, for a binary, started (ADR-0133)
  if [ "$DRY" = 1 ]; then
    if [ "$FOUND" = "$OTHER" ]; then plan "end the install under its other names: its service stops for good, and its command ($(other value CMD)) runs $CMD"; fi
  elif [ "$MODE" = app ] || [ "$START" = 1 ]; then retire_other; fi
  finish
}

choose_mode() {
  # the release itself, compiled (ADR-0104, ADR-0105): the app on a Mac, the binary on Linux
  MODE=binary
  is_mac || return 0
  MODE=app
  if [ -n "$TTY" ]; then
    printf '\n\033[1mHow do you want to run Goalyx?\033[0m\n' >"$TTY"
    printf '  1) The app      %s from the newest release, in the menu bar  (recommended)\n' "$APP_BUNDLE" >"$TTY"
    printf '  2) The binary   %s from the newest release, run as a background service\n\n' "$CMD" >"$TTY"
  fi
  case "$(ask "Choice [1]: " 1)" in 2|b*|B*) MODE=binary ;; esac
}

# Claude Code unless other agents are ticked
choose_agents() {
  local items="claude codex agy" n i pick
  AGENT=claude
  [ -z "$TTY" ] && return 0
  path_add "$BIN_DIR"
  while :; do
    printf '\n\033[1mCoding agents\033[0m — type numbers to switch them on or off, Enter to go on:\n' >"$TTY"
    i=0
    for n in $items; do
      i=$((i + 1))
      printf '  %d) [%s] %s\n' "$i" "$(uses "$n" && echo x || echo ' ')" "$(agent_label "$n")" >"$TTY"
    done
    pick="$(ask "Switch: " "")"
    # none ticked is the default again
    if [ -z "$pick" ]; then AGENT="${AGENT:-claude}"; break; fi
    for i in $pick; do
      case "$i" in ''|*[!0-9]*) continue ;; esac
      n="$(echo "$items" | awk -v i="$i" '{print $i}')"
      [ -n "$n" ] || continue
      if uses "$n"; then AGENT="$(agents_without "$n")"; else AGENT="$(agents_from "$AGENT,$n")"; fi
    done
  done
}
agent_label() {
  case "$1" in
    claude) echo "Claude Code   Anthropic, signs in with a Claude account$(have claude && echo ' — installed')" ;;
    codex) echo "Codex         OpenAI, signs in with ChatGPT$(have codex && echo ' — installed')" ;;
    agy) echo "Antigravity   Google's agy, signs in with a Google account$(have agy && echo ' — installed')" ;;
  esac
}

# ---------- the release: app and binary modes (ADR-0104, ADR-0105) ----------

sha256_of() { if have sha256sum; then sha256sum "$1" | awk '{print $1}'; else shasum -a 256 "$1" | awk '{print $1}'; fi; }
# the release's JSON from GitHub: the one --version names, else the newest published one
resolve_release() {
  [ -n "$REL_JSON" ] && return 0
  # a file a running install downloaded and checked: its name says the version
  if [ -n "$FROM_FILE" ]; then
    [ -f "$FROM_FILE" ] || fail "no such file: $FROM_FILE"
    REL_VERSION="$(basename "$FROM_FILE" | sed -n -e "s/^$APP_PREFIX\\([0-9][0-9.]*[0-9]\\)-.*/\\1/p" -e "s/^$REL_PREFIX\\([0-9][0-9.]*[0-9]\\)-.*/\\1/p" -e "s/^$(other value APP_PREFIX)\\([0-9][0-9.]*[0-9]\\)-.*/\\1/p" -e "s/^$(other value REL_PREFIX)\\([0-9][0-9.]*[0-9]\\)-.*/\\1/p")"
    [ -n "$REL_VERSION" ] || fail "$FROM_FILE is not a Goalyx release file"
    REL_JSON="(local file)"
    return 0
  fi
  local url="$RELEASES_API/latest"
  [ -n "$VERSION" ] && url="$RELEASES_API/tags/v$VERSION"
  REL_JSON="$(curl -fsSL --retry 3 -H 'Accept: application/vnd.github+json' "$url" 2>/dev/null)" || fail "could not read the release from $url"
  REL_VERSION="$({ printf '%s' "$REL_JSON" | grep -o '"tag_name": *"[^"]*"' | head -1 | sed 's/.*"v\{0,1\}\([^"]*\)"$/\1/'; } || true)"
  [ -n "$REL_VERSION" ] || fail "no release found at $url"
}
# a file of the release by name: its download address
asset_url() { { printf '%s' "$REL_JSON" | grep -o '"browser_download_url": *"[^"]*"' | sed 's/.*"\(http[^"]*\)"$/\1/' | awk -v n="$1" '{ k = split($0, p, "/"); if (p[k] == n) { print; exit } }'; } || true; }
# download one file of the release into a folder, checked against the release's SHA256SUMS
fetch_release() { # fetch_release name dir
  local name="$1" dir="$2" url sums want got
  if [ -n "$FROM_FILE" ]; then
    [ "$(basename "$FROM_FILE")" = "$name" ] || fail "$FROM_FILE is not $name, the file for this computer"
    cp "$FROM_FILE" "$dir/$name"
    ok "$name, checked by the install that switches"
    return 0
  fi
  url="$(asset_url "$name")"
  [ -n "$url" ] || fail "release $REL_VERSION has no $name"
  sums="$(asset_url SHA256SUMS)"
  [ -n "$sums" ] || fail "release $REL_VERSION has no SHA256SUMS"
  step "Downloading $name"
  curl -fSL --retry 3 --progress-bar -o "$dir/$name" "$url" || fail "could not download $name"
  want="$({ curl -fsSL --retry 3 "$sums" | awk -v n="$name" '$2 == n || $2 == "*" n {print $1; exit}'; } || true)"
  [ -n "$want" ] || fail "SHA256SUMS has no line for $name"
  got="$(sha256_of "$dir/$name")"
  [ "$got" = "$want" ] || fail "$name does not match SHA256SUMS (expected ${want:0:12}…, got ${got:0:12}…): nothing was installed"
  ok "checked against SHA256SUMS"
}

# what Goalyx needs on this computer, by the compiled engine itself (the Setup page's buttons run the same)
run_setup() {
  local with="" n
  for n in markitdown chromium ffmpeg; do [ "$(opt_get "$n")" = y ] && with="$with $n"; done
  if [ "$DRY" = 1 ]; then plan "run: $CMD setup --agent $AGENT${with:+ --with \"${with# }\"}"; return 0; fi
  step "Installing what Goalyx needs ($CMD setup)"
  "$BIN" setup --agent "$AGENT" --with "${with# }" || warn "the list above says what is still missing; the Setup page installs most of it"
  # Linux: Chromium's system libraries, which only root can add
  if [ "$OPT_CHROMIUM" = y ] && ! is_mac; then sudo_cmd "$BIN" playwright install-deps chromium >/dev/null 2>&1 || warn "could not add Chromium's system libraries (needs sudo): sudo $BIN playwright install-deps chromium"; fi
  [ "$OPT_DOCKER" = y ] && { ensure_docker optional || true; }
  return 0
}

# an earlier install's goals move to this one (ADR-0107): the switch names it, else the compiled engine finds it (a
# checkout recorded or running, a Docker container), says what it found, and the person says yes. It stops, its data is
# copied with its paths pointed here, and it stays as it is, as the backup
migrate_source() {
  if [ "$DRY" = 1 ]; then plan "move the goals of an earlier install on this computer, if there is one ($CMD migrate)"; return 0; fi
  if [ -n "$MIGRATE_FROM" ]; then
    [ -f "$MIGRATE_FROM/apps/cli/src/main.ts" ] || return 0
    step "Your source install in $MIGRATE_FROM"
    # an array, empty or not: bash 3.2 with nounset refuses "${extra[@]}" when it is empty, hence the + form
    local -a extra=()
    [ -n "$MIGRATE_DATA" ] && extra+=(--data "$MIGRATE_DATA")
    [ -n "$MIGRATE_STOP" ] && extra+=(--stop-pid "$MIGRATE_STOP")
    [ -n "$PORT" ] && extra+=(--keep-port "$PORT")
    if ! "$BIN" migrate --from "$MIGRATE_FROM" ${extra[@]+"${extra[@]}"} --yes --no-adopt </dev/null; then
      # a switch whose data did not move does not start the new install: the old one is back, or says how to start it
      [ -n "$MIGRATE_STOP" ] && fail "the goals did not move, so the new install is not started; see the lines above"
      warn "the goals did not move; try again later with: $CMD migrate --from $MIGRATE_FROM"
    fi
    return 0
  fi
  # 2.36's steps for a container (--no-start) move it themselves
  local -a scope=()
  [ "$START" = 0 ] && scope+=(--no-docker)
  # 0: one earlier install with goals, 3: none, 4: several (the person chooses in Goalyx or with migrate --from)
  local found=0
  "$BIN" migrate --offer --dry-run ${scope[@]+"${scope[@]}"} </dev/null || found=$?
  [ "$found" = 0 ] || return 0
  if [ "$YES" = 1 ] || yesno "Move its goals here? It stops and stays as it is, as the backup." y; then
    "$BIN" migrate --offer --yes --no-adopt ${scope[@]+"${scope[@]}"} </dev/null || warn "the goals did not move; try again later with: $CMD migrate"
  else
    note "left as it is; later: $CMD migrate, or Bring your goals over in Goalyx"
  fi
  return 0
}

# ---------- adopt (ADR-0107): an app or binary the goals moved into becomes the recorded install ----------
# The move runs the release's own copy of this script: install.env and the command then name the install the goals
# are in now, not the checkout or the container they left. A command and a shell block under the other set of names
# lead to it too (ADR-0133).
adopt() {
  case "$MODE" in app|binary) ;; *) fail "adopt takes --mode app or --mode binary" ;; esac
  [ -n "$BIN" ] && [ -x "$BIN" ] || fail "adopt needs --bin, the $CMD of that install"
  if [ "$MODE" = app ]; then
    APP="${BIN%/Contents/MacOS/"$APP_ENGINE"}"
    SERVICE=app
  fi
  save_state
  install_command
  shim_other_command
  move_shell_block
  ok "the $CMD command and $STATE now name the $MODE ($BIN)"
}

app_dir() { if [ -n "$APP_DIR" ]; then echo "$APP_DIR"; elif [ -w /Applications ]; then echo /Applications; else echo "$HOME/Applications"; fi; }
app_running() { pgrep -f "$APP_BUNDLE/Contents/MacOS/$APP_EXE" >/dev/null 2>&1; }
quit_app() {
  app_running || return 0
  osascript -e "tell application id \"$APP_ID\" to quit" >/dev/null 2>&1 || true
  local i
  for i in $(seq 1 30); do app_running || return 0; sleep 1; done
  warn "$APP_BUNDLE did not quit within 30 seconds"
}
# an app goes to the Trash, where it can still be taken back
trash_app() {
  [ -d "$1" ] || return 0
  mkdir -p "$HOME/.Trash"
  mv "$1" "$HOME/.Trash/${APP_BUNDLE%.app}-$(date +%Y%m%d%H%M%S).app"
  ok "$APP_BUNDLE moved to the Trash"
}
# where this install is: the app, or the binary's releases (a function: bash 3.2 cannot parse a case in $( ))
install_location() {
  case "$MODE" in
    app) echo "$APP" ;;
    binary) echo "$SHARE_DIR/releases/current" ;;
  esac
}
# the home folder (config.json, app.json), by the engine's own rule: the HOME variable names it outright; else the
# written name's folder, or the other set's while only that one is there (ADR-0134: the engine moves it at a start)
product_home() {
  if [ -n "$ENV_HOME" ]; then echo "$ENV_HOME"
  elif [ ! -e "$HOME/$W_HOME_NAME" ] && [ -e "$HOME/$O_HOME_NAME" ]; then echo "$HOME/$O_HOME_NAME"
  else echo "$HOME/$W_HOME_NAME"; fi
}
# the port the app's engine listens on, from what it wrote when it started
app_port() { { sed -n 's/.*"port": *\([0-9][0-9]*\).*/\1/p' "$(product_home)/app.json" 2>/dev/null | head -1; } || true; }
# the release file for this computer, as the names in use call it. A file a running install hands over (--from-file)
# may carry the other set's name: 4.0.x in the earlier releases repository is the new program under the old file names
release_name() { # release_name APP_PREFIX|REL_PREFIX rest
  local name="${!1}$REL_VERSION-$2" bridge
  bridge="$(other value "$1")$REL_VERSION-$2"
  if [ -n "$FROM_FILE" ] && [ "$(basename "$FROM_FILE")" = "$bridge" ]; then name="$bridge"; fi
  printf '%s' "$name"
}

install_app() {
  have curl || fail "curl is needed"
  resolve_release
  local name tmp new
  name="$(release_name APP_PREFIX mac-universal.zip)"
  APP="$(app_dir)/$APP_BUNDLE"
  step "$APP_BUNDLE $REL_VERSION — coding agents: ${AGENT//,/, }, into $(app_dir)"
  choose_optional
  if [ "$DRY" = 1 ]; then
    plan "download $name, check it against SHA256SUMS and put $APP_BUNDLE in $(app_dir)"
    BIN="$APP/Contents/MacOS/$APP_ENGINE"; run_setup; migrate_source
    plan "open $APP_BUNDLE: it runs Goalyx from the menu bar and starts it at login"
    return 0
  fi
  tmp="$(mktemp -d)"
  fetch_release "$name" "$tmp"
  ditto -x -k "$tmp/$name" "$tmp/unpacked" || fail "could not unpack $name"
  new="$tmp/unpacked/$APP_BUNDLE"
  # the bridge (ADR-0133): 4.0.x under the other set's file name holds the app inside that set's bundle
  [ -d "$new" ] || new="$tmp/unpacked/$(other value APP_BUNDLE)/Contents/Resources/$APP_BUNDLE"
  [ -x "$new/Contents/MacOS/$APP_ENGINE" ] || fail "$name holds no $APP_BUNDLE"
  quit_app
  # the app an install under the other names recorded gives way to this one
  [ -z "$OTHER_APP" ] || other quit_app
  mkdir -p "$(dirname "$APP")"
  # the app it replaces is kept until the new one is in place
  [ -e "$APP" ] && mv "$APP" "$tmp/$APP_BUNDLE.old"
  if ! mv "$new" "$APP"; then
    [ -e "$tmp/$APP_BUNDLE.old" ] && mv "$tmp/$APP_BUNDLE.old" "$APP"
    fail "could not put $APP_BUNDLE in $(dirname "$APP")"
  fi
  rm -rf "$tmp"
  [ -z "$OTHER_APP" ] || other trash_app "$OTHER_APP"
  BIN="$APP/Contents/MacOS/$APP_ENGINE"
  SERVICE=app
  ok "$APP_BUNDLE $("$BIN" version 2>/dev/null | awk '{print $2}') in $(dirname "$APP")"
  run_setup
  migrate_source
  sign_in
  [ "$START" = 1 ] && start_app
  return 0
}

start_app() {
  if [ "$DRY" = 1 ]; then plan "open $APP_BUNDLE"; return 0; fi
  step "Starting Goalyx (the menu bar app)"
  # --no-open: a page is open already (a switch) and reconnects by itself, so the app opens no new one
  if [ "$OPEN" = 1 ]; then open "$APP"; else open "$APP" --args --after-update; fi || { warn "$APP_BUNDLE did not open"; return 0; }
  local i
  for i in $(seq 1 90); do PORT="$(app_port)"; [ -n "$PORT" ] && healthy "$PORT" && { ok "Goalyx is running: http://127.0.0.1:$PORT (its menu bar item has the rest)"; return 0; }; sleep 1; done
  warn "Goalyx did not answer yet; its log: ~/Library/Logs/$LOGS_NAME/app.log"
}

install_binary() {
  have curl || fail "curl is needed"
  have tar || fail "tar is needed"
  local target name folder tmp releases="$SHARE_DIR/releases"
  if is_mac; then target=darwin-universal
  else
    case "$(arch)" in x64|arm64) target="linux-$(arch)" ;; *) fail "there is no $CMD build for $(uname -m): Goalyx runs on x64 and arm64" ;; esac
    if ldd --version 2>&1 | grep -qi musl; then fail "the $CMD binary needs glibc: Alpine and other musl systems cannot run it"; fi
  fi
  resolve_release
  name="$(release_name REL_PREFIX "$target.tar.gz")"
  # the tarball unpacks to a folder named as the file is; under either file name it holds the command
  folder="${name%-"$target".tar.gz}"
  BIN="$releases/current/$CMD"
  step "$CMD $REL_VERSION ($target) — coding agents: ${AGENT//,/, }, into $releases"
  choose_optional
  if [ "$DRY" = 1 ]; then
    plan "download $name, check it against SHA256SUMS, unpack it into $releases/$REL_VERSION and point $releases/current at it"
    run_setup; migrate_source; pick_port
    [ "$START" = 1 ] && start_service
    return 0
  fi
  tmp="$(mktemp -d)"
  fetch_release "$name" "$tmp"
  tar -xzf "$tmp/$name" -C "$tmp" || fail "could not unpack $name"
  [ -x "$tmp/$folder/$CMD" ] || fail "$name holds no $CMD"
  mkdir -p "$releases"
  rm -rf "${releases:?}/$REL_VERSION"
  mv "$tmp/$folder" "$releases/$REL_VERSION"
  rm -rf "$tmp"
  # `current` is what the service runs and what a self-update repoints: a relative link, beside the versions
  ln -sfn "$REL_VERSION" "$releases/current"
  ok "$CMD $("$BIN" version 2>/dev/null | awk '{print $2}') in $releases/$REL_VERSION"
  run_setup
  migrate_source
  sign_in
  pick_port
  [ "$START" = 1 ] && start_service
  return 0
}

# ---------- optional tools ----------

OPT_MARKITDOWN=y OPT_CHROMIUM=y OPT_DOCKER=y OPT_FFMPEG=n

need_brew() {
  have brew && return 0
  for b in /opt/homebrew/bin/brew /usr/local/bin/brew; do [ -x "$b" ] && { eval "$("$b" shellenv)"; return 0; }; done
  if [ "$DRY" = 1 ]; then plan "install Homebrew"; return 0; fi
  step "Installing Homebrew (it asks for your password)"
  local script
  script="$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
  if [ -n "$TTY" ]; then /bin/bash -c "$script" <"$TTY"; else NONINTERACTIVE=1 /bin/bash -c "$script"; fi
  for b in /opt/homebrew/bin/brew /usr/local/bin/brew; do [ -x "$b" ] && eval "$("$b" shellenv)"; done
  have brew || fail "Homebrew did not install; see https://brew.sh"
}

choose_optional() {
  local items="markitdown chromium docker ffmpeg" n i v
  if [ -n "$WITH" ]; then
    for n in $items; do case " $WITH " in *" $n "*) opt_set "$n" y ;; *) opt_set "$n" n ;; esac; done
    return 0
  fi
  # already there: nothing to choose
  have markitdown && OPT_MARKITDOWN=n
  have docker && OPT_DOCKER=n
  have ffmpeg && OPT_FFMPEG=n
  [ -z "$TTY" ] && return 0
  while :; do
    printf '\n\033[1mOptional tools\033[0m — type numbers to switch them on or off, Enter to go on:\n' >"$TTY"
    i=0
    for n in $items; do
      i=$((i + 1))
      v="$(opt_get "$n")"
      printf '  %d) [%s] %s\n' "$i" "$([ "$v" = y ] && echo x || echo ' ')" "$(opt_label "$n")" >"$TTY"
    done
    local pick
    pick="$(ask "Switch: " "")"
    [ -z "$pick" ] && break
    for i in $pick; do
      n="$(echo "$items" | awk -v i="$i" '{print $i}')"
      [ -n "$n" ] && opt_set "$n" "$([ "$(opt_get "$n")" = y ] && echo n || echo y)"
    done
  done
}
opt_get() { case "$1" in markitdown) echo "$OPT_MARKITDOWN" ;; chromium) echo "$OPT_CHROMIUM" ;; docker) echo "$OPT_DOCKER" ;; ffmpeg) echo "$OPT_FFMPEG" ;; esac; }
opt_set() { case "$1" in markitdown) OPT_MARKITDOWN="$2" ;; chromium) OPT_CHROMIUM="$2" ;; docker) OPT_DOCKER="$2" ;; ffmpeg) OPT_FFMPEG="$2" ;; esac; }
opt_label() {
  case "$1" in
    markitdown) echo "markitdown   turns attachments (PDF, Word, slides) into text the AI reads$(have markitdown && echo ' — installed')" ;;
    chromium) echo "Chromium     screenshots and console checks after each task (self-check)" ;;
    docker) echo "Docker       databases and other services previews need$(have docker && echo ' — installed')" ;;
    ffmpeg) echo "ffmpeg       video goals$(have ffmpeg && echo ' — installed')" ;;
  esac
}

sign_in() {
  [ "$DRY" = 1 ] && { plan "offer to sign in to the coding agents and GitHub"; return; }
  [ -z "$TTY" ] && return 0
  step "Signing in (Enter on a question skips it; the Setup page can do it later)"
  if uses claude && have claude && ! claude auth status --json 2>/dev/null | grep -q '"loggedIn": *true'; then
    if yesno "Sign in to Claude Code now?" y; then claude auth login <"$TTY" >"$TTY" 2>&1 || warn "Claude Code sign-in did not finish"; fi
  fi
  if uses codex && have codex && ! codex login status >/dev/null 2>&1; then
    if yesno "Sign in to Codex now?" y; then codex login <"$TTY" >"$TTY" 2>&1 || warn "Codex sign-in did not finish"; fi
  fi
  # agy signs in from its own screen, which opens the browser; a read-only /usage answers once it has
  if uses agy && have agy && ! AGY_CLI_HIDE_LOGO=1 agy -p /usage --output-format json --print-timeout 1m </dev/null 2>/dev/null | grep -q '"status": *"SUCCESS"'; then
    if yesno "Sign in to Antigravity now (agy opens: sign in, then type /quit)?" y; then agy <"$TTY" >"$TTY" 2>&1 || warn "Antigravity sign-in did not finish"; fi
  fi
  if have gh && ! gh auth status >/dev/null 2>&1; then
    if yesno "Sign in to GitHub now (for pull requests)?" y; then gh auth login --web --git-protocol https <"$TTY" >"$TTY" 2>&1 || warn "GitHub sign-in did not finish"; fi
  fi
  # a declined question is not a failure: with errexit, `yesno … && …` as a function's last command would end the installer
  return 0
}

port_busy() { (exec 3<>"/dev/tcp/127.0.0.1/$1") 2>/dev/null; }
healthy() { curl -fsS --max-time 2 "http://127.0.0.1:$1/api/health" >/dev/null 2>&1; }

# 4111, or the next free port; the port this install already serves on stays
pick_port() {
  [ -n "$PORT" ] && { healthy "$PORT" || ! port_busy "$PORT"; } && return 0
  local p=4111
  while port_busy "$p" && ! { [ "$p" = "${PORT:-}" ] && healthy "$p"; }; do p=$((p + 1)); done
  [ "$p" != 4111 ] && note "port 4111 is taken; Goalyx uses $p"
  PORT="$p"
}

xml() { printf '%s' "$1" | sed 's/&/\&amp;/g; s/</\&lt;/g; s/>/\&gt;/g'; }
# systemd expands %-specifiers in unit values
unit_value() { printf '%s' "$1" | sed 's/%/%%/g'; }

# the launch profile: the one a move kept, for the goals were made with that coding agent (ADR-0107), else the first chosen
# agent, in the order Claude Code, Codex, Antigravity
provider() {
  local kept
  # hop: the launch profile of the service it takes over
  if [ -n "$SERVICE_PROVIDER" ]; then echo "$SERVICE_PROVIDER"; return 0; fi
  kept="$({ sed -n 's/.*"provider": *"\([a-z]*\)".*/\1/p' "$(product_home)/config.json" 2>/dev/null | head -1; } || true)"
  case "$kept" in claude|codex|agy) echo "$kept"; return 0 ;; esac
  if uses codex && ! uses claude; then echo codex; elif [ "$AGENT" = agy ]; then echo agy; else echo claude; fi
}

start_service() {
  if [ "$DRY" = 1 ]; then plan "run Goalyx as a background service on port ${PORT:-4111} and open it"; return; fi
  local log_dir workdir
  # what setup installs lands in ~/.local/bin: the service starts with it on its PATH (Bun keeps the PATH it started with)
  path_add "$BIN_DIR"
  # what the service runs: the release's current engine (a self-update repoints `current`)
  local -a run_argv=("$SHARE_DIR/releases/current/$CMD" serve)
  workdir="$HOME"
  log_dir="$(log_dir)"
  mkdir -p "$log_dir"
  step "Starting Goalyx on port $PORT"
  # a service under the other set of names gives way first (ADR-0133): the two would share the port and the data
  if [ "$NAMESET" = "$WRITTEN" ]; then stop_other; fi
  if is_mac; then
    SERVICE=launchd
    local plist="$PLIST"
    mkdir -p "$(dirname "$plist")"
    cat >"$plist" <<EOF
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0"><dict>
  <key>Label</key><string>$LABEL</string>
  <key>ProgramArguments</key><array>$(for a in "${run_argv[@]}"; do printf '<string>%s</string>' "$(xml "$a")"; done)</array>
  <key>WorkingDirectory</key><string>$(xml "$workdir")</string>
  <key>EnvironmentVariables</key><dict>
    <key>PATH</key><string>$(xml "${SERVICE_PATH:-$PATH}")</string>
    <key>HOME</key><string>$(xml "$HOME")</string>
    <key>${ENVP}PORT</key><string>$PORT</string>
    <key>${ENVP}PROVIDER</key><string>$(provider)</string>
    <key>${ENVP}SUPERVISED</key><string>1</string>
  </dict>
  <key>RunAtLoad</key><true/>
  <key>KeepAlive</key><true/>
  <key>StandardOutPath</key><string>$(xml "$log_dir/$LOG_NAME")</string>
  <key>StandardErrorPath</key><string>$(xml "$log_dir/$LOG_NAME")</string>
</dict></plist>
EOF
    launchctl bootout "gui/$(id -u)/$LABEL" >/dev/null 2>&1 || true
    launchctl bootstrap "gui/$(id -u)" "$plist"
  elif systemctl --user show-environment >/dev/null 2>&1; then
    SERVICE=systemd
    local unit="$UNIT_FILE"
    mkdir -p "$(dirname "$unit")"
    # what a person added to the service under the other names (a drop-in: systemctl --user edit) is this one's too
    local theirs
    theirs="$(other value UNIT_FILE).d"
    if [ -d "$theirs" ] && [ ! -e "$unit.d" ]; then cp -R "$theirs" "$unit.d"; fi
    cat >"$unit" <<EOF
[Unit]
Description=Goalyx
After=network-online.target

[Service]
WorkingDirectory=$(unit_value "$workdir")
ExecStart=$(for a in "${run_argv[@]}"; do printf '%s ' "$(unit_value "$a")"; done)
Environment="PATH=$(unit_value "${SERVICE_PATH:-$PATH}")" "${ENVP}PORT=$PORT" "${ENVP}PROVIDER=$(provider)" "${ENVP}SUPERVISED=1"
Restart=always
RestartSec=3

[Install]
WantedBy=default.target
EOF
    systemctl --user daemon-reload
    systemctl --user enable --now "$UNIT" >/dev/null 2>&1
    systemctl --user restart "$UNIT"
    # without lingering, user services stop when the last session ends (a server you SSH into)
    if [ "$(loginctl show-user "$(id -un)" -p Linger --value 2>/dev/null)" = no ]; then loginctl enable-linger "$(id -un)" >/dev/null 2>&1 || warn "Goalyx stops when you log out; keep it running with: sudo loginctl enable-linger $(id -un)"; fi
  else
    # no service manager for this user (a container, WSL without systemd): a background process
    SERVICE=process
    process_stop
    spawn_process "$log_dir"
    warn "no service manager here: Goalyx runs in the background but does not start again after a reboot ($CMD start)"
  fi
  wait_healthy
}

# where a binary install's log is
log_dir() { if is_mac; then echo "$HOME/Library/Logs/$LOGS_NAME"; else echo "$SHARE_DIR/logs"; fi; }

# no service manager: the engine as a background process, its pid recorded
spawn_process() { # spawn_process LOG_DIR
  mkdir -p "$SHARE_DIR" "$1"
  # exec: the background job is Goalyx itself, so its pid is the one recorded, and it holds none of this terminal
  (cd "$HOME" && export "${ENVP}PORT=$PORT" "${ENVP}PROVIDER=$(provider)" && exec nohup "$SHARE_DIR/releases/current/$CMD" serve </dev/null >>"$1/$LOG_NAME" 2>&1) &
  echo $! >"$SHARE_DIR/$PID_NAME"
}

process_stop() {
  local pid_file="$SHARE_DIR/$PID_NAME"
  [ -f "$pid_file" ] && kill "$(cat "$pid_file")" 2>/dev/null || true
  rm -f "$pid_file"
}

wait_healthy() {
  local i
  for i in $(seq 1 90); do healthy "$PORT" && { ok "Goalyx is running: http://127.0.0.1:$PORT"; return 0; }; sleep 1; done
  warn "Goalyx did not answer on port $PORT yet; see: $CMD logs"
  return 0
}

# ---------- Docker, the optional tool previews start services with ----------

DOCKER="docker"

# Docker installed and running; `optional` only warns when that fails
ensure_docker() {
  local need="${1:-required}"
  if have docker && docker info >/dev/null 2>&1; then ok "Docker $(docker version --format '{{.Server.Version}}' 2>/dev/null)"; return 0; fi
  if have docker && sudo_cmd docker info >/dev/null 2>&1; then DOCKER="sudo docker"; ok "Docker (through sudo until you log in again)"; return 0; fi
  if [ "$DRY" = 1 ]; then plan "install Docker$(is_mac && echo ' Desktop (Homebrew)' || echo ' (get.docker.com)')"; return 0; fi
  if ! have docker; then
    step "Installing Docker"
    if is_mac; then
      need_brew && brew install --cask docker || { [ "$need" = optional ] && { warn "Docker did not install"; return 1; }; fail "Docker did not install"; }
      note "Docker Desktop is free for personal use and small companies; larger companies need a paid subscription."
    else
      fetch_run https://get.docker.com sudo_cmd sh || { [ "$need" = optional ] && { warn "Docker did not install"; return 1; }; fail "Docker did not install; see https://docs.docker.com/engine/install/"; }
      sudo_cmd usermod -aG docker "$(id -un)" 2>/dev/null || true
    fi
  fi
  if is_mac; then
    open -a Docker 2>/dev/null || true
    note "waiting for Docker Desktop to start (accept its terms if it asks)…"
  else
    sudo_cmd systemctl enable --now docker >/dev/null 2>&1 || true
  fi
  local i
  for i in $(seq 1 120); do
    docker info >/dev/null 2>&1 && { DOCKER=docker; break; }
    sudo_cmd docker info >/dev/null 2>&1 && { DOCKER="sudo docker"; break; }
    sleep 2
  done
  if ! $DOCKER info >/dev/null 2>&1; then
    [ "$need" = optional ] && { warn "Docker is installed but not running yet"; return 1; }
    fail "Docker is installed but not running; start it, then run this again"
  fi
  ok "Docker $($DOCKER version --format '{{.Server.Version}}' 2>/dev/null)"
}

# ---------- the command, PATH, the end ----------

# the copy of this script the command runs, in the share folder
keep_installer() {
  mkdir -p "$SHARE_DIR" "$BIN_DIR"
  local self="${BASH_SOURCE[0]:-}"
  # run through `curl | bash` there is no file: fetch the same script for the command to use
  if [ -n "$self" ] && [ -f "$self" ]; then cp "$self" "$SHARE_DIR/install.sh.new"; else curl -fsSL "$RAW_URL" -o "$SHARE_DIR/install.sh.new"; fi
  mv "$SHARE_DIR/install.sh.new" "$SHARE_DIR/install.sh"
}

install_command() {
  if [ "$DRY" = 1 ]; then plan "add the $CMD command to $BIN_DIR"; return; fi
  keep_installer
  # the installer's verbs run the installer; every other command is the compiled engine's (ask, usage, doctor…)
  cat >"$BIN_DIR/$CMD" <<EOF
#!/usr/bin/env bash
# $PRODUCT's own command (written by its installer): $CMD start | stop | restart | status | logs | open | update | uninstall
# run the installer; anything else is Goalyx's CLI ($CMD ask, $CMD usage, $CMD doctor…), and $CMD status <goal>
case "\${1:-status}" in
  start|stop|restart|logs|open|update|uninstall) exec bash "$SHARE_DIR/install.sh" "\$@" ;;
  status) [ \$# -le 1 ] && exec bash "$SHARE_DIR/install.sh" status ;;
esac
exec "$BIN" "\$@"
EOF
  chmod +x "$BIN_DIR/$CMD"
}

# a command of the product's own, not a stranger's file: a link (the engine's own), or a script this installer wrote,
# which carries that line under either set's product name (installerCommandMark, packages/engine/src/cli-link.ts)
ours() { [ -L "$1" ] || { [ -f "$1" ] && grep -qs '(written by its installer)' "$1"; }; }

# The command under the other set of names becomes a shim (ADR-0133): it says the name in use once and runs it. Only a
# command of the product's own, and only once this set's command is there to run
shim_other_command() {
  local was old
  was="$(other value CMD)"
  old="$BIN_DIR/$was"
  if ! ours "$old" || [ ! -x "$BIN_DIR/$CMD" ]; then return 0; fi
  cat >"$old.new" <<EOF
#!/usr/bin/env bash
# $PRODUCT's own command (written by its installer) under the name it had: it says the name it has now and runs that
printf '%s\n' "$was is now $CMD: type $CMD instead ($was works until version 6)" >&2
exec "$BIN_DIR/$CMD" "\$@"
EOF
  chmod +x "$old.new"
  # moved over it whole: a link is replaced, not written through
  mv -f "$old.new" "$old"
}

# The block an install under the other set of names added to a shell profile gets this set's marks, and its fish file
# this set's name (ADR-0133); where this set's block is there too, the other one goes
move_shell_block() {
  local rc from_start from_end from_fish
  from_start="$(other value BLOCK_START)" from_end="$(other value BLOCK_END)" from_fish="$(other value FISH_FILE)"
  if [ -f "$from_fish" ]; then mkdir -p "$(dirname "$FISH_FILE")"; mv -f "$from_fish" "$FISH_FILE"; fi
  for rc in "$HOME/.zshrc" "$HOME/.bashrc" "$HOME/.bash_profile" "$HOME/.profile" "$FISH_FILE"; do
    if [ ! -f "$rc" ] || ! grep -q "^$from_start\$" "$rc"; then continue; fi
    if grep -q "^$BLOCK_START\$" "$rc"; then sed -i.bak "/^$from_start\$/,/^$from_end\$/d" "$rc"
    else sed -i.bak "s/^$from_start\$/$BLOCK_START/; s/^$from_end\$/$BLOCK_END/" "$rc"; fi
    rm -f "$rc.bak"
  done
}

# this set's block out of the shell profiles, and its fish file
remove_shell_block() {
  local rc
  for rc in "$HOME/.zshrc" "$HOME/.bashrc" "$HOME/.bash_profile" "$HOME/.profile"; do
    [ -f "$rc" ] && grep -q "$BLOCK_START" "$rc" && sed -i.bak "/$BLOCK_START/,/$BLOCK_END/d" "$rc" && rm -f "$rc.bak"
  done
  rm -f "$FISH_FILE"
}

modify_path() {
  local need="" dir
  for dir in "$BIN_DIR"; do
    case ":$ORIG_PATH:" in *":$dir:"*) ;; *) { [ -d "$dir" ] || [ "$DRY" = 1 ]; } && need="$need $dir" ;; esac
  done
  [ -z "$need" ] && return 0
  local shell_name rc line
  shell_name="$(basename "${SHELL:-bash}")"
  case "$shell_name" in
    zsh) rc="$HOME/.zshrc" ;;
    bash) rc="$HOME/.bashrc"; is_mac && rc="$HOME/.bash_profile" ;;
    fish) rc="$FISH_FILE" ;;
    *) rc="$HOME/.profile" ;;
  esac
  if [ "$MODIFY_PATH" = 0 ]; then
    note "add these to your PATH for new terminals:$need"
    return 0
  fi
  # there already, under either set's marks: the other set's block is given these marks when its install gives way
  grep -qs -e "$BLOCK_START" -e "$(other value BLOCK_START)" "$rc" && return 0
  [ "$shell_name" = fish ] && [ -f "$(other value FISH_FILE)" ] && return 0
  if [ "$DRY" = 1 ]; then plan "add$need to PATH in $rc"; return 0; fi
  mkdir -p "$(dirname "$rc")"
  if [ "$shell_name" = fish ]; then line="fish_add_path$need"; else line="export PATH=\"$(echo "$need" | sed 's/^ //; s/ /:/g'):\$PATH\""; fi
  printf '\n%s\n%s\n%s\n' "$BLOCK_START" "$line" "$BLOCK_END" >>"$rc"
  ok "added$need to PATH in $rc (new terminals)"
}

open_browser() {
  [ "$OPEN" = 1 ] || return 0
  local url="http://127.0.0.1:$PORT"
  if is_mac; then open "$url" 2>/dev/null || true
  elif [ -n "${DISPLAY:-}${WAYLAND_DISPLAY:-}" ] && have xdg-open; then xdg-open "$url" >/dev/null 2>&1 || true
  fi
}

finish() {
  [ "$DRY" = 1 ] && { printf '\n'; return 0; }
  printf '\n\033[1mGoalyx is set up (%s).\033[0m\n' "$MODE"
  [ "$MODE" = app ] && PORT="$(app_port)"
  if [ "$START" = 1 ] && healthy "$PORT"; then
    printf '  Open:     http://127.0.0.1:%s\n' "$PORT"
    open_browser
  else
    printf '  Start it: %s start\n' "$CMD"
  fi
  printf '  Manage:   %s status | logs | stop | start | update | uninstall\n' "$CMD"
  [ "$MODE" = app ] && printf '            and the Goalyx item in the menu bar\n'
  printf '\n'
}

# ---------- the command's verbs ----------

control() {
  case "$1" in
    start)
      if [ "$MODE" = app ]; then start_app
      else
        # a service under the other set of names, which this start takes over from (ADR-0133): the command follows
        local takes_over=0
        if [ "$NAMESET" = "$WRITTEN" ] && other service_there; then takes_over=1; fi
        pick_port; start_service; save_state
        if [ "$takes_over" = 1 ]; then BIN="$SHARE_DIR/releases/current/$CMD"; install_command; retire_other; fi
      fi ;;
    # a stop that leaves something answering fails, without the trap's line: stop_rest has said what is left
    stop) stop_service; stop_rest || exit 1 ;;
    # one that would not stop does not keep this one from starting again
    restart) stop_service; stop_rest || true; control start ;;
    status)
      # the app's port only while the app runs: otherwise whatever answers on 4111 is not this install
      if [ "$MODE" = app ]; then if app_running; then PORT="$(app_port)"; else printf 'Goalyx (app) in %s: \033[33mnot running\033[0m (%s start, or open %s)\n' "$APP" "$CMD" "$APP_BUNDLE"; return 0; fi; fi
      printf 'Goalyx (%s) in %s, port %s: ' "$MODE" "$(install_location)" "${PORT:-4111}"
      if ! healthy "${PORT:-4111}"; then printf '\033[33mnot answering\033[0m (%s start, %s logs)\n' "$CMD" "$CMD"
      elif this_running; then printf '\033[32mrunning\033[0m — http://127.0.0.1:%s\n' "${PORT:-4111}"
      else
        local pid
        pid="$(listener_pid "${PORT:-4111}")"
        printf '\033[33mnot running\033[0m; another Goalyx answers on port %s%s, not this install (%s stop stops it)\n' "${PORT:-4111}" "${pid:+ (pid $pid)}" "$CMD"
      fi ;;
    logs)
      if [ "$MODE" = app ]; then tail -n 200 -f "$HOME/Library/Logs/$LOGS_NAME/app.log"
      elif [ "$SERVICE" = systemd ]; then journalctl --user -u "$UNIT" -f -n 200
      else tail -n 200 -f "$(log_dir)/$LOG_NAME"; fi ;;
    open) [ "$MODE" = app ] && PORT="$(app_port)"; PORT="${PORT:-4111}"; open_browser; printf 'http://127.0.0.1:%s\n' "$PORT" ;;
    uninstall) uninstall ;;
  esac
}

# this install's own service, however it runs
stop_service() {
  if [ "$MODE" = app ]; then quit_app
  elif [ "$SERVICE" = launchd ]; then launchctl bootout "gui/$(id -u)/$LABEL" 2>/dev/null || true
  elif [ "$SERVICE" = systemd ]; then systemctl --user stop "$UNIT"
  else process_stop; fi
}

# The service of the set in use by what it left on disk, whatever a record says: there, stopped, forgotten, started
# again. So the other set's service is handled without its record, and nothing runs where nothing is.
service_there() { [ -f "$PLIST" ] || [ -f "$UNIT_FILE" ] || [ -f "$SHARE_DIR/$PID_NAME" ]; }
service_up() {
  if [ -f "$PLIST" ]; then launchctl print "gui/$(id -u)/$LABEL" >/dev/null 2>&1
  elif [ -f "$UNIT_FILE" ]; then systemctl --user is-active --quiet "$UNIT" 2>/dev/null
  else [ -f "$SHARE_DIR/$PID_NAME" ] && kill -0 "$(cat "$SHARE_DIR/$PID_NAME")" 2>/dev/null; fi
}
service_down() {
  if [ -f "$PLIST" ]; then launchctl bootout "gui/$(id -u)/$LABEL" >/dev/null 2>&1 || true; fi
  if [ -f "$UNIT_FILE" ]; then systemctl --user stop "$UNIT" >/dev/null 2>&1 || true; fi
  process_stop
}
service_forget() {
  rm -f "$PLIST" "$SHARE_DIR/$PID_NAME"
  if [ -f "$UNIT_FILE" ]; then
    systemctl --user disable "$UNIT" >/dev/null 2>&1 || true
    rm -f "$UNIT_FILE"
    systemctl --user daemon-reload >/dev/null 2>&1 || true
  fi
}
service_again() {
  if [ -f "$PLIST" ]; then launchctl bootstrap "gui/$(id -u)" "$PLIST"
  elif [ -f "$UNIT_FILE" ]; then systemctl --user start "$UNIT"
  else spawn_process "$(log_dir)"; fi
}
# the engines run from this set's share folder (…/releases/<version or current>/<command> serve): their pids. By ps,
# or from /proc on a Linux that has none (a small container)
engines() {
  local f pid
  {
    if have ps; then ps -A -ww -o pid= -o args= 2>/dev/null
    else
      for f in /proc/[0-9]*/cmdline; do
        pid="${f%/cmdline}"
        printf '%s %s\n' "${pid#/proc/}" "$(tr '\0' ' ' 2>/dev/null <"$f")"
      done
    fi
  } | awk -v p="$SHARE_DIR/releases/" -v e="$ENGINES" '{ i = index($0, p); if (i && substr($0, i + length(p)) ~ ("^[^/ ]+/" e " serve( |$)")) print $1 }' || true
}
engines_gone() { # engines_gone SECONDS → 0 once none is left
  local i
  for i in $(seq 1 "$1"); do [ -z "$(engines)" ] && return 0; sleep 1; done
  return 1
}

# The service under the other set of names stops, and its engine is gone: it holds the port and the data
stop_other() {
  other service_there || return 0
  other service_down
  other engines_gone 90 || warn "the install under the other names is still shutting down"
}
# An install under the other set of names has given way to this one (ADR-0133): its service is stopped, its command
# leads here, its shell block has these marks, and its service is forgotten. That last: while its unit or plist is there,
# a run cut off in here is finished at the next start. Its share folder stays, with the data's backup and its releases
retire_other() {
  [ "$NAMESET" = "$WRITTEN" ] || return 0
  stop_other
  shim_other_command
  move_shell_block
  if other service_there; then other service_forget; fi
}

# the process listening on a port: lsof, else ss (a Linux without lsof); empty when neither tells
listener_pid() { { { lsof -nP -t -iTCP:"$1" -sTCP:LISTEN 2>/dev/null || ss -Hltnp "sport = :$1" 2>/dev/null | sed -n 's/.*pid=\([0-9]*\).*/\1/p'; } | head -1; } || true; }
proc_command() { { ps -o command= -p "$1" 2>/dev/null || tr '\0' ' ' <"/proc/$1/cmdline" 2>/dev/null; } || true; }
# a Goalyx server: the compiled engine or the app's, under either set of names, or a checkout's bun (bun --watch apps/cli/src/main.ts serve)
product_serve() { printf '%s' "$1" | grep -qE "((^|/)$ENGINES|apps/cli/src/main\.ts) serve( |\$)"; }

# this install's own Goalyx answers: the app, its service, the process it started, or a compiled engine started by hand
# on its port (a checkout's bun is not this install)
this_running() {
  if [ "$MODE" = app ]; then app_running; return; fi
  case "$SERVICE" in
    launchd) launchctl print "gui/$(id -u)/$LABEL" >/dev/null 2>&1 && return 0 ;;
    systemd) systemctl --user is-active --quiet "$UNIT" 2>/dev/null && return 0 ;;
  esac
  [ -f "$SHARE_DIR/$PID_NAME" ] && kill -0 "$(cat "$SHARE_DIR/$PID_NAME")" 2>/dev/null && return 0
  local pid
  pid="$(listener_pid "${PORT:-4111}")"
  [ -n "$pid" ] && proc_command "$pid" | grep -qE "(^|/)$ENGINES serve"
}

# what the service's stop left on this install's port. A Goalyx still answering there was started some other way (a
# checkout run by hand, an older install): it is stopped as a service would be, with SIGTERM and its own shutdown.
# Whatever else answers is only named, and the stop fails; "Goalyx stopped" only once nothing answers
stop_rest() {
  local port pid cmd="" i
  port="$([ "$MODE" = app ] && app_port || true)"
  port="${port:-${PORT:-4111}}"
  for i in 1 2 3 4 5; do healthy "$port" || { ok "Goalyx stopped"; return 0; }; sleep 1; done
  pid="$(listener_pid "$port")"
  # the whole command is matched (a checkout's path can be long); a shorter one is shown
  [ -n "$pid" ] && cmd="$(proc_command "$pid")"
  if [ -n "$pid" ] && product_serve "$cmd" && kill "$pid" 2>/dev/null; then
    note "a Goalyx this install did not start answered on port $port (pid $pid: ${cmd:0:120}): stopping it"
    # its shutdown ends the goals' sessions and waits for what is writing (bounded, well under a minute)
    for i in $(seq 1 60); do kill -0 "$pid" 2>/dev/null || { ok "Goalyx stopped"; return 0; }; sleep 1; done
    warn "the Goalyx on port $port (pid $pid) is still shutting down after 60 seconds; see its terminal or log"
    return 1
  fi
  warn "something still answers on port $port${pid:+ (pid $pid: ${cmd:0:120})}, and it is not a Goalyx this command can stop: stop it where it runs${pid:+, or: kill $pid}"
  return 1
}

# the newest installer, run the same way as last time
update() {
  [ -n "$MODE" ] || { install; return; }
  local tmp
  tmp="$(mktemp)"
  if curl -fsSL "$RAW_URL" -o "$tmp"; then
    export "${ENVP}MODE=$MODE"
    exec bash "$tmp" install --yes
  fi
  warn "could not fetch the newest installer; updating with this one"
  YES=1 install
}

uninstall() {
  step "Removing Goalyx's service and command"
  if [ "$MODE" = app ]; then
    quit_app
    trash_app "$APP"
    local data="$HOME/Library/Application Support/$DATA_NAME"
    if [ "$PURGE" = 1 ] && [ -d "$data" ] && yesno "Delete $data, with Goalyx's data (goal history, settings)? Your repositories are not touched." n; then rm -rf "$data"; fi
  else
    stop_service >/dev/null 2>&1 || true
    rm -f "$PLIST"
    if [ "$SERVICE" = systemd ]; then systemctl --user disable "$UNIT" >/dev/null 2>&1 || true; rm -f "$UNIT_FILE"; systemctl --user daemon-reload || true; fi
    rm -rf "${SHARE_DIR:?}/releases"
    if [ "$PURGE" = 1 ] && [ -d "$SHARE_DIR/data" ] && yesno "Delete $SHARE_DIR/data, with Goalyx's data (goal history, settings)? Your repositories are not touched." n; then rm -rf "$SHARE_DIR/data" "$SHARE_DIR"/data-*; fi
  fi
  # the Node.js and GitHub CLI that setup put in $SHARE_DIR stay: other tools use them
  rm -f "$BIN_DIR/$CMD" "$STATE" "$SHARE_DIR/install.sh" "$SHARE_DIR/$PID_NAME"
  remove_shell_block
  # what an install under the other set of names left on this computer goes too (ADR-0133)
  other remove_leftovers
  local kept="in ~/Library/Application Support/$DATA_NAME"
  [ "$MODE" = binary ] && kept="in $SHARE_DIR/data"
  ok "Goalyx is removed$([ "$PURGE" = 1 ] || echo "; its data stays $kept ($CMD uninstall --purge deletes it)"). gh, uv and the other tools stay installed."
}

# What an install under the set in use left, by what is on disk: its service, the app its record names, its releases,
# its command, its record and its shell block. Its data stays, as the uninstalled install's does, unless --purge
remove_leftovers() {
  local app="" data
  # shellcheck disable=SC1090
  if [ -f "$STATE" ]; then app="$( (APP=""; . "$STATE"; printf '%s' "$APP") 2>/dev/null || true)"; fi
  if service_there; then service_down; service_forget; fi
  if [ -n "$app" ] && [ "$(basename "$app")" = "$APP_BUNDLE" ] && [ -d "$app" ]; then quit_app; trash_app "$app"; fi
  rm -rf "${SHARE_DIR:?}/releases"
  for data in "$HOME/Library/Application Support/$DATA_NAME" "$SHARE_DIR/data"; do
    if [ "$PURGE" = 1 ] && [ -d "$data" ] && yesno "Delete $data, with Goalyx's data (goal history, settings)? Your repositories are not touched." n; then
      rm -rf "$data"
      if [ "$data" = "$SHARE_DIR/data" ]; then rm -rf "$SHARE_DIR"/data-*; fi
    fi
  done
  if ours "$BIN_DIR/$CMD"; then rm -f "$BIN_DIR/$CMD"; fi
  rm -f "$STATE" "$SHARE_DIR/install.sh" "$SHARE_DIR/rename-hop.failed" "$SHARE_DIR/rename-hop.doing"
  remove_shell_block
}

# ---------- hop (ADR-0133): a binary install that runs from the other names' places moves to the written ones ----------
# The engine of 4.0.0 runs it from its release's own copy of this script, outside its service and with no terminal
# (under systemd with the user manager's bare environment):
#   install.sh hop --from-share DIR --port N --version V
#   1  the service under the other names stops, and its engine is gone
#   2  release V and the kept installer are copied to this set's share folder, beside DIR. The data folders are not
#      touched: the engine moved them (ADR-0134). Nor are the tools Setup unpacked: ~/.local/bin links into DIR, which stays
#   3  the installer's record is written under this set's names from the other one
#   4  the service is written under this set's names, started, and waited for until it answers on the port
#   5  it answers: the other names' service is forgotten, this set's command is written, the other command becomes a
#      shim, and the shell block gets this set's marks. DIR stays: it holds the data's backup and the earlier releases
#   6  it does not answer: the new service is stopped and removed with what 2 to 4 wrote (and nothing else of this set's
#      share folder), DIR/rename-hop.failed is written ({ "version", "reason", "at" }), and the other names' service is
#      started again
#   7  all of it is said in rename-hop.log, in this set's log folder, or the other set's when that cannot be made
# It ends with 0 only when the install runs under the written names; whenever it gives up, the reason is in that file.
# Safe to run again, and after a run that was cut off: each step looks at what is there. DIR/rename-hop.doing is there
# while a run is at work, so the next run knows a record under these names as a hop's own. A stop it can catch (a
# failing step, SIGTERM, SIGHUP) goes back by step 6. One it cannot (SIGKILL, the power) leaves things as they were at
# that moment, with nothing running until the next start, whose engine runs the hop again.
HOP_STAGE="" HOP_REASON=""

hop() {
  local from="$HOP_FROM" v="$VERSION" log
  [ -n "$from" ] && [ -n "$PORT" ] && [ -n "$v" ] || fail "hop takes --from-share DIR --port N --version V"
  [ -d "$from" ] || fail "hop: there is no folder $from"
  MODE=binary YES=1 OPEN=0 TTY=""
  # from here whatever ends the run leaves its reason in DIR
  HOP_STAGE=check
  trap hop_end EXIT
  trap 'HOP_REASON="${HOP_REASON:-the hop was stopped by a signal}"; exit 143' TERM INT HUP
  [ "$(basename "$from")" = "$(other value SHARE_NAME)" ] || hop_fail "$from is not the share folder of an install under the other names"
  # this set's share folder is the sibling of the other's, wherever that one is
  SHARE_DIR="$(dirname "$from")/$SHARE_NAME"
  # 7
  log="$(log_dir)"
  if ! mkdir -p "$log" 2>/dev/null; then log="$(other log_dir)"; mkdir -p "$log" 2>/dev/null || true; fi
  if [ -d "$log" ]; then exec >>"$log/rename-hop.log" 2>&1; fi
  printf '\n=== %s hop: %s %s from %s to %s, port %s ===\n' "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$CMD" "$v" "$from" "$SHARE_DIR" "$PORT"
  [ -x "$from/releases/$v/$CMD" ] || hop_fail "$from/releases/$v holds no $CMD"
  have curl || hop_fail "curl is needed to see the service answer"
  hop_keep || true
  # a record under these names that no hop was writing: this computer has an install under them already
  if [ -f "$STATE" ] && [ ! -f "$from/rename-hop.doing" ]; then
    service_up && healthy "$PORT" || hop_fail "an install under these names is recorded in $STATE and does not answer on port $PORT; start it with: $CMD start"
    note "an install under these names answers on port $PORT already: the one under the other names gives way"
    HOP_STAGE=finish
    hop_stop_other || warn "the install under the other names is still shutting down"
    hop_finish
    return 0
  fi
  # from here a run that stops goes back (6)
  HOP_STAGE=move
  : >"$from/rename-hop.doing"
  note "1: stopping the service under the other names"
  hop_stop_other || hop_fail "the install under the other names did not stop within 90 seconds"
  note "2: copying release $v and the installer to $SHARE_DIR"
  hop_copy || hop_fail "could not copy release $v to $SHARE_DIR/releases"
  note "3: writing $STATE"
  BIN="$SHARE_DIR/releases/current/$CMD"
  hop_record || hop_fail "could not write $STATE"
  note "4: the service under these names"
  if service_up; then
    note "it runs already"
    if [ -f "$PLIST" ]; then SERVICE=launchd; elif [ -f "$UNIT_FILE" ]; then SERVICE=systemd; else SERVICE=process; fi
    wait_healthy
  else start_service || true; fi
  healthy "$PORT" || hop_fail "the service under the new names did not answer on port $PORT within 90 seconds"
  hop_record || true
  HOP_STAGE=finish
  hop_finish
}

hop_fail() { HOP_REASON="$1"; fail "$1"; }

# 1: the service by its files; an engine started by hand from that folder is no service's, and is told the same way
hop_stop_other() {
  local pid
  other service_down
  if [ ! -f "$(other value PLIST)" ] && [ ! -f "$(other value UNIT_FILE)" ]; then
    for pid in $(other engines); do kill "$pid" 2>/dev/null || true; done
  fi
  other engines_gone 90
}

# 2: the release is copied beside its place and moved in whole, so a run cut off leaves no half folder taken as done
hop_copy() {
  local from="$HOP_FROM" v="$VERSION"
  mkdir -p "$SHARE_DIR/releases" || return 1
  if [ ! -d "$SHARE_DIR/releases/$v" ]; then
    rm -rf "$SHARE_DIR/releases/$v.hop"
    cp -RPp "$from/releases/$v" "$SHARE_DIR/releases/$v.hop" && mv "$SHARE_DIR/releases/$v.hop" "$SHARE_DIR/releases/$v" || return 1
  fi
  ln -sfn "$v" "$SHARE_DIR/releases/current" || return 1
  keep_installer
}

# 3: written beside its place and moved in whole
hop_record() { ( STATE="$STATE.hop"; save_state ) && mv -f "$STATE.hop" "$STATE"; }

# 4: what the service keeps from the one it takes over: the PATH that one was written with (this run's own is a
# service manager's bare one under systemd) and its launch profile
hop_keep() {
  local plist unit prefix
  plist="$(other value PLIST)" unit="$(other value UNIT_FILE)" prefix="$(other value ENVP)"
  if [ -f "$plist" ]; then
    SERVICE_PATH="$(sed -n 's|^ *<key>PATH</key><string>\(.*\)</string>$|\1|p' "$plist" | head -1 | sed 's/&lt;/</g; s/&gt;/>/g; s/&amp;/\&/g')"
    SERVICE_PROVIDER="$(sed -n "s|^ *<key>${prefix}PROVIDER</key><string>\(.*\)</string>\$|\1|p" "$plist" | head -1)"
  elif [ -f "$unit" ]; then
    SERVICE_PATH="$(sed -n 's/^Environment="PATH=\([^"]*\)".*/\1/p' "$unit" | head -1 | sed 's/%%/%/g')"
    SERVICE_PROVIDER="$(sed -n "s/^Environment=.*\"${prefix}PROVIDER=\([a-z]*\)\".*/\1/p" "$unit" | head -1)"
  fi
  [ -n "$SERVICE_PROVIDER" ] || SERVICE_PROVIDER="$(env_of PROVIDER 2>/dev/null)"
  case "$SERVICE_PROVIDER" in claude|codex|agy) ;; *) SERVICE_PROVIDER="" ;; esac
}

# 5
hop_finish() {
  note "5: the command, and what the other names left"
  BIN="$SHARE_DIR/releases/current/$CMD"
  install_command
  retire_other
  rm -f "$HOP_FROM/rename-hop.failed" "$HOP_FROM/rename-hop.doing"
  HOP_STAGE=moved
  ok "this install runs under its new names: $SHARE_DIR, the service on port $PORT, the command $CMD"
}

# however the run ends: before anything was touched only the reason is left; later it goes back; while finishing, the
# service under these names already answers, and the next run finishes
hop_end() {
  local code=$?
  trap - EXIT ERR
  trap '' TERM INT HUP
  set +e
  case "$HOP_STAGE" in
    check) hop_marker ;;
    move) hop_back ;;
    finish) warn "cut off while finishing; the service under these names answers, and the next run finishes" ;;
  esac
  exit "$code"
}

# 6: only what this hop wrote goes; the share folder itself and whatever else is in it (the data the engine moved) stay
hop_back() {
  local v="$VERSION" pid
  warn "6: going back to the service under the other names: ${HOP_REASON:-install.sh stopped where it did not expect to}"
  # the record first: cut off here, the command's verbs still find the install under the other names
  rm -f "$STATE" "$STATE.hop"
  service_down
  if ! engines_gone 30; then for pid in $(engines); do kill -9 "$pid" 2>/dev/null; done; fi
  service_forget
  # the drop-in the new service was given is the other one's copy, which stays
  if [ -d "$(other value UNIT_FILE).d" ]; then rm -rf "${UNIT_FILE:?}.d"; fi
  rm -f "$SHARE_DIR/install.sh" "$SHARE_DIR/install.sh.new"
  rm -rf "${SHARE_DIR:?}/releases/$v" "$SHARE_DIR/releases/$v.hop"
  if [ "$(readlink "$SHARE_DIR/releases/current" 2>/dev/null)" = "$v" ]; then rm -f "$SHARE_DIR/releases/current"; fi
  rmdir "$SHARE_DIR/releases" 2>/dev/null
  # the reason first: the engine that starts next reads it, and does not run the hop for this version again
  hop_marker
  other service_again
  rm -f "$HOP_FROM/rename-hop.doing"
}

hop_marker() {
  local file="$HOP_FROM/rename-hop.failed" reason
  reason="$(printf '%s' "${HOP_REASON:-install.sh stopped where it did not expect to; see rename-hop.log}" | tr '\n\t' '  ' | sed 's/\\/\\\\/g; s/"/\\"/g')"
  printf '{ "version": "%s", "reason": "%s", "at": "%s" }\n' "$VERSION_ARG" "$reason" "$(date -u +%Y-%m-%dT%H:%M:%SZ)" >"$file.new" && mv -f "$file.new" "$file"
}

main "$@"
