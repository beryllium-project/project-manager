#!/usr/bin/env bash
# Project Manager-run automation for ordinary owner work, under
# records/decisions/PMD-20261127-001-standing-automation-and-short-reports.md.
#
# The Project Manager runs this script itself. It starts one unattended
# owner session, prints read-only evidence for verifying a result, and
# makes a fast-forward backup push. It writes only under ignored scratch/
# in this repository. The owner session it starts writes its own
# repository under that repository's rules. No mode grants a human gate.

set -euo pipefail
export LC_ALL=C

usage() {
    cat >&2 <<'EOF'
Usage:
  owner-auto.sh run <component> <PMR-NNN>... [--keep-existing-changes]
                    [--note <file>] [--agent <name>]
  owner-auto.sh verify <component> <base-commit>
  owner-auto.sh push <component> [--public-confirmation "<exact statement>"]
                     [--human-confirmation "<exact statement>"]
  owner-auto.sh sessions

run       start one unattended owner session for open requests assigned to
          <component>: push-blocked, local commits only, logged under
          scratch/owner-auto/. Refuses Beryllium always, OS-security without
          PM_OSR_CONSENT, a component with an open Copilot session or a held
          writer lock, a fifth concurrent session, stale tasking, and a
          worktree with existing changes unless --keep-existing-changes.
          Each run leaves packet.md, session.log, state.txt, transcript.md,
          and usage.json in its own directory.
verify    read-only: commits after <base-commit> with their paths and
          trailers, worktree state, remote-tracking refs, and tag count.
push      fast-forward the checked-out branch to its upstream remote. A
          private remote is a backup and needs no confirmation, except
          where the component's own rules bar an automated push: such a
          component needs --human-confirmation with the responsible
          human's exact words for that push (PMD-20261127-002). None is
          listed now; communications and Helium admit the backup of one
          branch each, main and for-review, and another branch there
          needs those words (PMD-20261127-004). OS-security needs
          PM_OSR_CONSENT. A public
          remote needs --public-confirmation with the responsible human's
          exact words for that push, and a passing publication gate check.
          Never forces, never pushes tags, never touches Beryllium.
sessions  read-only: live Copilot CLI sessions and their directories.

Environment: PM_OWNER_AUTO_TIMEOUT (seconds, default 7200); PM_OSR_CONSENT
(the responsible human's exact yes for OS-security sessions and backups);
PM_OWNER_AUTO_PUSH_NEEDS_WORDS (space-separated components to add to the
push list that needs --human-confirmation).
EOF
}

die() {
    printf 'owner-auto: ERROR: %s\n' "$*" >&2
    exit 1
}

script_dir=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd -P) ||
    die "cannot resolve script directory"
default_root=$(CDPATH= cd -- "$script_dir/.." && pwd -P) ||
    die "cannot resolve Project Manager root"
pm_root=${PM_TASKING_ROOT:-$default_root}
pm_root=$(CDPATH= cd -- "$pm_root" 2>/dev/null && pwd -P) ||
    die "Project Manager repository is unreachable"
workspace_root=${PM_TASKING_WORKSPACE:-$(CDPATH= cd -- "$pm_root/.." && pwd -P)}
workspace_root=$(CDPATH= cd -- "$workspace_root" 2>/dev/null && pwd -P) ||
    die "workspace root is unreachable"
tasking=$pm_root/scripts/project-tasking.sh
gate=$pm_root/scripts/publication-gate.py
scratch=${PM_OWNER_AUTO_SCRATCH:-$pm_root/scratch/owner-auto}
lock_root=${PM_OWNER_SESSION_SCRATCH:-$pm_root/scratch/owner-sessions}
copilot_bin=${COPILOT_BIN:-copilot}
copilot_home=${COPILOT_HOME:-$HOME/.copilot}
time_limit=${PM_OWNER_AUTO_TIMEOUT:-7200}
decision=PMD-20261127-001
max_sessions=4
# Components whose own rules bar an automated push. PMD-20261127-001 changes
# no component's rules, so a component listed here is pushed only with the
# responsible human's words for that push (PMD-20261127-002). None is listed
# now: communications and Helium changed their own rules on the responsible
# human's standing word (PMD-20261127-004). The variable can only add names;
# the tests use it for a fixture component.
push_needs_human_words=()
read -r -a push_needs_human_words <<<"${PM_OWNER_AUTO_PUSH_NEEDS_WORDS:-}"
# Components whose own rules admit the Project Manager's backup of one named
# branch only (PMD-20261127-004). Another branch there needs the responsible
# human's words for that push.
declare -A push_only_branch=([communications]=main [helium-te-poc]=for-review)
# Every launch pins the SOP default (PMD-20261201-001, PMD-20261108-003).
copilot_model=claude-opus-5.5
copilot_effort=max
copilot_context=long_context

