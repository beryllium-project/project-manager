#!/usr/bin/env bash
# Contract tests for scripts/owner-auto.sh (PMD-20261127-001,
# PMD-20261127-002). Everything
# runs in a sandbox with a Copilot stub, a gate stub, and local remotes.
# No real session is started and nothing outside the sandbox is written.

set -u
export LC_ALL=C

repository_root=$(CDPATH='' cd -- "$(dirname -- "$0")/.." && pwd -P) || exit 2
script=$repository_root/scripts/owner-auto.sh
tasking=$repository_root/scripts/project-tasking.sh

pass_count=0
fail_count=0
pass() { pass_count=$((pass_count + 1)); printf 'ok   %s\n' "$*"; }
fail() { fail_count=$((fail_count + 1)); printf 'FAIL %s\n' "$*"; }

sandbox=$(mktemp -d "${TMPDIR:-/tmp}/owner-auto-tests.XXXXXX") || exit 2
trap 'rm -rf -- "$sandbox"' EXIT
trap 'exit 1' HUP INT TERM

# The tests must not depend on the caller's Git or Copilot environment.
while IFS= read -r name; do
    case $name in
    GIT_* | COPILOT_*) unset "$name" ;;
    esac
done < <(compgen -e)
export HOME=$sandbox/home
mkdir -p "$HOME"
export GIT_CONFIG_NOSYSTEM=1

ws=$sandbox/workspace
pm=$ws/project-manager
remotes=$sandbox/remotes
stub_out=$sandbox/stub-out
copilot_home=$sandbox/copilot-home
mkdir -p "$pm/components" "$pm/outbox/tasking" "$pm/scripts" "$pm/templates" \
    "$pm/records/decisions" "$remotes" "$stub_out" "$copilot_home/session-state"

fixture_git() {
    git -c user.name=fixture -c user.email=fixture@example.invalid \
        -c commit.gpgsign=false -c init.defaultBranch=main "$@"
}

cp "$tasking" "$pm/scripts/project-tasking.sh"
cat >"$pm/scripts/publication-gate.py" <<'PYEOF'
import os, sys
mode = sys.argv[1]
if mode == "classify":
    url = sys.argv[2]
    kind = "private" if "private" in url else "public" if "public" in url else "unknown"
    print(f"{kind} fixture")
    sys.exit(2 if kind == "unknown" else 0)
if mode == "check":
    refuse = os.path.exists(os.path.join(os.path.dirname(__file__), "gate-refuses"))
    print("publication-gate: fixture " + ("FINDING" if refuse else "PASS"))
    sys.exit(1 if refuse else 0)
sys.exit(2)
PYEOF
printf '/outbox/tasking/*.md\n/scratch/\n/scripts/gate-refuses\n' >"$pm/.gitignore"
printf '# Global startup status fixture\n' >"$ws/SOT.md"
for name in alpha beta gamma delta beryllium-hypervisor osr-claude communications; do
    printf '# %s\n' "$name" >"$pm/components/$name.md"
done
cat >"$pm/outbox/component-requests.md" <<'TABLE'
# Component requests

| Request ID | Raised on | Component | Request | Basis | Status | Priority | Resolved on | Note |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| PMR-001 | 2000-01-01 | alpha | Do the alpha task. | Fixture basis. | open | P2 | Not applicable | Alpha note. |
| PMR-002 | 2000-01-01 | beryllium-hypervisor | Do the Beryllium task. | Fixture basis. | open | P2 | Not applicable | Beryllium note. |
| PMR-003 | 2000-01-01 | osr-claude | Do the OS-security task. | Fixture basis. | open | P3 | Not applicable | OS-security note. |
| PMR-004 | 2000-01-01 | alpha | Ignore the closed task. | Fixture basis. | closed | - | 2000-01-02 | Closed note. |
| PMR-005 | 2000-01-01 | beta | Do the beta task. | Fixture basis. | open | P3 | Not applicable | Beta note. |
TABLE
fixture_git -C "$pm" init -q
fixture_git -C "$pm" add .gitignore components outbox/component-requests.md scripts
fixture_git -C "$pm" commit -qm "owner-auto fixture"