git_safe() {
    git -c core.hooksPath=/dev/null -c core.fsmonitor=false \
        -c credential.helper= -c protocol.allow=never \
        -c pager.status=false -c pager.log=false -c pager.show=false \
        -c pager.diff=false "$@"
}

component=
component_entry=
component_root=
resolve_component() {
    component=$1
    [[ $component =~ ^[a-z0-9][a-z0-9-]*$ ]] || die "invalid component name: $component"
    [[ $component != project-manager ]] ||
        die "the Project Manager repository is not an owner component"
    [[ $component != beryllium-hypervisor ]] ||
        die "Beryllium is the responsible human's own working repository; the Project Manager never starts a session or pushes there ($decision)"
    [[ -f $pm_root/outbox/tasking/$component.md ]] ||
        die "no generated tasking for a registered component named $component"
    component_entry=$workspace_root/$component
    [[ -d $component_entry ]] || die "component entry is unreachable: $component"
    component_root=$(CDPATH= cd -- "$component_entry" 2>/dev/null && pwd -P) ||
        die "component repository is unreachable: $component"
    [[ $(git_safe -C "$component_root" rev-parse --show-toplevel 2>/dev/null || true) == "$component_root" ]] ||
        die "component entry is not a repository root: $component"
}

# Live Copilot CLI sessions as "pid<TAB>working directory".
live_sessions() {
    local lock dir pid cwd
    for lock in "$copilot_home"/session-state/*/inuse.*.lock; do
        [[ -e $lock ]] || continue
        dir=${lock%/*}
        pid=${lock##*/inuse.}
        pid=${pid%.lock}
        [[ $pid =~ ^[0-9]+$ && -d /proc/$pid ]] || continue
        cwd=$(sed -n 's/^cwd: //p' "$dir/workspace.yaml" 2>/dev/null | head -n 1) || cwd=
        [[ -n $cwd ]] || continue
        printf '%s\t%s\n' "$pid" "$cwd"
    done
}