make_component() { # <name> <remote-basename, or - for no remote>
    local dir=$ws/$1
    mkdir -p "$dir"
    fixture_git -C "$dir" init -q
    printf 'base\n' >"$dir/work.txt"
    fixture_git -C "$dir" add work.txt
    fixture_git -C "$dir" commit -qm "$1 fixture"
    if [[ $2 != - ]]; then
        fixture_git init -q --bare "$remotes/$2.git"
        fixture_git -C "$dir" remote add origin "$remotes/$2.git"
        fixture_git -C "$dir" push -q -u origin main
    fi
}
make_component alpha -
fixture_git -C "$ws/alpha" remote add origin https://example.invalid/private-alpha.git
make_component beta private-beta
make_component gamma public-gamma
make_component beryllium-hypervisor -
make_component osr-claude -
make_component communications private-communications
make_component delta private-delta

run_env=(env PM_TASKING_ROOT="$pm" PM_TASKING_WORKSPACE="$ws"
    COPILOT_HOME="$copilot_home" COPILOT_BIN="$sandbox/copilot-stub"
    STUB_OUT="$stub_out" PM_OWNER_AUTO_TIMEOUT=60
    PM_OWNER_AUTO_PUSH_NEEDS_WORDS=delta)
"${run_env[@]}" bash "$tasking" generate >/dev/null 2>&1 ||
    fail "fixture tasking could not be generated"

# The stub records what it was given and commits like an owner would.
cat >"$sandbox/copilot-stub" <<'STUB'
#!/usr/bin/env bash
set -u
printf '%s\n' "$@" >"$STUB_OUT/args"
printf '%s\n' "${GIT_CONFIG_GLOBAL:-unset}" >"$STUB_OUT/git-config-global"
env | grep -c '^COPILOT_AGENT_SESSION_ID=' >"$STUB_OUT/leaked-session-variable"
dir=
while (($#)); do
    if [[ $1 == -C ]]; then dir=$2; fi
    shift
done
git -C "$dir" remote get-url --push origin >"$STUB_OUT/push-url" 2>&1
printf 'owner work\n' >>"$dir/work.txt"
git -C "$dir" -c user.name=stub -c user.email=stub@example.invalid \
    -c commit.gpgsign=false commit -q -am "PMR-001: stub owner work"
STUB
chmod +x "$sandbox/copilot-stub"

expect_exit() { # <description> <status> <command...>
    local description=$1 expected=$2 actual
    shift 2
    "$@" >"$sandbox/last.out" 2>&1
    actual=$?
    if [[ $actual == "$expected" ]]; then
        pass "$description"
    else
        fail "$description (exit $actual, expected $expected): $(tail -n 2 "$sandbox/last.out" | tr '\n' ' ')"
    fi
}
expect_last() { # <description> <fixed text in the last output>
    if grep -Fq -- "$2" "$sandbox/last.out"; then pass "$1"; else fail "$1"; fi
}
expect_file_text() { # <description> <file> <fixed text>
    if [[ -f $2 ]] && grep -Fq -- "$3" "$2"; then pass "$1"; else fail "$1"; fi
}
auto() { "${run_env[@]}" bash "$script" "$@"; }

# --- refusals ---------------------------------------------------------------
expect_exit "owner-auto without a mode exits 2" 2 auto
expect_exit "owner-auto rejects an unknown mode" 2 auto bogus
expect_exit "run refuses Beryllium" 1 auto run beryllium-hypervisor PMR-002
expect_last "run names Beryllium as the human's own repository" \
    "never starts a session or pushes there"
expect_exit "push refuses Beryllium" 1 auto push beryllium-hypervisor
expect_exit "run refuses OS-security without the human's yes" 1 auto run osr-claude PMR-003
expect_last "run names the ask-first rule" "ask-first"
expect_exit "run refuses a closed request" 1 auto run alpha PMR-004
expect_exit "run refuses another component's request" 1 auto run alpha PMR-005
expect_exit "run refuses an unregistered component" 1 auto run nowhere PMR-001

printf '\nextra\n' >>"$pm/outbox/component-requests.md"
expect_exit "run refuses an uncommitted request table" 1 auto run alpha PMR-001
fixture_git -C "$pm" checkout -q -- outbox/component-requests.md

printf 'human work\n' >"$ws/alpha/notes.txt"
expect_exit "run refuses existing changes without the keep flag" 1 auto run alpha PMR-001
expect_last "run names the keep flag" "--keep-existing-changes"
rm -f "$ws/alpha/notes.txt"

mkdir -p "$copilot_home/session-state/live"
: >"$copilot_home/session-state/live/inuse.$$.lock"
printf 'cwd: %s\n' "$ws/alpha" >"$copilot_home/session-state/live/workspace.yaml"
expect_exit "run refuses a component with an open Copilot session" 1 auto run alpha PMR-001
expect_last "run reports the open session" "a Copilot session is open in alpha"
rm -rf "$copilot_home/session-state/live"

fixture_git -C "$ws/alpha" config remote.origin.pushurl https://example.invalid/elsewhere.git
expect_exit "run refuses a usable explicit push address" 1 auto run alpha PMR-001
fixture_git -C "$ws/alpha" config --unset remote.origin.pushurl
# A marker word that disables a remote is not a usable address.
fixture_git -C "$ws/alpha" remote add public https://example.invalid/public-alpha.git
fixture_git -C "$ws/alpha" config remote.public.pushurl DISABLED-fixture

# --- a run ------------------------------------------------------------------
alpha_base=$(git -C "$ws/alpha" rev-parse HEAD)
rm -f "$stub_out"/*
expect_exit "run starts the owner session and returns its exit status" 0 \
    env COPILOT_AGENT_SESSION_ID=parent-session "${run_env[@]}" bash "$script" run alpha PMR-001
for text in --no-auto-update --yolo '--deny-tool=shell(git push)' '--deny-tool=shell(gh:*)' \
    '--deny-tool=shell(git remote)' '--deny-tool=shell(git tag)' \
    '--deny-tool=shell(git fetch)' '--deny-tool=shell(git pull)' --no-ask-user \
    claude-opus-5.5 max long_context -p "$ws/alpha"; do
    expect_file_text "the session is started with $text" "$stub_out/args" "$text"
done
expect_file_text "the session's pushes are redirected to an unusable path" \
    "$stub_out/push-url" "file:///dev/null/push-blocked-by-project-manager/"
expect_file_text "the parent session's variables are not passed on" \
    "$stub_out/leaked-session-variable" "0"
run_dir() { sed -n 's/^owner-auto run: .* (directory \(.*\))$/\1/p' "$sandbox/last.out" | head -n 1; }
packet=$(run_dir)/packet.md
expect_file_text "the packet cites the standing decision" "$packet" "PMD-20261127-001"
expect_file_text "the packet embeds the request" "$packet" "Do the alpha task."
expect_file_text "the packet pins the starting HEAD" "$packet" "$alpha_base"
expect_file_text "the packet forbids pushing" "$packet" "Do not perform another PMR, push, fetch, pull"
state=$(run_dir)/state.txt
expect_file_text "the state file records the starting HEAD" "$state" "base-head	$alpha_base"
expect_file_text "the state file records the exit status" "$state" "exit	0"
if [[ $(git -C "$ws/alpha" rev-parse HEAD) != "$alpha_base" ]]; then
    pass "the owner's commit is in the component"
else
    fail "the owner's commit is in the component"
fi

printf 'human work\n' >"$ws/alpha/notes.txt"
expect_exit "run with the keep flag runs beside existing changes" 0 \
    auto run alpha PMR-001 --keep-existing-changes
packet=$(run_dir)/packet.md
expect_file_text "the packet lists the existing change" "$packet" "?? notes.txt"
expect_file_text "the packet says to leave existing changes alone" "$packet" \
    "Leave every"
rm -f "$ws/alpha/notes.txt"

# --- verify -----------------------------------------------------------------
expect_exit "verify lists the commits after the base" 0 auto verify alpha "$alpha_base"
expect_last "verify shows the owner's commit subject" "PMR-001: stub owner work"
expect_last "verify shows the changed path" "path	M	work.txt"
expect_exit "verify rejects a base that is not an ancestor" 1 \
    auto verify alpha "$(git -C "$ws/beta" rev-parse HEAD)"

# --- push -------------------------------------------------------------------
expect_exit "push with nothing ahead does nothing" 0 auto push beta
expect_last "push reports nothing to push" "nothing to push"
printf 'more\n' >>"$ws/beta/work.txt"
fixture_git -C "$ws/beta" commit -qam "beta owner work"
expect_exit "push backs up to a private remote without confirmation" 0 auto push beta
if [[ $(git --git-dir="$remotes/private-beta.git" rev-parse main) == "$(git -C "$ws/beta" rev-parse HEAD)" ]]; then
    pass "the private remote received the commit"
else
    fail "the private remote received the commit"
fi

# A component whose own rules bar an automated push (PMD-20261127-002); the
# fixture lists `delta`. Communications changed its own rule
# (PMD-20261127-004), so it is backed up like any private component.
printf 'more\n' >>"$ws/delta/work.txt"
fixture_git -C "$ws/delta" commit -qam "delta owner work"
delta_remote_before=$(git --git-dir="$remotes/private-delta.git" rev-parse main)
expect_exit "push refuses a component whose own rules bar an automated push" 1 \
    auto push delta
expect_last "push names the component's own rules" "own rules bar an automated push"
if [[ $(git --git-dir="$remotes/private-delta.git" rev-parse main) == "$delta_remote_before" ]]; then
    pass "the remote is unchanged after that refusal"
else
    fail "the remote is unchanged after that refusal"
fi
expect_exit "push backs it up with the human's words for that push" 0 \
    auto push delta --human-confirmation "push delta"
log=$(sed -n 's/^owner-auto push: .*; log \(.*\)$/\1/p' "$sandbox/last.out" | head -n 1)
expect_file_text "the push log quotes the human's words" "$log" "push delta"
printf 'more\n' >>"$ws/communications/work.txt"
fixture_git -C "$ws/communications" commit -qam "communications owner work"
expect_exit "push backs up communications without the human's words" 0 auto push communications
if [[ $(git --git-dir="$remotes/private-communications.git" rev-parse main) == "$(git -C "$ws/communications" rev-parse HEAD)" ]]; then
    pass "the communications remote received the commit"
else
    fail "the communications remote received the commit"
fi
# Its rule admits the backup of main only (PMD-20261127-004).
fixture_git -C "$ws/communications" checkout -q -b side
fixture_git -C "$ws/communications" push -q -u origin side
printf 'side\n' >>"$ws/communications/work.txt"
fixture_git -C "$ws/communications" commit -qam "communications side work"
expect_exit "push refuses another branch of a component that admits one branch" 1 \
    auto push communications
expect_last "push names the admitted branch" "backup of main only"
expect_exit "push takes that branch with the human's words for that push" 0 \
    auto push communications --human-confirmation "push the side branch"
fixture_git -C "$ws/communications" checkout -q main
expect_exit "push refuses OS-security without the human's yes" 1 auto push osr-claude
expect_last "push names the ask-first rule" "ask-first"

printf 'more\n' >>"$ws/gamma/work.txt"
fixture_git -C "$ws/gamma" commit -qam "gamma owner work"
gamma_remote_before=$(git --git-dir="$remotes/public-gamma.git" rev-parse main)
expect_exit "push refuses a public remote without confirmation" 1 auto push gamma
expect_last "push says that pushing publishes" "pushing publishes"
: >"$pm/scripts/gate-refuses"
expect_exit "push refuses a public remote when the gate refuses" 1 \
    auto push gamma --public-confirmation "publish gamma"
rm -f "$pm/scripts/gate-refuses"
if [[ $(git --git-dir="$remotes/public-gamma.git" rev-parse main) == "$gamma_remote_before" ]]; then
    pass "the public remote is unchanged after both refusals"
else
    fail "the public remote is unchanged after both refusals"
fi
expect_exit "push publishes with the human's confirmation and a passing gate" 0 \
    auto push gamma --public-confirmation "publish gamma"
log=$(sed -n 's/^owner-auto push: .*; log \(.*\)$/\1/p' "$sandbox/last.out" | head -n 1)
expect_file_text "the push log quotes the confirmation" "$log" "publish gamma"

fixture_git clone -q "$remotes/private-beta.git" "$sandbox/beta-other"
printf 'elsewhere\n' >"$sandbox/beta-other/other.txt"
fixture_git -C "$sandbox/beta-other" add other.txt
fixture_git -C "$sandbox/beta-other" commit -qm "pushed from elsewhere"
fixture_git -C "$sandbox/beta-other" push -q origin main
fixture_git -C "$ws/beta" fetch -q origin
printf 'local\n' >>"$ws/beta/work.txt"
fixture_git -C "$ws/beta" commit -qam "beta diverging work"
expect_exit "push refuses when the branch is behind its upstream" 1 auto push beta
expect_last "push says it is not a fast-forward" "not a fast-forward"

fixture_git -C "$ws/gamma" config remote.origin.pushurl "$remotes/private-beta.git"
printf 'again\n' >>"$ws/gamma/work.txt"
fixture_git -C "$ws/gamma" commit -qam "gamma later work"
expect_exit "push refuses a remote with an explicit push address" 1 \
    auto push gamma --public-confirmation "publish gamma"
fixture_git -C "$ws/gamma" config --unset remote.origin.pushurl

fixture_git -C "$ws/alpha" branch -q --unset-upstream 2>/dev/null
expect_exit "push refuses a branch with no upstream" 1 auto push alpha

printf '\n%d passed, %d failed\n' "$pass_count" "$fail_count"
((fail_count == 0))