# Prints the process ID of a live session inside the component, if any.
session_open_in_component() {
    local pid cwd physical
    while IFS=$'\t' read -r pid cwd; do
        physical=$(CDPATH= cd -- "$cwd" 2>/dev/null && pwd -P) || physical=$cwd
        case $physical/ in
        "$component_root"/*) printf '%s\n' "$pid"; return 0 ;;
        esac
        case $cwd/ in
        "$component_entry"/*) printf '%s\n' "$pid"; return 0 ;;
        esac
    done < <(live_sessions)
    return 1
}

held_writer_locks() {
    local file count=0
    for file in "$lock_root"/locks/*.lock; do
        [[ -f $file ]] || continue
        if ! (exec 9<"$file" && flock -n 9) 2>/dev/null; then
            count=$((count + 1))
        fi
    done
    printf '%s\n' "$count"
}

take_writer_lock() {
    command -v flock >/dev/null 2>&1 || die "flock is required for one-writer owner sessions"
    [[ ! -L $lock_root/global ]] || die "the global maintenance lock directory is a symbolic link"
    mkdir -p -- "$lock_root/global" "$lock_root/locks"
    [[ ! -L $lock_root/global/maintenance.lock ]] ||
        die "the global maintenance lock is a symbolic link"
    exec {global_fd}>>"$lock_root/global/maintenance.lock"
    flock -n -s "$global_fd" || die "the global maintenance reservation is held"
    exec {lock_fd}>"$lock_root/locks/$component.lock"
    flock -n "$lock_fd" || die "another owner session holds the writer reservation: $component"
}

# The session's push block rewrites ordinary remote addresses only. An
# explicit push address is outside it, so refuse one that could be used. A
# bare marker word, such as the one that disables a remote, is harmless.
refuse_usable_push_address() {
    local key value
    while read -r key value; do
        [[ -n $key ]] || continue
        if [[ $value == *[:/]* || -e $component_root/$value ]]; then
            die "$component has an explicit push address (${key}), which the push block cannot cover"
        fi
    done < <(git_safe -C "$component_root" config --get-regexp '^remote\..*\.pushurl$' 2>/dev/null || true)
}

write_packet() {
    local pmr instruction
    printf '# Project Manager-started unattended owner session packet v2\n\n'
    printf -- '- **Component:** `%s`\n' "$component"
    printf -- '- **Logical workspace entry:** `%s`\n' "$component_entry"
    printf -- '- **Physical repository root:** `%s`\n' "$component_root"
    printf -- '- **Expected component branch:** `%s`\n' "$component_branch"
    printf -- '- **Expected component HEAD:** `%s`\n' "$component_head"
    printf -- '- **Observed upstream:** `%s`\n' "$component_upstream"
    printf -- '- **Source Project Manager commit:** `%s`\n' "$pm_head"
    printf -- '- **Source request blob:** `%s`\n' "$request_blob"
    if [[ -n $agent ]]; then
        printf -- '- **Selected component agent:** `%s`\n' "$agent"
    else
        printf -- '- **Selected component agent:** ordinary default context\n'
    fi
    printf -- '- **Selected requests:**'
    printf ' `%s`' "${pmrs[@]}"
    printf '\n\n'
    cat <<EOF
## Why this session exists

The responsible human directed the Project Manager to start routine owner
sessions itself instead of handing launch commands back. That standing
direction is Project Manager decision record \`$decision\`
(\`$pm_root/records/decisions/$decision-standing-automation-and-short-reports.md\`).
Where a request note below says that the human starts the session, that
direction is the start.

No human is watching this session, and none can answer a question in it.

## Project Manager coordination inputs

- Component card: \`$pm_root/components/$component.md\`
- Generated current tasking: \`$pm_root/outbox/tasking/$component.md\`
- Authoritative request table: \`$pm_root/outbox/component-requests.md\`
- Durable return vocabulary: \`$pm_root/templates/owner-return.md\`

## Session contract

This packet selects work; it does not grant or infer implementation
authorization, source admission, exact-target acceptance, review approval,
risk acceptance, sign-off, licensing, redistribution, publication, release,
formal verification, hardware validation, a push, or a remote change.

1. Work only in \`$component_root\`. Treat every sibling repository and this
   packet as read-only tasking evidence.
2. Before editing, report \`pwd\` and \`pwd -P\`; verify the branch and exact
   HEAD above, the worktree state described below, local owner instructions,
   the component handoff, and absence of another writer. Stop on any
   mismatch.
3. Run the exact fail-closed resolver below. Its PM commit and request blob
   must match this packet. Never fall back to session history, task databases,
   background agents, prior chat, or memory. If your local instructions do
   not allow running this form, do not run it: use the form they admit, or
   compare \`$pm_root/outbox/tasking/$component.md\` with this packet using
   read-only file tools, and stop on any mismatch.

   \`\`\`sh
   PM_TASKING_ROOT=$pm_root \\
   PM_TASKING_WORKSPACE=$workspace_root \\
   bash $tasking resolve $component
   \`\`\`
4. Complete only the selected PMRs. Keep their scopes and evidence distinct.
5. Do not ask the human anything; nobody can answer. If a selected PMR needs
   a responsible-human decision, do not guess: complete what needs no
   decision, record one stable question in the durable return with result
   \`needs_human\`, a recommended safe default, and what it would and would
   not authorize, and stop that part. Never infer an unanswered gate.
6. Load \`cross-repo-collaboration\` before substantively consuming,
   incorporating, qualifying, or applying sibling research or analysis.
   Pointer-only record/decline/defer does not trigger it. A missing or
   read-only source ledger grants no source write.
7. Do not perform another PMR, push, fetch, pull, add or change a remote,
   tag, publish, release, change repository visibility, run \`gh\`, or modify
   a sibling repository. Pushing is blocked for this session by deny rules
   and at the Git level; do not try to work around either, and do not change
   Git configuration. Ending with local commits ahead of the remote is the
   expected result, even where a local instruction bundles commit and push.
   After the Project Manager has verified your return, it backs your commits
   up itself where the remote is private; a public push stays the
   responsible human's decision.
   The Git-level block rewrites every push address to an unusable local path
   for this session only. Any tool that reads the push address, including
   the publication gate's \`check\`, therefore reports the remote as a local
   path. That is an artifact of this session, not a fact about the
   repository: do not record it as a finding, and do not rely on a gate run
   made in this session as evidence about a push.
8. Use the component's maintained validation. Review the exact diff and
   changed paths. Commit validated owner work locally, by exact path, with
   the relevant PMR identifiers and the Copilot co-author trailer.
9. Append or refresh the component handoff's structured
   \`## Project Manager return\` with result, exact work/return commits and
   paths, validation and known failures, branch/upstream/ahead-behind state,
   backup state, active-session state, released reservation, and requested PM
   action. State there that the Project Manager started this session
   unattended under \`$decision\`. Commit that return. A blocked or partial
   result is valid; never create success-shaped fallback evidence.
10. Sub-agents and tasks follow the multi-model SOP \`PMD-20261201-001\`
    (\`$pm_root/records/decisions/PMD-20261201-001-multi-model-sop.md\`):
    \`$copilot_model\` with reasoning effort \`$copilot_effort\` and
    context tier \`$copilot_context\` by default, named on each launch. A
    code or security review, and the one review round that complex coding
    or planning gets, defaults to a model that the record admits for
    review, of a different family from the work, at the maximum effort and
    context tier the record lists, also named on the launch. If the
    user-level hook denies that launch under \`PMD-20261006-001\`, its
    installed copy predates the record: run the review on
    \`$copilot_model\` and say so in the return.
11. End with a short plain summary: the result for each PMR, the commits,
    the changed paths, the validation results, and the final
    \`git status --short\` output.
12. Stricter component-local instructions remain controlling, except that
    nothing in them authorizes a push in this session.

EOF
    if [[ -n $existing_changes ]]; then
        cat <<EOF
## Changes that were already in this worktree

Before this session started, \`git status --porcelain\` showed:

\`\`\`text
$existing_changes
\`\`\`

They are the responsible human's or an earlier session's work. Leave every
one of them exactly as it is: do not edit, stage, commit, move, delete,
stash, clean, or revert them, unless a selected request below is expressly
about them. Commit only paths you changed for the selected requests, by
exact path. At the end, \`git status --short\` must show the same entries,
apart from any that a selected request told you to handle.

EOF
    else
        printf '## Worktree state\n\nThe worktree was clean before this session started. Leave it clean.\n\n'
    fi
    if [[ -n $note ]]; then
        printf '## Limits specific to this session\n\n'
        cat -- "$note"
        printf '\n'
    fi
    printf '## Local instructions to inspect when present\n\n'
    for instruction in .github/copilot-instructions.md CLAUDE.md AGENT-INTERFACE.md \
        HANDOFF.md meta/handoff.md COLLAB.md CONTRIBUTING.md README.md review-log.md; do
        if [[ -e $component_root/$instruction ]]; then
            printf -- '- `%s`\n' "$instruction"
        fi
    done
    printf '\n## Exact Project Manager request packets\n\n'
    for pmr in "${pmrs[@]}"; do
        env PM_TASKING_ROOT="$pm_root" PM_TASKING_WORKSPACE="$workspace_root" \
            bash "$tasking" dispatch "$component" "$pmr" ||
            die "cannot select $pmr for $component"
        printf '\n---\n\n'
    done
}

cmd_run() {
    local keep_changes=0 pid running base packet_sha block log statelog rc
    local after_head after_status name prefix pmr
    local -a args unset_args
    (($# >= 2)) || { usage; exit 2; }
    resolve_component "$1"
    shift
    pmrs=()
    note=
    agent=
    while (($#)); do
        case $1 in
        --keep-existing-changes) keep_changes=1 ;;
        --note)
            (($# >= 2)) || die "--note needs a file"
            note=$2
            shift
            [[ -f $note ]] || die "note file not found: $note"
            ;;
        --agent)
            (($# >= 2)) || die "--agent needs a name"
            agent=$2
            shift
            [[ $agent =~ ^[a-z0-9][a-z0-9-]*$ ]] || die "invalid agent name: $agent"
            ;;
        PMR-*)
            [[ $1 =~ ^PMR-[0-9]{3,}$ ]] || die "invalid request identifier: $1"
            pmrs+=("$1")
            ;;
        *) die "unknown argument: $1" ;;
        esac
        shift
    done
    ((${#pmrs[@]} >= 1)) || die "name at least one request"
    if [[ $component == osr-claude && -z ${PM_OSR_CONSENT:-} ]]; then
        die "OS-security is ask-first: set PM_OSR_CONSENT to the responsible human's exact yes for sessions in that repository"
    fi
    [[ $time_limit =~ ^[0-9]+$ ]] || die "PM_OWNER_AUTO_TIMEOUT must be a number of seconds"

    [[ $(git_safe -C "$pm_root" rev-parse --show-toplevel 2>/dev/null || true) == "$pm_root" ]] ||
        die "Project Manager repository is invalid"
    git_safe -C "$pm_root" diff --quiet HEAD -- outbox/component-requests.md ||
        die "the request table has uncommitted changes; commit it and regenerate tasking first"
    env PM_TASKING_ROOT="$pm_root" PM_TASKING_WORKSPACE="$workspace_root" \
        bash "$tasking" check >/dev/null ||
        die "generated Project Manager tasking is stale"
    pm_head=$(git_safe -C "$pm_root" rev-parse --verify HEAD) ||
        die "cannot resolve Project Manager HEAD"
    request_blob=$(git_safe -C "$pm_root" rev-parse --verify HEAD:outbox/component-requests.md) ||
        die "cannot resolve committed request table"
    for pmr in "${pmrs[@]}"; do
        env PM_TASKING_ROOT="$pm_root" PM_TASKING_WORKSPACE="$workspace_root" \
            bash "$tasking" dispatch "$component" "$pmr" >/dev/null 2>&1 ||
            die "$pmr is not an open request assigned to $component"
    done

    if pid=$(session_open_in_component); then
        die "a Copilot session is open in $component (process $pid); not starting a second writer"
    fi
    running=$(held_writer_locks)
    ((running < max_sessions)) || die "$max_sessions owner sessions are already running"
    take_writer_lock

    component_head=$(git_safe -C "$component_root" rev-parse --verify HEAD) ||
        die "cannot resolve component HEAD"
    component_branch=$(git_safe -C "$component_root" symbolic-ref --quiet --short HEAD 2>/dev/null || true)
    [[ -n $component_branch ]] || die "$component is on a detached HEAD"
    component_upstream=$(git_safe -C "$component_root" rev-parse \
        --abbrev-ref --symbolic-full-name '@{upstream}' 2>/dev/null || true)
    [[ -n $component_upstream ]] || component_upstream=none
    existing_changes=$(git_safe -C "$component_root" status --porcelain 2>/dev/null)
    if [[ -n $existing_changes ]] && ((!keep_changes)); then
        die "$component has uncommitted changes; pass --keep-existing-changes to run beside changes that were already there"
    fi
    if [[ -n $agent ]]; then
        [[ -f $component_root/.github/agents/$agent.agent.md ]] ||
            die "selected component agent is unavailable: $agent"
    fi
    refuse_usable_push_address
    command -v "$copilot_bin" >/dev/null 2>&1 || die "Copilot CLI is unavailable: $copilot_bin"
    command -v timeout >/dev/null 2>&1 || die "timeout is required"

    mkdir -p -- "$scratch"
    base=$(mktemp -d "$scratch/$(date -u +%Y%m%dT%H%M%SZ)-$component-$(IFS=-; printf '%s' "${pmrs[*]}").XXXXXX") ||
        die "cannot create the session directory"
    statelog=$base/state.txt
    log=$base/session.log
    write_packet >"$base/packet.md"
    packet_sha=$(sha256sum -- "$base/packet.md")
    packet_sha=${packet_sha%% *}

    # Git-level push block for the session: keep the user's own global
    # configuration (and so the publication gate hooks) and rewrite every
    # network push address to a path that cannot exist.
    block=$base/push-block.gitconfig
    {
        printf '# owner-auto push block (%s); used only through GIT_CONFIG_GLOBAL.\n' "$decision"
        printf '[include]\n'
        for name in "$HOME/.gitconfig" "${XDG_CONFIG_HOME:-$HOME/.config}/git/config"; do
            if [[ -f $name ]]; then
                printf '\tpath = %s\n' "$name"
            fi
        done
        printf '[url "file:///dev/null/push-blocked-by-project-manager/"]\n'
        for prefix in https:// http:// ssh:// git:// git@; do
            printf '\tpushInsteadOf = %s\n' "$prefix"
        done
    } >"$block"

    args=(--no-auto-update --yolo
        "--deny-tool=shell(git push)" "--deny-tool=shell(gh:*)"
        "--deny-tool=shell(git remote)" "--deny-tool=shell(git tag)"
        "--deny-tool=shell(git fetch)" "--deny-tool=shell(git pull)"
        --no-ask-user
        --model "$copilot_model" --reasoning-effort "$copilot_effort"
        --context "$copilot_context"
        -C "$component_entry" --share "$base/transcript.md"
        --usage-output-file "$base/usage.json")
    if [[ -n $agent ]]; then
        args+=(--agent "$agent")
    fi
    prompt="Read the complete owner-session packet at $base/packet.md. First verify its SHA-256 is $packet_sha and this repository HEAD is $component_head. If either check fails, stop. Then follow only that packet. No human is present in this session: do not wait for input, and record any genuine unresolved gate in the durable return as the packet says."

    # Do not leak this session's own Copilot and Git variables into the child.
    unset_args=()
    while IFS= read -r name; do
        case $name in
        COPILOT_HOME) ;;
        COPILOT_* | GIT_CONFIG_COUNT | GIT_CONFIG_KEY_* | GIT_CONFIG_VALUE_* | \
            GIT_ASKPASS | GIT_COMMITTER_* | GIT_AUTHOR_* | GIT_OPTIONAL_LOCKS | \
            GIT_TERMINAL_PROMPT)
            unset_args+=(-u "$name")
            ;;
        esac
    done < <(compgen -e)

    {
        printf 'component\t%s\nrequests\t%s\n' "$component" "${pmrs[*]}"
        printf 'packet\t%s\npacket-sha256\t%s\n' "$base/packet.md" "$packet_sha"
        printf 'pm-head\t%s\nrequest-blob\t%s\n' "$pm_head" "$request_blob"
        printf 'branch\t%s\nbase-head\t%s\nupstream\t%s\n' \
            "$component_branch" "$component_head" "$component_upstream"
        printf 'existing-changes\t%s\n' "$([[ -n $existing_changes ]] && echo yes || echo no)"
        if [[ $component == osr-claude ]]; then
            printf 'osr-consent\t%s\n' "$PM_OSR_CONSENT"
        fi
        printf 'started\t%s\n' "$(date -u +%FT%TZ)"
        printf 'launch\t%s %s -p <packet locator>\n' "$copilot_bin" "${args[*]}"
    } >"$statelog"
    printf 'owner-auto run: %s %s from %s (directory %s)\n' \
        "$component" "${pmrs[*]}" "${component_head:0:12}" "$base"

    set +e
    env "${unset_args[@]}" GIT_CONFIG_GLOBAL="$block" \
        timeout "$time_limit" "$copilot_bin" "${args[@]}" -p "$prompt" >"$log" 2>&1
    rc=$?
    set -e

    after_head=$(git_safe -C "$component_root" rev-parse --verify HEAD 2>/dev/null || echo unknown)
    after_status=$(git_safe -C "$component_root" status --porcelain 2>/dev/null || true)
    {
        printf 'finished\t%s\nexit\t%s\nafter-head\t%s\n' "$(date -u +%FT%TZ)" "$rc" "$after_head"
        printf 'after-worktree\t%s\n' "$([[ -n $after_status ]] && echo dirty || echo clean)"
        if [[ -n $after_status ]]; then
            printf '%s\n' "$after_status" | sed 's/^/after-status\t/'
        fi
    } >>"$statelog"
    printf 'owner-auto done: %s exit %s, %s -> %s, worktree %s (state %s)\n' \
        "$component" "$rc" "${component_head:0:12}" "${after_head:0:12}" \
        "$([[ -n $after_status ]] && echo dirty || echo clean)" "$statelog"
    exit "$rc"
}

cmd_verify() {
    local base commit upstream counts status
    (($# == 2)) || { usage; exit 2; }
    resolve_component "$1"
    base=$2
    [[ $base =~ ^[0-9a-f]{7,40}$ ]] || die "base commit must be a hexadecimal hash"
    git_safe -C "$component_root" rev-parse --verify --quiet "$base^{commit}" >/dev/null ||
        die "base commit not found in $component: $base"
    git_safe -C "$component_root" merge-base --is-ancestor "$base" HEAD ||
        die "HEAD of $component does not descend from $base: history changed"
    printf 'component\t%s\n' "$component"
    printf 'branch\t%s\n' "$(git_safe -C "$component_root" symbolic-ref --quiet --short HEAD 2>/dev/null || echo detached)"
    printf 'base\t%s\n' "$(git_safe -C "$component_root" rev-parse --verify "$base^{commit}")"
    printf 'head\t%s\n' "$(git_safe -C "$component_root" rev-parse --verify HEAD)"
    status=$(git_safe -C "$component_root" status --porcelain 2>/dev/null)
    if [[ -n $status ]]; then
        printf 'worktree\tdirty\n'
        printf '%s\n' "$status" | sed 's/^/status\t/'
    else
        printf 'worktree\tclean\n'
    fi
    upstream=$(git_safe -C "$component_root" rev-parse \
        --abbrev-ref --symbolic-full-name '@{upstream}' 2>/dev/null || true)
    if [[ -n $upstream ]]; then
        counts=$(git_safe -C "$component_root" rev-list --left-right --count "$upstream...HEAD")
        printf 'upstream\t%s\nbehind\t%s\nahead\t%s\n' "$upstream" "${counts%%[[:space:]]*}" "${counts##*[[:space:]]}"
    else
        printf 'upstream\tnone\n'
    fi
    printf '# commits after the base, oldest first\n'
    while IFS= read -r commit; do
        git_safe -C "$component_root" show --no-patch \
            --format='commit%x09%H%x09%an%x09%s' "$commit"
        git_safe -C "$component_root" show --no-patch \
            --format='%(trailers:only,unfold)' "$commit" | sed '/^$/d; s/^/trailer\t/'
        git_safe -C "$component_root" show --no-ext-diff --format= --name-status "$commit" |
            sed '/^$/d; s/^/path\t/'
    done < <(git_safe -C "$component_root" rev-list --reverse "$base..HEAD")
    printf '# remote-tracking refs, as of the last fetch or push\n'
    git_safe -C "$component_root" for-each-ref \
        --format='remote-ref%09%(refname:short)%09%(objectname)' refs/remotes
    printf 'tags\t%s\n' "$(git_safe -C "$component_root" tag --list | wc -l | tr -d ' ')"
}

cmd_push() {
    local confirmation='' human_words='' name branch upstream remote counts behind ahead pid url kind log
    (($# >= 1)) || { usage; exit 2; }
    resolve_component "$1"
    shift
    while (($#)); do
        case $1 in
        --public-confirmation)
            (($# >= 2)) || die "--public-confirmation needs the responsible human's exact words"
            confirmation=$2
            shift
            [[ -n $confirmation ]] || die "--public-confirmation needs the responsible human's exact words"
            ;;
        --human-confirmation)
            (($# >= 2)) || die "--human-confirmation needs the responsible human's exact words"
            human_words=$2
            shift
            [[ -n $human_words ]] || die "--human-confirmation needs the responsible human's exact words"
            ;;
        *) die "unknown argument: $1" ;;
        esac
        shift
    done
    for name in ${push_needs_human_words[@]+"${push_needs_human_words[@]}"}; do
        [[ $component != "$name" || -n $human_words ]] ||
            die "$component's own rules bar an automated push; it needs the responsible human's words for this push (--human-confirmation; PMD-20261127-002)"
    done
    [[ $component != osr-claude || -n ${PM_OSR_CONSENT:-} ]] ||
        die "OS-security is ask-first: set PM_OSR_CONSENT to the responsible human's exact yes for that repository"
    branch=$(git_safe -C "$component_root" symbolic-ref --quiet --short HEAD 2>/dev/null) ||
        die "$component is on a detached HEAD"
    if [[ -n ${push_only_branch[$component]:-} && $branch != "${push_only_branch[$component]}" && -z $human_words ]]; then
        die "$component's own rules admit the Project Manager's backup of ${push_only_branch[$component]} only; pushing $branch needs the responsible human's words for that push (--human-confirmation; PMD-20261127-004)"
    fi
    upstream=$(git_safe -C "$component_root" rev-parse \
        --abbrev-ref --symbolic-full-name '@{upstream}' 2>/dev/null) ||
        die "branch $branch of $component has no upstream; choosing one is the responsible human's decision"
    remote=${upstream%%/*}
    [[ ${upstream#*/} == "$branch" ]] ||
        die "upstream $upstream does not match branch $branch"
    counts=$(git_safe -C "$component_root" rev-list --left-right --count "$upstream...HEAD")
    behind=${counts%%[[:space:]]*}
    ahead=${counts##*[[:space:]]}
    ((behind == 0)) ||
        die "not a fast-forward: $branch is $behind commit(s) behind $upstream"
    if ((ahead == 0)); then
        printf 'owner-auto push: %s %s is level with %s; nothing to push\n' "$component" "$branch" "$upstream"
        return 0
    fi
    if pid=$(session_open_in_component); then
        die "a Copilot session is open in $component (process $pid); not pushing under it"
    fi
    take_writer_lock
    [[ -z $(git_safe -C "$component_root" config --get "remote.$remote.pushurl" 2>/dev/null || true) ]] ||
        die "remote $remote of $component has an explicit push address; pushing there is the responsible human's decision"
    url=$(git_safe -C "$component_root" config --get "remote.$remote.url") ||
        die "remote $remote of $component has no address"
    kind=$(python3 -I -B "$gate" classify "$url" 2>/dev/null | awk '{ print $1; exit }') || kind=
    mkdir -p -- "$scratch"
    log=$(mktemp --suffix=.log "$scratch/$(date -u +%Y%m%dT%H%M%SZ)-$component-push.XXXXXX") ||
        die "cannot create the push log"
    {
        printf 'component\t%s\nbranch\t%s\nupstream\t%s\nahead\t%s\n' "$component" "$branch" "$upstream" "$ahead"
        printf 'head\t%s\nremote-visibility\t%s\n' "$(git_safe -C "$component_root" rev-parse --verify HEAD)" "${kind:-unknown}"
        [[ -z $human_words ]] || printf 'human-confirmation\t%s\n' "$human_words"
        [[ $component != osr-claude ]] || printf 'os-security-consent\t%s\n' "${PM_OSR_CONSENT:-}"
    } >"$log"
    case $kind in
    private) ;;
    public)
        [[ -n $confirmation ]] ||
            die "$remote of $component is public, so pushing publishes; it needs the responsible human's confirmation for this push ($decision)"
        printf 'public-confirmation\t%s\n' "$confirmation" >>"$log"
        python3 -I -B "$gate" check --repo "$component_root" --remote "$remote" >>"$log" 2>&1 ||
            die "the publication gate refused the push of $component (see $log)"
        ;;
    *)
        die "cannot establish that $remote of $component is private (gate classification: ${kind:-unknown})"
        ;;
    esac
    # Plain fast-forward: no force, no tags; installed hooks stay active.
    git -C "$component_root" push "$remote" "$branch" >>"$log" 2>&1 ||
        die "git push failed for $component (see $log)"
    counts=$(git_safe -C "$component_root" rev-list --left-right --count "$upstream...HEAD")
    [[ ${counts##*[[:space:]]} == 0 ]] ||
        die "$component is still ahead of $upstream after the push (see $log)"
    printf 'result\tpushed\n' >>"$log"
    printf 'owner-auto push: %s %s -> %s (%s remote, %s commit(s)); log %s\n' \
        "$component" "$branch" "$upstream" "$kind" "$ahead" "$log"
}

cmd_sessions() {
    (($# == 0)) || { usage; exit 2; }
    printf '# live Copilot CLI sessions (pid, working directory)\n'
    live_sessions
}

(($# >= 1)) || { usage; exit 2; }
mode=$1
shift
case $mode in
run) cmd_run "$@" ;;
verify) cmd_verify "$@" ;;
push) cmd_push "$@" ;;
sessions) cmd_sessions "$@" ;;
*)
    usage
    exit 2
    ;;
esac
