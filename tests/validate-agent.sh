#!/usr/bin/env bash
# Contract suite for the project-manager component: agent definitions, skill,
# instructions, interface documents, maintained scripts, and fixtures.

set -u
export LC_ALL=C

repository_root=$(CDPATH= cd -- "$(dirname -- "$0")/.." && pwd -P) || {
    printf 'validate-agent: ERROR: cannot resolve repository root\n' >&2
    exit 2
}
cd -- "$repository_root" || exit 2

fixtures=$repository_root/tests/fixtures
valid_pm=$fixtures/valid-pm
fixture_workspace=$fixtures/workspace
ledgers=$fixtures/ledgers

pass_count=0
fail_count=0

pass() {
    pass_count=$((pass_count + 1))
    printf 'ok   %s\n' "$*"
}

fail() {
    fail_count=$((fail_count + 1))
    printf 'FAIL %s\n' "$*"
}

sandbox=$(mktemp -d "${TMPDIR:-/tmp}/project-manager-tests.XXXXXX") || exit 2
external_cleanup_paths=()
cleanup() {
    local path
    for path in "${external_cleanup_paths[@]}"; do
        rm -rf -- "$path"
    done
    rm -rf -- "$sandbox"
}
trap cleanup EXIT
trap 'exit 1' HUP INT TERM

require_file() {
    if [[ -f $1 ]]; then
        pass "file exists: ${1#"$repository_root/"}"
    else
        fail "file is missing: ${1#"$repository_root/"}"
    fi
}

require_executable() {
    if [[ -x $1 ]]; then
        pass "file is executable: ${1#"$repository_root/"}"
    else
        fail "file is not executable: ${1#"$repository_root/"}"
    fi
}

normalized() {
    # Prose with every whitespace run collapsed, so a statement is found
    # regardless of how its Markdown paragraph is wrapped.
    tr -s '[:space:]' ' ' <"$1"
}

require_text() {
    if [[ -f $1 ]] && normalized "$1" | grep -Fq -- "$2"; then
        pass "${1#"$repository_root/"} states: $2"
    else
        fail "${1#"$repository_root/"} does not state: $2"
    fi
}

require_pattern() {
    # Line-anchored regex; use for front matter and other single-line facts.
    if [[ -f $1 ]] && grep -Eq -- "$2" "$1"; then
        pass "${1#"$repository_root/"} matches: $2"
    else
        fail "${1#"$repository_root/"} does not match: $2"
    fi
}

require_prose() {
    # Regex against wrap-normalized prose; use for multi-word statements.
    if [[ -f $1 ]] && normalized "$1" | grep -Eq -- "$2"; then
        pass "${1#"$repository_root/"} matches: $2"
    else
        fail "${1#"$repository_root/"} does not match: $2"
    fi
}

refute_pattern() {
    if [[ -f $1 ]] && grep -Eq -- "$2" "$1"; then
        fail "${1#"$repository_root/"} must not match: $2"
    else
        pass "${1#"$repository_root/"} does not match: $2"
    fi
}

expect_pass() {
    local description=$1
    shift
    if "$@" >/dev/null 2>&1; then
        pass "$description"
    else
        fail "$description (expected success, command failed)"
    fi
}

expect_fail() {
    local description=$1
    shift
    if "$@" >/dev/null 2>&1; then
        fail "$description (expected failure, command succeeded)"
    else
        pass "$description"
    fi
}

expect_exit() {
    local description=$1 expected=$2 actual
    shift 2
    "$@" >/dev/null 2>&1
    actual=$?
    if ((actual == expected)); then
        pass "$description (exit $actual)"
    else
        fail "$description (expected exit $expected, got $actual)"
    fi
}

expect_output() {
    local description=$1 needle=$2 output
    shift 2
    output=$("$@" 2>/dev/null)
    if printf '%s\n' "$output" | grep -Fq -- "$needle"; then
        pass "$description"
    else
        fail "$description (output lacks: $needle)"
    fi
}

# --- layout ------------------------------------------------------------------

agent=$repository_root/.github/agents/project-manager.agent.md
auditor=$repository_root/.github/agents/pm-auditor.agent.md
skill=$repository_root/.github/skills/beryllium-project-management/SKILL.md
instructions=$repository_root/.github/copilot-instructions.md
interface=$repository_root/AGENT-INTERFACE.md
roster=$repository_root/AGENT-ROSTER.md
readme=$repository_root/README.md
handoff=$repository_root/HANDOFF.md
governance_hook=$repository_root/scripts/beryllium-governance-hook.sh
governance_hook_config=$repository_root/scripts/beryllium-governance-hook.json.in
governance_installer=$repository_root/scripts/beryllium-governance.sh

for f in "$agent" "$auditor" "$skill" \
    "$instructions" "$interface" "$roster" "$readme" "$handoff" \
    "$governance_hook" "$governance_hook_config" "$governance_installer" \
    "$repository_root/.gitignore" \
    "$repository_root/inbox/README.md" "$repository_root/records/README.md" \
    "$repository_root/records/assurance/helium-te-fv-pathfinder.md" \
    "$repository_root/queue/README.md" "$repository_root/queue/LEDGER.md" \
    "$repository_root/outbox/component-requests.md" \
    "$repository_root/outbox/owner-recovery/README.md" \
    "$repository_root/outbox/owner-recovery/PMR-101.tsv" \
    "$repository_root/templates/owner-agent-response.md" \
    "$repository_root/templates/owner-return.md" \
    "$repository_root/templates/decision.md" \
    "$repository_root/templates/ledger-row.md" \
    "$repository_root/templates/request-row.md"; do
    require_file "$f"
done

# PMD-20261006-001 retired the scope reviewer and its skill (C2).
for retired in "$repository_root/.github/agents/beryllium-scope-review.agent.md" \
    "$repository_root/.github/skills/beryllium-scope-management"; do
    if [[ -e $retired || -L $retired ]]; then
        fail "retired path still exists: ${retired#"$repository_root/"}"
    else
        pass "retired path is absent: ${retired#"$repository_root/"}"
    fi
done

owner_recovery=$repository_root/scripts/owner-recovery.sh
require_text "$owner_recovery" '[[ -f $tasking && -r $tasking ]]'
require_file "$owner_recovery"
require_pattern "$owner_recovery" '^set -euo pipefail$'
require_text "$owner_recovery" 'HUMAN-RUN'
require_text "$owner_recovery" 'outbox/owner-recovery'
require_text "$owner_recovery" 'prior owner session is not recorded closed'
require_text "$owner_recovery" 'component dirty state does not match the recovery specification'
require_text "$owner_recovery" 'component tracked diff does not match the recovery specification'
require_text "$owner_recovery" 'recovery requires exactly one visible component request'
require_text "$owner_recovery" 'script --quiet --flush --return'
require_text "$owner_recovery" 'GIT_OPTIONAL_LOCKS=0'
require_text "$owner_recovery" 'the available script command is not the required util-linux implementation'
require_text "$owner_recovery" 'request table changed before Copilot launch'
require_text "$owner_recovery" 'component branch changed before Copilot launch'
expect_pass "owner-recovery passes bash -n" bash -n "$owner_recovery"

expect_pass "governance hook passes bash -n" bash -n "$governance_hook"
expect_pass "governance installer passes bash -n" \
    bash -n "$governance_installer"
expect_pass "governance hook config is valid JSON" \
    jq -e '.version == 1 and (.hooks.preToolUse | type == "array")' \
    "$governance_hook_config"
require_text "$governance_hook_config" \
    '"matcher": "task|run_dynamic_workflow"'
require_text "$governance_hook_config" '"timeoutSec": 30'
require_text "$governance_hook_config" 'BERYLLIUM_TRACKED_TARGETS'
require_text "$governance_hook_config" 'BERYLLIUM_UNLISTED_MODELS'
require_text "$governance_hook" 'permissionDecision:"deny"'
require_text "$governance_hook" 'modifiedArgs'
require_text "$governance_hook" 'reasoning_effort'
require_text "$governance_hook" 'context_tier'
require_text "$governance_hook" 'claude-opus-5.5'
require_text "$governance_hook" 'long_context'
require_text "$governance_hook" 'PMD-20261201-001'
require_text "$governance_hook" 'BERYLLIUM_UNLISTED_MODELS'
require_text "$governance_hook" \
    'Beryllium SOP PMD-20261201-001 allows only the models it names, with claude-opus-5.5 as the default; other models are denied.'
require_text "$governance_hook" \
    "Beryllium SOP PMD-20261201-001 requires reasoning_effort \$required_effort, the selected model's maximum; other values are denied."
require_text "$governance_hook" \
    "Beryllium SOP PMD-20261201-001 requires context_tier \$required_context, the selected model's maximum; other values are denied."
require_text "$governance_hook" 'git_parent ls-files -s --'
refute_pattern "$governance_hook" \
    'curl[[:space:]]|wget[[:space:]]|sqlite3|>>[^#]*\.log'
refute_pattern "$governance_hook" \
    'PMD-20261006-001|gpt-5\.3-codex|security-(evidence|research|finding-review)|beryllium-scope-review|capability exception'
require_text "$governance_installer" 'HUMAN-RUN'
require_text "$governance_installer" 'PMD-20261201-001'
require_text "$governance_installer" '.publication-gate/unlisted-models.json'
require_text "$governance_installer" 'BERYLLIUM_UNLISTED_MODELS'
require_text "$governance_installer" 'COPILOT_HOME'
require_text "$governance_installer" 'settings.json'
require_text "$governance_installer" 'disableAllHooks'
require_text "$governance_installer" 'disabledHooks'
require_text "$governance_installer" 'sha256sum'
require_text "$governance_installer" '.model == "claude-opus-5.5"'
require_text "$governance_installer" '(.planModel // .model) == "claude-opus-5.5"'
require_text "$governance_installer" 'planEffortLevel'
require_text "$governance_installer" 'planContextTier'
require_text "$governance_installer" \
    'retired_agent_dest=$copilot_home/agents/beryllium-scope-review.agent.md'
require_text "$governance_installer" \
    'retired_skill_dir=$copilot_home/skills/beryllium-scope-management'
refute_pattern "$governance_installer" \
    '(agent|skill)_source=|\.github/(agents|skills)/'
# Every committed version of each retired source must be a known retired
# content hash, so install and uninstall can remove any copy ever installed.
for retired_source in .github/agents/beryllium-scope-review.agent.md \
    .github/skills/beryllium-scope-management/SKILL.md; do
    retired_source_hashes=$(
        git log --format=%H --all -- "$retired_source" |
            while IFS= read -r retired_commit; do
                git cat-file -e "$retired_commit:$retired_source" \
                    2>/dev/null || continue
                git show "$retired_commit:$retired_source" |
                    sha256sum | awk '{ print $1 }'
            done | sort -u
    )
    if [[ -z $retired_source_hashes ]]; then
        fail "no committed version of retired $retired_source was found"
    fi
    for retired_hash in $retired_source_hashes; do
        require_text "$governance_installer" "$retired_hash"
    done
done
require_text "$governance_installer" \
    'Configuration, matcher, and environment changes require a new Copilot CLI session'
require_text "$governance_installer" \
    'registered hook may execute this replaced script body at its next matching call'
require_text "$governance_installer" \
    'uninstall while governed sessions are idle'
require_text "$governance_installer" \
    'cp -p -- "${destinations[$i]}" "${backups[$i]}"'
require_text "$governance_installer" \
    'mv -f -- "${staged[$i]}" "${destinations[$i]}"'
require_text "$governance_installer" \
    'mv -f -- "${backups[$rollback_i]}"'
refute_pattern "$governance_installer" \
    'mv -- "\$\{destinations\[\$i\]\}" "\$stage/backup\.\$i"'
refute_pattern "$governance_installer" \
    'ln -s|sqlite|telemetry|inotify|sleep[[:space:]]|flock|pgrep|TEST_|--ack|--force|--yes'

for component in helium-te-poc formal-verification-research osr-claude \
    beryllium-hypervisor cheri-riscv-notes cheri-hypervisor-research provenance-review \
    analysis-workbook threat-modeler security-reviewer communications; do
    require_file "$repository_root/components/$component.md"
    require_text "$repository_root/components/$component.md" "# $component"
    require_text "$repository_root/components/$component.md" '**Ownership:**'
done

for script in inspect-components.sh pull-queues.sh new-record.sh validate-pm.sh owner-actions.sh owner-session.sh \
    maintenance-reservation.sh; do
    require_executable "$repository_root/scripts/$script"
    require_pattern "$repository_root/scripts/$script" '^set -(euo pipefail|u)$'
    require_text "$repository_root/scripts/$script" 'export LC_ALL=C'
done
require_file "$repository_root/scripts/project-tasking.sh"
require_pattern "$repository_root/scripts/project-tasking.sh" '^set -euo pipefail$'
require_text "$repository_root/scripts/project-tasking.sh" 'export LC_ALL=C'
require_text "$repository_root/scripts/project-tasking.sh" 'workspace://SOT.md'
require_text "$repository_root/scripts/project-tasking.sh" \
    'global startup/status anchor changed; regenerate tasking views'
expect_pass "project-tasking passes bash -n" \
    bash -n "$repository_root/scripts/project-tasking.sh"
refute_pattern "$repository_root/scripts/project-tasking.sh" \
    'git_pm (add|commit|push|fetch|remote|checkout|reset|clean|stash|rebase|tag)'
pmr091_inventory="$repository_root/outbox/pmr091-inventory.sh"
require_file "$pmr091_inventory"
expect_pass "pmr091-inventory passes bash -n" \
    bash -n "$pmr091_inventory"
require_text "$pmr091_inventory" 'export LC_ALL=C'
require_text "$pmr091_inventory" 'ERROR: run this script with bash; do not source it'
require_text "$pmr091_inventory" 'trap restore_account EXIT INT TERM HUP'
require_text "$pmr091_inventory" \
    'gh auth switch --hostname github.com --user xjamesmorris'
refute_pattern "$pmr091_inventory" \
    'git (push|fetch)|gh repo create|git remote (add|set-url|remove)'
pmr091_push="$repository_root/outbox/pmr091-push.sh"
require_file "$pmr091_push"
expect_pass "pmr091-push passes bash -n" \
    bash -n "$pmr091_push"
require_pattern "$pmr091_push" '^set -euo pipefail$'
require_text "$pmr091_push" 'export LC_ALL=C'
require_text "$pmr091_push" 'ERROR: run this script with bash; do not source it'
require_text "$pmr091_push" 'trap restore_account EXIT INT TERM HUP'
require_text "$pmr091_push" \
    'gh auth switch --hostname github.com --user xjamesmorris'
require_text "$pmr091_push" 'git -c push.followTags=false'
require_text "$pmr091_push" "credential.helper='!gh auth git-credential' push"
require_text "$pmr091_push" \
    'origin refs/heads/for-review:refs/heads/for-review'
require_text "$pmr091_push" 'other-refs-preserved=yes'
refute_pattern "$pmr091_push" \
    '--force|--mirror|--follow-tags|push .*--tags|gh repo create|git remote (add|set-url|remove)'
pmr105_push="$repository_root/outbox/pmr105-push.sh"
require_file "$pmr105_push"
expect_pass "pmr105-push passes bash -n" \
    bash -n "$pmr105_push"
require_pattern "$pmr105_push" '^set -euo pipefail$'
require_text "$pmr105_push" 'export LC_ALL=C'
require_text "$pmr105_push" 'export GIT_TERMINAL_PROMPT=0'
require_text "$pmr105_push" 'umask 077'
require_text "$pmr105_push" 'ERROR: run this script with bash; do not source it'
require_text "$pmr105_push" 'scratch/owner-actions'
require_text "$pmr105_push" 'scratch/owner-sessions'
require_text "$pmr105_push" 'PM_OWNER_SESSION_SCRATCH'
require_text "$pmr105_push" 'another owner session holds the writer reservation'
require_text "$pmr105_push" '[[ -f $tasking && -r $tasking ]]'
require_text "$pmr105_push" 'bash "$tasking" check'
require_text "$pmr105_push" 'expected exactly one visible CHERI request'
require_text "$pmr105_push" 'expected_account=xjamesmorris'
require_text "$pmr105_push" 'agentic-os-research/cheri-riscv-notes'
require_text "$pmr105_push" 'docs/reconcile-project-status'
require_text "$pmr105_push" '9a4c5effef3b87fc7529ec7ff265179ad1130d58'
require_text "$pmr105_push" '34a8b508eb68f0b61b463bd0f75d55b348c844d1'
require_text "$pmr105_push" "gh api user --jq '.login'"
require_text "$pmr105_push" 'active GitHub account changed from $expected_account'
require_text "$pmr105_push" 'nameWithOwner,visibility,isArchived,viewerPermission'
require_text "$pmr105_push" 'target repository is not private'
require_text "$pmr105_push" 'active account lacks write permission'
require_text "$pmr105_push" "credential.helper='!gh auth git-credential'"
require_text "$pmr105_push" 'core.hooksPath=/dev/null'
require_text "$pmr105_push" 'ls-remote --get-url'
require_text "$pmr105_push" 'Git URL rewriting changes the exact target'
require_text "$pmr105_push" '"$expected_ref:$expected_ref"'
require_text "$pmr105_push" 'other-refs-preserved=yes'
require_text "$pmr105_push" 'refs/remotes/origin/$expected_branch'
require_text "$pmr105_push" 'final branch/upstream state is not 0 behind / 0 ahead'
expect_exit "pmr105-push help is read-only" 0 \
    bash "$pmr105_push" --help
expect_exit "pmr105-push rejects a missing mode" 2 \
    bash "$pmr105_push"
expect_exit "pmr105-push rejects an unknown mode" 2 \
    bash "$pmr105_push" --unknown
refute_pattern "$pmr105_push" \
    'gh auth switch|--force|--force-with-lease|--mirror|--follow-tags|push .*--tags|gh repo create|git remote (add|set-url|remove)|refs/heads/main'
refute_pattern "$pmr105_push" '-x[[:space:]]+"?\$tasking'
pmr128_audit="$repository_root/outbox/pmr128-visibility-audit.sh"
require_file "$pmr128_audit"
expect_pass "pmr128-visibility-audit passes bash -n" \
    bash -n "$pmr128_audit"
require_pattern "$pmr128_audit" '^set -euo pipefail$'
require_text "$pmr128_audit" 'export LC_ALL=C'
require_text "$pmr128_audit" 'export GIT_TERMINAL_PROMPT=0'
require_text "$pmr128_audit" 'umask 077'
require_text "$pmr128_audit" 'ERROR: run this script with bash; do not source it'
require_text "$pmr128_audit" 'scratch/owner-actions'
require_text "$pmr128_audit" 'protocol.allow=never'
require_text "$pmr128_audit" 'rehydrate=$pm_root/REHYDRATE.md'
require_text "$pmr128_audit" 'expected_visibility=PRIVATE'
require_text "$pmr128_audit" 'workbook_slug=beryllium-project/analysis-workbook'
require_text "$pmr128_audit" 'skipped=documented-inactive'
require_text "$pmr128_audit" 'traffic/$kind'
require_text "$pmr128_audit" 'action:repo.access'
require_text "$pmr128_audit" 'no-write=yes'
expect_exit "pmr128-visibility-audit help is read-only" 0 \
    bash "$pmr128_audit" --help
expect_exit "pmr128-visibility-audit rejects a missing mode" 2 \
    bash "$pmr128_audit"
expect_exit "pmr128-visibility-audit rejects an unknown mode" 2 \
    bash "$pmr128_audit" --unknown
refute_pattern "$pmr128_audit" \
    'git (push|fetch|clone|pull)( |$)|git_safe[^|]* (push|fetch|clone|pull|remote (add|set-url|rename|remove|rm))( |$)|gh repo (create|edit|delete|rename|archive|clone|fork|sync)|gh auth switch|gh (pr|issue) (create|close|merge|edit|comment|reopen)|--method|--field|--raw-field|--input|gh api[^|]* -[fFX]( |$)'
pmr129_split="$repository_root/outbox/pmr129-workbook-split.sh"
require_file "$pmr129_split"
expect_pass "pmr129-workbook-split passes bash -n" \
    bash -n "$pmr129_split"
require_pattern "$pmr129_split" '^set -euo pipefail$'
require_text "$pmr129_split" 'export LC_ALL=C'
require_text "$pmr129_split" 'export GIT_TERMINAL_PROMPT=0'
require_text "$pmr129_split" 'umask 077'
require_text "$pmr129_split" 'ERROR: run this script with bash; do not source it'
require_text "$pmr129_split" 'scratch/owner-actions'
require_text "$pmr129_split" 'PM_OWNER_SESSION_SCRATCH'
require_text "$pmr129_split" 'another owner session holds the writer reservation'
require_text "$pmr129_split" '[[ -f $tasking && -r $tasking ]]'
require_text "$pmr129_split" 'bash "$tasking" check'
require_text "$pmr129_split" 'PMR-129 is not visibly open at P2'
require_text "$pmr129_split" 'expected_account=xjamesmorris'
require_text "$pmr129_split" 'source_slug=beryllium-project/analysis-workbook'
require_text "$pmr129_split" 'dest_slug=beryllium-project/analysis-workbook-private'
require_text "$pmr129_split" 'private_branch=analysis/k3-a100-service-design-private'
require_text "$pmr129_split" 'push_disabled=DISABLED-PMR-129-publication-gate'
require_text "$pmr129_split" 'source repository is not private'
require_text "$pmr129_split" 'destination repository exists and is not private'
require_text "$pmr129_split" 'the source repository has open pull requests'
require_text "$pmr129_split" 'Git URL rewriting changes the exact target'
require_text "$pmr129_split" 'gh repo create "$dest_slug" --private'
require_text "$pmr129_split" 'push --atomic --porcelain "$dest_url"'
require_text "$pmr129_split" '--force-with-lease="refs/heads/$private_branch:$source_private"'
require_text "$pmr129_split" '"$source_url" ":refs/heads/$private_branch"'
require_text "$pmr129_split" 'remote set-url --push public "$push_disabled"'
require_text "$pmr129_split" 'Type PMR-129'
require_text "$pmr129_split" 'the checked-out branch changed'
expect_exit "pmr129-workbook-split help is read-only" 0 \
    bash "$pmr129_split" --help
expect_exit "pmr129-workbook-split rejects a missing mode" 2 \
    bash "$pmr129_split"
expect_exit "pmr129-workbook-split rejects an unknown mode" 2 \
    bash "$pmr129_split" --unknown
refute_pattern "$pmr129_split" \
    'gh auth switch|gh repo (edit|delete|rename|archive)|--visibility|--public|--internal|filter-repo|filter-branch|--mirror|--force([^-]|$)|--force-if-includes|\+refs/|--follow-tags|push[^|]*--tags|git_(safe|github)[^|]* (checkout|switch|reset|rebase|stash|clean|tag|gc|prune|update-ref)( |$)|git_github[^|]* push( --[a-z-]+(=[^ ]+)?)* (public|origin)( |$)'
require_executable "$repository_root/tests/validate-agent.sh"
expect_pass "owner-actions passes bash -n" \
    bash -n "$repository_root/scripts/owner-actions.sh"
require_text "$repository_root/scripts/owner-actions.sh" 'files_search_only'
require_text "$repository_root/scripts/owner-actions.sh" 'files_search-only: skipping GitHub authentication and push-target preflight'
require_text "$repository_root/scripts/owner-actions.sh" '--only files_search needs --files-search'
require_text "$repository_root/scripts/owner-actions.sh" '((${#selected[@]} == 1))'
require_text "$repository_root/README.md" '--only files_search --files-search'
owner_session=$repository_root/scripts/owner-session.sh
require_text "$owner_session" '[[ -f $tasking && -r $tasking ]]'
expect_pass "owner-session passes bash -n" bash -n "$owner_session"
require_text "$owner_session" 'HUMAN-RUN launcher'
require_text "$owner_session" 'copilot --no-auto-update --yolo'
require_text "$owner_session" 'copilot_args=(--no-auto-update --yolo --model "$copilot_model"'
require_text "$owner_session" '--reasoning-effort "$copilot_effort" --context "$copilot_context")'
for f in "$owner_session" "$repository_root/scripts/owner-recovery.sh"; do
    require_text "$f" 'copilot_model=claude-opus-5.5'
    require_text "$f" 'copilot_effort=max'
    require_text "$f" 'copilot_context=long_context'
    require_text "$f" 'PMD-20261108-003'
done
require_text "$owner_session" 'copilot_args+=(--agent "$owner_agent")'
require_text "$owner_session" 'bash "$tasking" dispatch "$component" "$pmr"'
require_text "$owner_session" 'scratch/owner-sessions'
require_text "$owner_session" 'Project Manager HEAD changed while preparing the owner packet'
require_text "$owner_session" 'another owner session holds the writer reservation'
require_text "$owner_session" 'component HEAD changed before Copilot launch'
require_text "$owner_session" \
    'bootstrap_review_id=threat-owner-standard-v1-correction-20261003-09'
require_text "$owner_session" \
    'bootstrap_review_source_request_blob=0d7e84201e160c94080055fec121ff2dbf5540a8'
require_text "$owner_session" \
    'bootstrap_applied_request_blob=b6160d3130163ede106141c8cb9494222e16186d'
current_working_request_blob=$(git hash-object \
    "$repository_root/outbox/component-requests.md")
if [[ $current_working_request_blob != \
      b6160d3130163ede106141c8cb9494222e16186d ]]; then
    pass "live request table retires the consumed PMR-120 bootstrap binding"
else
    fail "live request table still matches the consumed PMR-120 bootstrap binding"
fi
require_text "$repository_root/outbox/component-requests.md" \
    '| PMR-120 | 2026-10-02 | threat-modeler |'
require_text "$repository_root/outbox/component-requests.md" \
    '| closed | - | 2026-10-03 | Closed by `PMD-20261003-003`'
require_text "$owner_session" \
    'bootstrap_review_sot_sha=5ccaf1d8a7f4a11a5169595a7744d36b99d6641c6d99cc24f1215aeefe4c1a68'
require_text "$owner_session" \
    'bootstrap_review_component_head=bbbc5349943c3a7d64ced24f19f90d6e0c50ea06'
current_committed_request_blob=$(git rev-parse \
    HEAD:outbox/component-requests.md)
require_text "$repository_root/outbox/tasking/threat-modeler.md" \
    "**Source request blob:** \`$current_committed_request_blob\`"
# The consumed PMR-120 bootstrap keeps its reviewed SOT constant above, and
# owner-session.sh refuses it once the anchor differs; the live view must
# carry the live anchor hash (PMD-20261010-001 changed SOT.md).
current_sot_sha=$(sha256sum "$repository_root/../SOT.md" | awk '{ print $1 }')
require_text "$repository_root/outbox/tasking/threat-modeler.md" \
    "**Global startup/status SHA-256:** \`$current_sot_sha\`"
# The registry holds current state only (PMD-20261127-001); the live HEAD in
# this row is checked by inspect-components.sh registry-check, not pinned here.
require_text "$repository_root/../COMPONENTS.md" \
    '| `threat-modeler/` | Ignored canonical direct checkout | '
refute_pattern "$owner_session" '--(prompt|add-dir)([ =]|$)'
refute_pattern "$owner_session" 'exec .* -p([ =]|$)'

for f in "$repository_root/.gitignore"; do
    require_text "$f" '/files'
    require_text "$f" '/inbox/*'
    require_text "$f" '!/inbox/README.md'
    require_text "$f" '/scratch/'
done

# --- agent front matter --------------------------------------------------------

require_pattern "$agent" '^name: project-manager$'
refute_pattern "$agent" '^model: claude-fable-5.1$'
require_pattern "$agent" '^user-invocable: true$'
require_pattern "$agent" '^disable-model-invocation: true$'
require_pattern "$agent" '^tools: \["read", "search", "execute", "edit", "agent", "web", "ask_user"\]$'
require_text "$agent" '/beryllium-project-management'

require_pattern "$auditor" '^name: pm-auditor$'
require_pattern "$auditor" '^user-invocable: false$'
require_pattern "$auditor" '^tools: \["read", "search"\]$'
refute_pattern "$auditor" '"(execute|edit|web|agent)"'
for f in "$agent" "$auditor"; do
    refute_pattern "$f" '^model: gpt-5.6-sol$'
    refute_pattern "$f" '^model: claude-opus-5$'
done
# Model SOP PMD-20261201-001 doc contract.
for f in "$agent" "$auditor" "$skill" "$instructions" "$interface" \
    "$roster" "$readme" "$handoff" "$repository_root/../README.md" \
    "$repository_root/../.github/copilot-instructions.md" \
    "$repository_root/../COMPONENTS.md" \
    "$repository_root/components/security-reviewer.md"; do
    require_text "$f" 'PMD-20261201-001'
done
for f in "$agent" "$skill" "$instructions" "$interface" "$roster" \
    "$readme" "$repository_root/../README.md" \
    "$repository_root/../.github/copilot-instructions.md"; do
    require_text "$f" 'gpt-6-luna'
    require_prose "$f" 'different model family'
    require_prose "$f" 'one review round'
    refute_pattern "$f" 'Never switch to another model|use only one model|single-model, low-overhead SOP'
done
for f in "$agent" "$auditor" "$skill" "$instructions" "$interface" \
    "$roster" "$readme" "$repository_root/../README.md" \
    "$repository_root/../.github/copilot-instructions.md"; do
    require_text "$f" 'claude-opus-5.5'
    require_text "$f" 'max'
    require_text "$f" 'long_context'
    require_prose "$f" 'responsible(-| )human'
done
for f in "$agent" "$skill" "$instructions" "$interface" "$roster" \
    "$readme" "$handoff" "$repository_root/../README.md" \
    "$repository_root/../.github/copilot-instructions.md"; do
    require_text "$f" 'modifiedArgs'
    require_text "$f" 'run_dynamic_workflow'
done
for f in "$agent" "$skill" "$instructions" \
    "$repository_root/../README.md" \
    "$repository_root/../.github/copilot-instructions.md"; do
    require_prose "$f" '[Nn]on-Copilot tooling'
done
for f in "$agent" "$skill" "$instructions" "$interface" "$readme" \
    "$repository_root/outbox/tasking/README.md"; do
    require_text "$f" 'check Project Manager tasking'
    require_text "$f" 'project-tasking.sh'
    require_text "$f" 'session history'
    require_text "$f" 'background agents'
    require_text "$f" 'PMD-20260915-008'
done
owner_session_record=$repository_root/records/decisions/PMD-20260922-003-human-owner-session-launcher.md
require_file "$owner_session_record"
require_text "$owner_session_record" '**Status:** recorded'
for f in "$agent" "$skill" "$instructions" "$interface" "$readme" "$roster" \
    "$repository_root/outbox/tasking/README.md"; do
    require_text "$f" 'owner-session.sh'
    require_text "$f" 'copilot --no-auto-update --yolo --model claude-opus-5.5 --reasoning-effort max --context long_context'
done
require_text "$repository_root/../.github/copilot-instructions.md" 'owner-session.sh'
require_text "$repository_root/../.github/copilot-instructions.md" '--model claude-opus-5.5 --reasoning-effort max --context long_context'
require_text "$repository_root/../.github/copilot-instructions.md" 'PMD-20261108-003'
parent_instructions=$repository_root/../.github/copilot-instructions.md
require_file "$parent_instructions"
require_text "$parent_instructions" 'check Project Manager tasking'
require_text "$parent_instructions" \
    'bash ./project-manager/scripts/project-tasking.sh resolve <component>'
require_text "$parent_instructions" 'session history'
require_text "$parent_instructions" 'background agents'
require_text "$parent_instructions" 'PMD-20260915-008'

require_pattern "$skill" '^name: beryllium-project-management$'
require_pattern "$skill" '^user-invocable: false$'

# The skill loader parses the front matter as YAML. An unquoted scalar that
# contains ": " opens a nested mapping ("mapping values are not allowed in
# this context") and the whole file fails to load, silently to every other
# check here. Keep every front-matter value free of an unquoted ": ".
frontmatter_lines() {
    awk 'NR == 1 { if ($0 != "---") exit; next } $0 == "---" { exit } { print }' "$1"
}
for f in "$agent" "$auditor" "$skill"; do
    if [[ $(sed -n '1p' "$f") != '---' ]]; then
        fail "${f#"$repository_root/"} does not open with a YAML front-matter block"
    elif frontmatter_lines "$f" | grep -Eq '^[A-Za-z-]+: [^"'"'"'].*: '; then
        fail "${f#"$repository_root/"} front matter has an unquoted value containing \": \""
    elif frontmatter_lines "$f" | grep -Evq '^[A-Za-z-]+: .+$'; then
        fail "${f#"$repository_root/"} front matter has a line that is not \"key: value\""
    else
        pass "${f#"$repository_root/"} front matter parses as a flat YAML mapping"
    fi
done
# Each Project Manager profile pins the SOP default model (PMD-20261201-001).
for f in "$agent" "$auditor"; do
    if frontmatter_lines "$f" | grep -Fxq 'model: claude-opus-5.5'; then
        pass "${f#"$repository_root/"} front matter pins model: claude-opus-5.5"
    else
        fail "${f#"$repository_root/"} front matter does not pin model: claude-opus-5.5"
    fi
done

sop_record=$repository_root/records/decisions/PMD-20261006-001-single-model-low-overhead-sop.md
require_file "$sop_record"
require_text "$sop_record" '**Status:** recorded'
require_text "$sop_record" '**Superseded by:** `PMD-20261201-001`'
model_sop_record=$repository_root/records/decisions/PMD-20261201-001-multi-model-sop.md
require_file "$model_sop_record"
require_text "$model_sop_record" '**Status:** recorded'

# Superseded governance records stay present and recorded; active documents
# follow PMD-20261201-001 instead of their model, effort, and scope rules.
governance_record=$repository_root/records/decisions/PMD-20260930-001-max-effort-scope-governance.md
require_file "$governance_record"
require_text "$governance_record" '**Status:** recorded'

governance_remediation_record=$repository_root/records/decisions/PMD-20260930-002-governance-findings-remediation.md
require_file "$governance_remediation_record"
require_text "$governance_remediation_record" '**Status:** recorded'

governance_exception_record=$repository_root/records/decisions/PMD-20260930-005-codex-capability-exception.md
require_file "$governance_exception_record"
require_text "$governance_exception_record" '**Status:** recorded'
require_text "$governance_exception_record" \
    'security_review_policy=codex_exception'
require_text "$governance_exception_record" \
    'sole named capability exception'
refute_pattern "$handoff" \
    '^\| P1 \| Deep/adversarial security model choice \(no PMR\) \| The recorded `gpt-5\.3-codex` row remains unchanged, but CLI 1\.0\.90-5 does not advertise required `max` / `long_context`\. A responsible human selects a supported model or revises the requirement; no agent substitutes one\. \|$'
refute_pattern "$handoff" \
    '^- Deep/adversarial security review is blocked pending a responsible-human$'
require_text "$repository_root/outbox/component-requests.md" '| PMR-110 |'
require_text "$repository_root/outbox/component-requests.md" \
    'PMR-109 and PMR-110'

governance_reinstall_record=$repository_root/records/decisions/PMD-20260930-003-governance-reinstall-safety.md
require_file "$governance_reinstall_record"
require_text "$governance_reinstall_record" '**Status:** recorded'
require_text "$governance_reinstall_record" \
    'atomically replacing that script body can affect an already-running governed session'
require_text "$governance_reinstall_record" \
    'does not gain new `run_dynamic_workflow` coverage'
require_text "$governance_reinstall_record" \
    'Agent and skill reread behavior in running sessions is unknown'
for f in "$agent" "$skill" "$instructions" "$roster" "$readme" "$handoff"; do
    require_text "$f" 'PMD-20260930-003'
done

# --- boundary statements -------------------------------------------------------

for f in "$agent" "$instructions" "$skill" "$interface"; do
    require_text "$f" 'Never write inside another component directory'
    require_text "$f" 'scripts/inspect-components.sh'
    require_text "$f" 'scripts/pull-queues.sh'
    require_text "$f" 'scripts/project-tasking.sh'
    require_text "$f" 'scripts/new-record.sh'
    require_text "$f" 'scripts/validate-pm.sh'
    require_text "$f" 'tests/validate-agent.sh'
    require_text "$f" 'git -C <component>'
    require_text "$f" 'explicit user confirmation'
    require_text "$f" 'restricted-microsoft'
done

# Standing carry authority (PMD-20260904-003): the only writes permitted inside
# a component are the three recorded classes, never in the two carry-ineligible
# components, with git -C limited to the listed subcommands.
carry_record=$repository_root/records/decisions/PMD-20260904-003-standing-carry-authority.md
require_file "$carry_record"
for f in "$agent" "$instructions" "$skill" "$interface" "$readme" "$roster"; do
    require_text "$f" 'PMD-20260904-003'
done
for f in "$agent" "$instructions" "$skill" "$interface"; do
    require_prose "$f" 'three classes'
    require_prose "$f" '`helium-te-poc/` and `beryllium-hypervisor/` are carry-ineligible'
    require_prose "$f" '`status`, `diff`, `log`, `show`, `add <exact paths>`, and `commit`'
    require_prose "$f" 'clean worktree'
    require_prose "$f" '(A|a) carried commit leaves the component ahead of its remote until that backup'
done
for f in "$agent" "$instructions" "$skill" "$interface" "$readme"; do
    refute_pattern "$f" 'ledger-only|ledger only|Ledger-only'
done
require_text "$carry_record" '**Status:** recorded'
require_text "$carry_record" 'Carry-ineligible components'
require_prose "$carry_record" '`helium-te-poc/` and `beryllium-repo` are never written'
require_text "$auditor" 'PMD-20260904-003'

for f in "$agent" "$instructions" "$skill"; do
    require_text "$f" 'accepted through R7'
    require_text "$f" 'NOT RUN'
    require_text "$f" 'review-and-test proof of concept'
    require_text "$f" 'machine-checked by CBMC'
    require_prose "$f" '(never|Never) (create|recreate)[a-z, ]* (a repository|clone)'
done

for f in "$agent" "$instructions" "$skill" "$interface" "$readme"; do
    require_prose "$f" '(never|Never) (grants?|grant or infer|grants or infers|grants or implies)'
    require_prose "$f" 'ledger-first|Ledger-first'
done

for f in "$agent" "$instructions" "$skill" "$interface" "$readme"; do
    require_text "$f" 'PMD-20260915-002'
    require_prose "$f" 'one short .*question at a time'
done

todo_summary_record=$repository_root/records/decisions/PMD-20260916-003-contextual-todo-summary.md
require_file "$todo_summary_record"
require_text "$todo_summary_record" '**Status:** recorded'

# Standing automation and short reports (PMD-20261127-001). It supersedes the
# PMD-20260916-003 report format and todo table, and the same-turn push
# confirmation for coordination pushes and private component backups only.
standing_record=$repository_root/records/decisions/PMD-20261127-001-standing-automation-and-short-reports.md
require_file "$standing_record"
for f in "$agent" "$instructions" "$skill" "$interface"; do
    require_text "$f" 'scripts/owner-auto.sh'
done
for f in "$instructions" "$skill"; do
    require_text "$f" 'the Project Manager never starts a session in Beryllium'
done
for f in "$instructions" "$skill" "$interface"; do
    require_text "$f" 'still requires an explicit user confirmation in the same turn, quoted in `HANDOFF.md`. That includes any component push to a public remote'
done
for f in "$agent" "$instructions" "$skill" "$interface" "$readme" \
    "$repository_root/../README.md" \
    "$repository_root/../.github/copilot-instructions.md"; do
    require_text "$f" 'PMD-20261127-001'
    require_text "$f" 'Needs you'
    require_text "$f" 'no todo table'
    refute_pattern "$f" 'current-todo table|Blocking status|Human-focused description'
done

collaboration_record=$repository_root/records/decisions/PMD-20260917-001-cross-repo-collaboration-tasking-hint.md
require_file "$collaboration_record"
require_text "$collaboration_record" '**Status:** recorded'
for f in "$agent" "$instructions" "$skill" "$interface" "$readme" "$roster"; do
    require_text "$f" 'PMD-20260917-001'
    require_text "$f" 'cross-repo-collaboration'
done
require_text "$repository_root/outbox/tasking/README.md" 'cross-repo-collaboration'
require_text "$repository_root/outbox/tasking/README.md" 'PMD-20260917-001'
require_text "$repository_root/outbox/OWNER-RUNBOOK.md" 'cross-repo-collaboration'
require_text "$repository_root/outbox/OWNER-RUNBOOK.md" 'PMD-20260917-001'
require_text "$repository_root/../.github/copilot-instructions.md" 'PMD-20260917-001'
require_text "$repository_root/../.github/copilot-instructions.md" 'cross-repo-collaboration'

owner_worker_record=$repository_root/records/decisions/PMD-20260917-002-owner-worker-control-plane.md
owner_response=$repository_root/templates/owner-agent-response.md
require_file "$owner_worker_record"
require_text "$owner_worker_record" '**Status:** recorded'
require_text "$owner_worker_record" 'OWNER_AGENT_RESPONSE_V1'
require_text "$owner_worker_record" 'At most four'
for f in "$agent" "$skill" "$instructions" "$interface" "$readme" "$roster"; do
    require_text "$f" 'PMD-20260917-002'
    require_text "$f" '<component>-owner'
done
for f in "$agent" "$skill" "$instructions" "$interface" "$readme" \
    "$repository_root/outbox/tasking/README.md" \
    "$repository_root/outbox/component-requests.md"; do
    require_text "$f" 'project-tasking.sh dispatch <component> <PMR-NNN>'
done
for f in "$agent" "$skill" "$instructions" "$interface" "$readme"; do
    require_text "$f" 'OWNER_AGENT_RESPONSE_V1'
    require_prose "$f" '(four|4) (owner|repositor)'
    require_prose "$f" 'one writer|one writer/reservation|one writer or reserved'
done
require_text "$repository_root/../.github/copilot-instructions.md" 'PMD-20260917-002'
require_text "$repository_root/../.github/copilot-instructions.md" '<component>-owner'
require_text "$owner_response" 'protocol: OWNER_AGENT_RESPONSE_V1'
require_text "$owner_response" 'state: progress | needs_human | completed | partial | blocked | refused'
require_text "$owner_response" 'active_session: self | none | other | unknown'
require_text "$owner_response" 'does_not_authorize:'
require_text "$owner_response" 'never calls `ask_user`'
require_text "$repository_root/templates/owner-return.md" '`needs_human`'
require_text "$repository_root/templates/owner-return.md" '`refused`'
require_text "$repository_root/templates/owner-return.md" '`progress`'
require_text "$repository_root/outbox/component-requests.md" '| PMR-084 |'
require_text "$repository_root/outbox/component-requests.md" '`model: gpt-5.6-sol`'
require_text "$repository_root/outbox/component-requests.md" 'reasoning `max`'
require_text "$repository_root/outbox/component-requests.md" 'context `long_context`'
require_text "$repository_root/scripts/project-tasking.sh" 'dispatch_request()'
require_text "$repository_root/scripts/project-tasking.sh" '# Project Manager dispatch packet v1'
require_text "$repository_root/scripts/project-tasking.sh" 'it writes and launches nothing'
recovery_record=$repository_root/records/decisions/PMD-20260926-004-closed-dirty-owner-recovery.md
require_file "$recovery_record"
require_text "$recovery_record" '**Status:** recorded'
require_text "$recovery_record" 'scripts/owner-recovery.sh'
for f in "$agent" "$skill" "$instructions" "$interface" "$readme" "$roster" \
    "$repository_root/outbox/tasking/README.md"; do
    require_text "$f" 'PMD-20260926-004'
    require_text "$f" 'owner-recovery.sh'
done
require_text "$repository_root/../.github/copilot-instructions.md" 'PMD-20260926-004'
require_text "$repository_root/../.github/copilot-instructions.md" 'owner-recovery.sh'
require_text "$repository_root/../README.md" 'PMD-20260926-004'
require_text "$repository_root/../README.md" 'owner-recovery.sh'
require_text "$repository_root/outbox/owner-recovery/PMR-101.tsv" \
    'component cheri-riscv-notes'
require_text "$repository_root/outbox/owner-recovery/PMR-101.tsv" \
    'request PMR-101'
require_text "$repository_root/outbox/owner-recovery/PMR-101.tsv" \
    'prior-session closed'
require_text "$repository_root/outbox/owner-recovery/PMR-101.tsv" \
    'tracked-diff-sha256 6736270acf9ef1f908718679884d3e5b83699526debdafcbac9c33e48677422d'

require_text "$auditor" 'You never edit, execute, run Git, use the web'
require_text "$auditor" 'not decisions, dispositions, or'
require_text "$readme" '/agent project-manager'
require_text "$readme" '/add-dir project-manager'
require_text "$interface" '`pm-auditor`'
require_text "$interface" 'outbox/component-requests.md'
require_text "$interface" '../COMPONENTS.md'
require_text "$roster" '`project-manager`'
require_text "$roster" '`analysis-workbook`'
require_text "$roster" '`threat-modeler`'
require_text "$roster" '`security-reviewer`'
require_text "$roster" '`provenance-review`'
require_text "$roster" 'disable-model-invocation: true'
require_text "$handoff" '## Fast resume'
require_text "$handoff" '### One recommended next action'
require_text "$handoff" 'project-manager'
require_text "$repository_root/records/assurance/helium-te-fv-pathfinder.md" '## Provenance'
require_text "$repository_root/records/assurance/helium-te-fv-pathfinder.md" 'SPDX-License-Identifier: GPL-3.0-only'

# --- model governance hook (PMD-20261201-001) --------------------------------

governance_workspace=$sandbox/governance-workspace
governance_external=$sandbox/governance-external
governance_outside=$sandbox/governance-outside
mkdir -p "$governance_workspace/project-manager" "$governance_external" \
    "$governance_outside"
printf '# Fixture source of truth\n' >"$governance_workspace/SOT.md"
ln -s ../governance-external "$governance_workspace/linked-component"
git -C "$governance_workspace" init -q -b main
git -C "$governance_workspace" add SOT.md linked-component
git -C "$governance_workspace" \
    -c user.name=fixture -c user.email=fixture@example.invalid \
    -c commit.gpgsign=false commit -q -m "governance workspace fixture"

make_hook_payload() {
    local cwd=$1 tool=$2 args=$3 format=${4:-object}
    if [[ $format == string ]]; then
        jq -cn --arg cwd "$cwd" --arg tool "$tool" --arg args "$args" \
            '{cwd:$cwd,toolName:$tool,toolArgs:$args}'
    else
        jq -cn --arg cwd "$cwd" --arg tool "$tool" --argjson args "$args" \
            '{cwd:$cwd,toolName:$tool,toolArgs:$args}'
    fi
}

# hook_unlisted_models, when set, stands in for the installer-rendered
# BERYLLIUM_UNLISTED_MODELS; otherwise that variable is removed.
invoke_hook() {
    local payload=$1 root=$2 targets=$3
    local -a hook_env=()
    if [[ -n ${hook_unlisted_models+x} ]]; then
        hook_env+=("BERYLLIUM_UNLISTED_MODELS=$hook_unlisted_models")
    else
        hook_env=(-u BERYLLIUM_UNLISTED_MODELS)
    fi
    if [[ $root == __UNSET__ ]]; then
        hook_env=(-u BERYLLIUM_PARENT_ROOT "${hook_env[@]}")
    else
        hook_env+=("BERYLLIUM_PARENT_ROOT=$root")
    fi
    printf '%s\n' "$payload" |
        env "${hook_env[@]}" BERYLLIUM_TRACKED_TARGETS="$targets" \
            bash "$governance_hook" 2>/dev/null
}

expect_hook_deny() {
    local description=$1 payload=$2 needle=$3
    local root=${4:-$governance_workspace}
    local targets=${5:-[]}
    local output
    output=$(invoke_hook "$payload" "$root" "$targets")
    if jq -e --arg needle "$needle" '
        .permissionDecision == "deny" and
        (.permissionDecisionReason | contains($needle))
    ' >/dev/null 2>&1 <<<"$output"; then
        pass "$description"
    else
        fail "$description (expected deny containing: $needle; got: $output)"
    fi
}

expect_hook_pass() {
    local description=$1 payload=$2
    local root=${3:-$governance_workspace}
    local targets=${4:-[]}
    local output
    output=$(invoke_hook "$payload" "$root" "$targets")
    if jq -e 'type == "object" and length == 0' \
        >/dev/null 2>&1 <<<"$output"; then
        pass "$description"
    else
        fail "$description (expected permission pass-through; got: $output)"
    fi
}

expect_hook_modified_exact() {
    local description=$1 payload=$2 expected=$3
    local root=${4:-$governance_workspace}
    local targets=${5:-[]}
    local output
    output=$(invoke_hook "$payload" "$root" "$targets")
    if jq -e --argjson expected "$expected" '
        type == "object" and
        (has("permissionDecision") | not) and
        .modifiedArgs == $expected
    ' >/dev/null 2>&1 <<<"$output"; then
        pass "$description"
    else
        fail "$description (expected exact modifiedArgs; got: $output)"
    fi
}

expect_hook_exact_deny() {
    local description=$1 payload=$2 reason=$3
    local root=${4:-$governance_workspace}
    local targets=${5:-[]}
    local output
    output=$(invoke_hook "$payload" "$root" "$targets")
    if jq -e --arg reason "$reason" '
        .permissionDecision == "deny" and
        .permissionDecisionReason == $reason and
        (has("modifiedArgs") | not)
    ' >/dev/null 2>&1 <<<"$output"; then
        pass "$description"
    else
        fail "$description (expected exact denial: $reason; got: $output)"
    fi
}

sop_model_reason='Beryllium SOP PMD-20261201-001 allows only the models it names, with claude-opus-5.5 as the default; other models are denied.'
sop_effort_reason_for() {
    printf "Beryllium SOP PMD-20261201-001 requires reasoning_effort %s, the selected model's maximum; other values are denied." "$1"
}
sop_context_reason_for() {
    printf "Beryllium SOP PMD-20261201-001 requires context_tier %s, the selected model's maximum; other values are denied." "$1"
}
sop_effort_reason=$(sop_effort_reason_for max)
sop_context_reason=$(sop_context_reason_for long_context)
sop_triple='{"model":"claude-opus-5.5","reasoning_effort":"max","context_tier":"long_context"}'

base_task_args=$(jq -cn '{
    agent_type:"explore",
    name:"fixture",
    description:"preserve description",
    prompt:"preserve prompt",
    background:false,
    metadata:{nested:["all", "fields"], flag:true}
}')
sop_expected=$(jq -c --argjson triple "$sop_triple" '. + $triple' \
    <<<"$base_task_args")

payload=$(make_hook_payload "$governance_workspace" task "$base_task_args")
expect_hook_modified_exact \
    "governance hook injects the SOP triple without a permission decision" \
    "$payload" "$sop_expected"
payload=$(make_hook_payload "$governance_workspace" task "$base_task_args" \
    string)
expect_hook_modified_exact \
    "governance hook injects the SOP triple into JSON-string task arguments" \
    "$payload" "$sop_expected"

for empty_value in null '""'; do
    task_args=$(jq -c --argjson empty "$empty_value" \
        '. + {model:$empty,reasoning_effort:$empty,context_tier:$empty}' \
        <<<"$base_task_args")
    payload=$(make_hook_payload "$governance_workspace" task "$task_args")
    expect_hook_modified_exact \
        "governance hook fills every SOP field given as $empty_value" \
        "$payload" "$sop_expected"
done

for field in model reasoning_effort context_tier; do
    for empty_form in omitted null empty; do
        task_args=$(jq -c --argjson triple "$sop_triple" \
            --arg field "$field" --arg form "$empty_form" '
            . + $triple |
            if $form == "omitted" then del(.[$field])
            elif $form == "null" then .[$field] = null
            else .[$field] = "" end
        ' <<<"$base_task_args")
        payload=$(make_hook_payload "$governance_workspace" task "$task_args")
        expect_hook_modified_exact \
            "governance hook fills $empty_form $field and preserves metadata" \
            "$payload" "$sop_expected"
    done
done

for agent_type in explore general-purpose task code-review security-review \
    security-evidence security-research security-finding-review \
    beryllium-scope-review custom-owner; do
    task_args=$(jq -c --arg agent_type "$agent_type" \
        --argjson triple "$sop_triple" \
        '. + {agent_type:$agent_type} + $triple' <<<"$base_task_args")
    payload=$(make_hook_payload "$governance_workspace" task "$task_args")
    expect_hook_pass \
        "governance hook passes the exact SOP triple for $agent_type" \
        "$payload"
done
payload=$(make_hook_payload "$governance_workspace" task \
    "$(jq -c --argjson triple "$sop_triple" '. + $triple' \
        <<<"$base_task_args")" string)
expect_hook_pass \
    "governance hook passes the exact SOP triple in JSON-string arguments" \
    "$payload"

for agent_type in security-evidence explore general-purpose \
    beryllium-scope-review; do
    for model in gpt-5.3-codex claude-opus-5 auto claude-opus-5.5-example \
        example-denied-model fixture-unlisted-model; do
        task_args=$(jq -c --arg agent_type "$agent_type" \
            --arg model "$model" --argjson triple "$sop_triple" \
            '. + $triple + {agent_type:$agent_type,model:$model}' \
            <<<"$base_task_args")
        payload=$(make_hook_payload "$governance_workspace" task "$task_args")
        expect_hook_exact_deny \
            "governance hook denies model $model for $agent_type" \
            "$payload" "$sop_model_reason"
    done
done

payload=$(make_hook_payload "$governance_workspace" task \
    '{"agent_type":"security-evidence","name":"fixture","model":"gpt-5.3-codex"}')
expect_hook_exact_deny \
    "governance hook denies an explicit model instead of filling other fields" \
    "$payload" "$sop_model_reason"

for model_json in 5 true '{"id":"claude-opus-5.5"}' '["claude-opus-5.5"]'; do
    task_args=$(jq -c --argjson model "$model_json" \
        --argjson triple "$sop_triple" '. + $triple + {model:$model}' \
        <<<"$base_task_args")
    payload=$(make_hook_payload "$governance_workspace" task "$task_args")
    expect_hook_exact_deny \
        "governance hook denies non-string model $model_json" \
        "$payload" "$sop_model_reason"
done

for effort_json in '"high"' '"xhigh"' '"medium"' '"low"' '"unknown"' \
    5 false '["max"]'; do
    task_args=$(jq -c --argjson effort "$effort_json" \
        --argjson triple "$sop_triple" \
        '. + $triple + {reasoning_effort:$effort}' <<<"$base_task_args")
    payload=$(make_hook_payload "$governance_workspace" task "$task_args")
    expect_hook_exact_deny \
        "governance hook denies reasoning_effort $effort_json" \
        "$payload" "$sop_effort_reason"
done

payload=$(make_hook_payload "$governance_workspace" task \
    '{"agent_type":"security-research","name":"fixture","reasoning_effort":"xhigh","context_tier":"default"}')
expect_hook_exact_deny \
    "governance hook denies an explicit effort although the model is filled" \
    "$payload" "$sop_effort_reason"

for context_json in '"default"' '"unknown"' 1; do
    task_args=$(jq -c --argjson context "$context_json" \
        --argjson triple "$sop_triple" \
        '. + $triple + {context_tier:$context}' <<<"$base_task_args")
    payload=$(make_hook_payload "$governance_workspace" task "$task_args")
    expect_hook_exact_deny \
        "governance hook denies context_tier $context_json" \
        "$payload" "$sop_context_reason"
done

payload=$(make_hook_payload "$governance_workspace" task \
    '{"agent_type":"explore","name":"fixture","model":"gpt-5.3-codex","reasoning_effort":"low","context_tier":"default"}')
expect_hook_exact_deny \
    "governance hook checks the model before effort and context" \
    "$payload" "$sop_model_reason"
payload=$(make_hook_payload "$governance_workspace" task \
    '{"agent_type":"explore","name":"fixture","model":"claude-opus-5.5","reasoning_effort":"low","context_tier":"default"}')
expect_hook_exact_deny \
    "governance hook checks effort before context" \
    "$payload" "$sop_effort_reason"

# Each model that the SOP names runs only at its own maximum effort and
# context tier, which the hook fills when they are absent.
while read -r model effort context; do
    model_args=$(jq -c --arg model "$model" '. + {model:$model}' \
        <<<"$base_task_args")
    model_expected=$(jq -c --arg effort "$effort" --arg context "$context" \
        '. + {reasoning_effort:$effort,context_tier:$context}' \
        <<<"$model_args")
    payload=$(make_hook_payload "$governance_workspace" task "$model_expected")
    expect_hook_pass \
        "governance hook passes $model at $effort / $context" "$payload"
    payload=$(make_hook_payload "$governance_workspace" task "$model_args")
    expect_hook_modified_exact \
        "governance hook fills $effort / $context for $model" \
        "$payload" "$model_expected"
done <<'EOF'
claude-opus-5.5 max long_context
claude-fable-5.2 max default
claude-fable-5.1 max long_context
gpt-6.2-sol max long_context
gpt-5.6-sol max long_context
gpt-6.2-astra max long_context
gemini-4-neon xhigh long_context
mai-code-2 max default
gpt-6-luna max long_context
gpt-5.6-luna max long_context
EOF
while read -r model effort context reason_kind reason_value; do
    task_args=$(jq -c --arg model "$model" --arg effort "$effort" \
        --arg context "$context" \
        '. + {model:$model,reasoning_effort:$effort,context_tier:$context}' \
        <<<"$base_task_args")
    payload=$(make_hook_payload "$governance_workspace" task "$task_args")
    if [[ $reason_kind == effort ]]; then
        reason=$(sop_effort_reason_for "$reason_value")
    else
        reason=$(sop_context_reason_for "$reason_value")
    fi
    expect_hook_exact_deny \
        "governance hook denies $model at $effort / $context" \
        "$payload" "$reason"
done <<'EOF'
gemini-4-neon max long_context effort xhigh
gpt-6-luna xhigh long_context effort max
claude-fable-5.2 max long_context context default
mai-code-2 max long_context context default
gpt-6.2-sol max default context long_context
EOF

# Unlisted models come only from the installer-rendered table; a listed
# model keeps its own maximum whatever that table says.
hook_unlisted_models='{"fixture-unlisted-model":{"reasoning_effort":"max","context_tier":"long_context"},"claude-opus-5.5":{"reasoning_effort":"low","context_tier":"default"}}'
unlisted_args=$(jq -c '. + {model:"fixture-unlisted-model"}' \
    <<<"$base_task_args")
payload=$(make_hook_payload "$governance_workspace" task "$unlisted_args")
expect_hook_modified_exact \
    "governance hook admits an unlisted model from its table and fills its maximum" \
    "$payload" "$(jq -c '. + {reasoning_effort:"max",context_tier:"long_context"}' \
        <<<"$unlisted_args")"
payload=$(make_hook_payload "$governance_workspace" task \
    "$(jq -c '. + {reasoning_effort:"xhigh"}' <<<"$unlisted_args")")
expect_hook_exact_deny \
    "governance hook holds an unlisted model to its maximum effort" \
    "$payload" "$sop_effort_reason"
payload=$(make_hook_payload "$governance_workspace" task \
    "$(jq -c '. + {model:"claude-opus-5.5",reasoning_effort:"low",context_tier:"default"}' \
        <<<"$base_task_args")")
expect_hook_exact_deny \
    "governance hook keeps a listed model's maximum over the unlisted table" \
    "$payload" "$sop_effort_reason"
for malformed_table in 'not-json' '[]' \
    '{"Fixture Model":{"reasoning_effort":"max","context_tier":"long_context"}}' \
    '{"fixture-unlisted-model":{"reasoning_effort":"max"}}' \
    '{"fixture-unlisted-model":{"reasoning_effort":"max","context_tier":"long_context","note":"x"}}' \
    '{"fixture-unlisted-model":{"reasoning_effort":"maximum","context_tier":"long_context"}}'; do
    hook_unlisted_models=$malformed_table
    payload=$(make_hook_payload "$governance_workspace" task \
        "$(jq -c --argjson triple "$sop_triple" '. + $triple' \
            <<<"$base_task_args")")
    expect_hook_exact_deny \
        "governance hook denies in scope with unlisted-model table $malformed_table" \
        "$payload" \
        'Beryllium governance hook has malformed unlisted-model configuration.'
    payload=$(make_hook_payload "$governance_outside" task "$unlisted_args")
    expect_hook_pass \
        "governance hook ignores unlisted-model table $malformed_table outside scope" \
        "$payload"
done
unset hook_unlisted_models

payload=$(make_hook_payload "$governance_external" task \
    '{"agent_type":"explore","name":"fixture","reasoning_effort":"low"}')
scoped_payload=$payload
expect_hook_exact_deny "governance hook covers resolved tracked symlink targets" \
    "$payload" "$sop_effort_reason"

targets_json=$(jq -cn --arg target "$governance_external" '[$target]')
expect_hook_exact_deny "governance hook retains installed symlink scope when root is absent" \
    "$payload" "$sop_effort_reason" "$sandbox/missing-root" \
    "$targets_json"

payload=$(make_hook_payload "$governance_outside" task \
    '{"agent_type":"explore","name":"fixture","model":"gpt-5.3-codex","reasoning_effort":"low","context_tier":"default"}')
expect_hook_pass "governance hook leaves outside-root tasks unchanged" "$payload"
expect_hook_pass "governance hook leaves unrelated tasks unchanged when root is absent" \
    "$payload" "$sandbox/missing-root" '[]'
expect_hook_pass "governance hook passes outside scope when root is unset" \
    "$payload" __UNSET__ '[]'

payload=$(make_hook_payload "$governance_workspace" task \
    '{"agent_type":"explore","name":"fixture","reasoning_effort":"max"}')
expect_hook_deny \
    "governance hook denies marker-recognized scope when root is unset" \
    "$payload" "BERYLLIUM_PARENT_ROOT is unset or unusable" __UNSET__ '[]'

payload=$(make_hook_payload "$governance_workspace" run_dynamic_workflow \
    '{"name":"fixture-workflow","args":{"scope":"fixture"}}')
expect_hook_deny "governance hook blocks in-scope dynamic workflows" \
    "$payload" "nested agents are not command-hook enforceable"

payload=$(make_hook_payload "$governance_outside" run_dynamic_workflow \
    '{"name":"fixture-workflow","args":{"scope":"fixture"}}')
expect_hook_pass "governance hook leaves outside dynamic workflows unchanged" \
    "$payload"

empty_index=$sandbox/governance-empty-index
GIT_INDEX_FILE=$empty_index git -C "$governance_workspace" read-tree --empty
output=$(printf '%s\n' "$scoped_payload" |
    env GIT_INDEX_FILE="$empty_index" \
        BERYLLIUM_PARENT_ROOT="$governance_workspace" \
        BERYLLIUM_TRACKED_TARGETS='[]' \
        bash "$governance_hook" 2>/dev/null)
if jq -e '.permissionDecision == "deny"' >/dev/null 2>&1 <<<"$output"; then
    pass "governance hook sanitizes inherited Git index overrides"
else
    fail "governance hook allowed an inherited Git index override to bypass scope"
fi

cp "$governance_workspace/.git/index" "$sandbox/governance-index.backup"
printf 'corrupt-index\n' >"$governance_workspace/.git/index"
expect_hook_deny "governance hook fails closed when tracked symlinks cannot be enumerated" \
    "$scoped_payload" "cannot enumerate tracked symlinks"
mv "$sandbox/governance-index.backup" "$governance_workspace/.git/index"

payload=$(make_hook_payload "$governance_workspace" view 'null')
expect_hook_pass "governance hook intercepts only task launches" "$payload"

expect_hook_deny "governance hook fails closed on malformed input" \
    '{not-json' "malformed JSON input"
payload=$(make_hook_payload "$governance_workspace" task 'not-json' string)
expect_hook_deny "governance hook fails closed on malformed toolArgs" \
    "$payload" "malformed toolArgs"
payload=$(make_hook_payload "$governance_outside" task 'not-json' string)
expect_hook_pass "governance hook ignores malformed task args outside scope" \
    "$payload"

no_jq_path=$sandbox/governance-no-jq-path
mkdir -p "$no_jq_path"
output=$(printf '%s\n' "$scoped_payload" |
    env PATH="$no_jq_path" "$BASH" "$governance_hook" 2>/dev/null)
if [[ $output == '{"permissionDecision":"deny","permissionDecisionReason":"Beryllium governance hook requires jq and cannot validate this task launch."}' ]]; then
    pass "governance hook denies statically when jq is unavailable"
else
    fail "governance hook did not deny statically without jq (got: $output)"
fi

# --- sandbox user-level install/check ---------------------------------------

# Every sandbox installer run uses a fixture parent with one tracked component
# symlink, so that no test reads, copies, or depends on the real private
# unlisted-model table (PMD-20261201-001).
governance_parent=$sandbox/governance-parent
mkdir -p "$governance_parent/project-manager/scripts" \
    "$governance_parent/fixture-component"
cp "$governance_installer" "$governance_hook" "$governance_hook_config" \
    "$governance_parent/project-manager/scripts/"
printf '# Fixture source of truth\n' >"$governance_parent/SOT.md"
git -C "$governance_parent" init -q -b main
ln -s fixture-component "$governance_parent/fixture-link"
git -C "$governance_parent" add fixture-link
governance_installer=$governance_parent/project-manager/scripts/beryllium-governance.sh

governance_home=$sandbox/copilot-home
mkdir -p "$governance_home"
cat >"$governance_home/settings.json" <<'EOF'
{
  "model": "claude-opus-5.5",
  "effortLevel": "max",
  "contextTier": "long_context",
  "disableAllHooks": false,
  "disabledHooks": []
}
EOF
settings_baseline=$sandbox/governance-settings.json
cp "$governance_home/settings.json" "$settings_baseline"
settings_hash=$(sha256sum "$governance_home/settings.json" | awk '{ print $1 }')
installed_hook=$governance_home/hooks/beryllium-governance-hook.sh
installed_config=$governance_home/hooks/beryllium-governance.json
installed_governance_files=(
    "$installed_hook"
    "$installed_config"
)

# Retired managed copies (PMD-20261006-001), seeded from the only committed
# version of each former source.
retired_agent=$governance_home/agents/beryllium-scope-review.agent.md
retired_skill_dir=$governance_home/skills/beryllium-scope-management
retired_skill=$retired_skill_dir/SKILL.md
retired_source_commit=b82e17ac5a765705e739f69538766d73a03f2fe6
retired_agent_known=$sandbox/retired-scope-review.agent.md
retired_skill_known=$sandbox/retired-scope-management-SKILL.md
git show "$retired_source_commit:.github/agents/beryllium-scope-review.agent.md" \
    >"$retired_agent_known" 2>/dev/null ||
    fail "cannot read the retired scope reviewer from $retired_source_commit"
git show "$retired_source_commit:.github/skills/beryllium-scope-management/SKILL.md" \
    >"$retired_skill_known" 2>/dev/null ||
    fail "cannot read the retired scope skill from $retired_source_commit"

seed_known_retired() {
    mkdir -p "$governance_home/agents" "$retired_skill_dir"
    cp "$retired_agent_known" "$retired_agent"
    cp "$retired_skill_known" "$retired_skill"
}

# One line per path: type, SHA-256, and mode, for no-change comparisons.
governance_file_state() {
    local f
    for f in "$@"; do
        if [[ -L $f ]]; then
            printf '%s symlink %s\n' "$f" "$(readlink -- "$f")"
        elif [[ -f $f ]]; then
            printf '%s %s %s\n' "$f" \
                "$(sha256sum "$f" | awk '{ print $1 }')" "$(stat -c '%a' "$f")"
        elif [[ -e $f ]]; then
            printf '%s non-regular\n' "$f"
        else
            printf '%s absent\n' "$f"
        fi
    done
}

governance_help_output=$(bash "$governance_installer" --help 2>&1)
governance_help_status=$?
governance_help_normalized=$(printf '%s\n' "$governance_help_output" |
    tr -s '[:space:]' ' ')
if ((governance_help_status == 0)); then
    pass "governance help succeeds"
else
    fail "governance help failed with exit $governance_help_status"
fi
for expected_help in \
    'Configuration, matcher, and environment changes require a new Copilot CLI session.' \
    'replacing that script body can affect an already-running governed session at its next matching call' \
    'Agent and skill reread behavior in running sessions is unknown.' \
    'Uninstall can leave an already-running registered session pointing at removed hook or configuration paths.' \
    'If a retired path holds anything else, install changes nothing; inspect and remove that path manually.' \
    'User settings must provide session defaults of model claude-opus-5.5, effortLevel max, and contextTier long_context.'; do
    if grep -Fq -- "$expected_help" <<<"$governance_help_normalized"; then
        pass "governance help states: $expected_help"
    else
        fail "governance help does not state: $expected_help"
    fi
done

expect_exit "governance check fails before sandbox install" 1 \
    env COPILOT_HOME="$governance_home" bash "$governance_installer" check
mkdir -p "$installed_config"
expect_exit "governance install rejects a non-regular destination atomically" 1 \
    env COPILOT_HOME="$governance_home" bash "$governance_installer" install
if [[ ! -e $installed_hook ]]; then
    pass "governance failed install leaves no mixed policy files"
else
    fail "governance failed install left mixed policy files"
fi
rmdir -- "$installed_config"
expect_exit "governance installs into sandbox COPILOT_HOME" 0 \
    env COPILOT_HOME="$governance_home" bash "$governance_installer" install
if [[ ! -e $governance_home/agents && ! -e $governance_home/skills &&
    $(ls -A -- "$governance_home/hooks" | sort | tr '\n' ' ') == \
        'beryllium-governance-hook.sh beryllium-governance.json ' ]]; then
    pass "governance install manages only the hook and its configuration"
else
    fail "governance install wrote a path other than the hook and its configuration"
fi
expect_exit "governance sandbox check passes after install" 0 \
    env COPILOT_HOME="$governance_home" bash "$governance_installer" check
ordinary_reinstall_output=$(env COPILOT_HOME="$governance_home" \
    bash "$governance_installer" install 2>&1)
ordinary_reinstall_status=$?
ordinary_reinstall_normalized=$(printf '%s\n' "$ordinary_reinstall_output" |
    tr -s '[:space:]' ' ')
if ((ordinary_reinstall_status == 0)); then
    pass "governance ordinary reinstall succeeds"
else
    fail "governance ordinary reinstall failed with exit $ordinary_reinstall_status"
fi
if grep -Fq -- \
    'Configuration, matcher, and environment changes require a new Copilot CLI session.' \
    <<<"$ordinary_reinstall_normalized" &&
    grep -Fq -- \
        'registered hook may execute this replaced script body at its next matching call' \
        <<<"$ordinary_reinstall_normalized"; then
    pass "governance install output describes configuration and script-body effects"
else
    fail "governance install output omits configuration or script-body effects"
fi
expect_exit "governance sandbox check passes after ordinary reinstall" 0 \
    env COPILOT_HOME="$governance_home" bash "$governance_installer" check

for f in "${installed_governance_files[@]}"; do
    if [[ -f $f && ! -L $f ]]; then
        pass "governance installer copied a regular file: $f"
    else
        fail "governance installer did not copy a regular file: $f"
    fi
done
expected_parent_root=$(CDPATH= cd -- "$governance_parent" && pwd -P)
require_text "$installed_config" "$expected_parent_root"
require_text "$installed_config" \
    "$(CDPATH= cd -- "$governance_parent/fixture-component" && pwd -P)"
require_text "$installed_config" "$installed_hook"
settings_after_hash=$(sha256sum "$governance_home/settings.json" |
    awk '{ print $1 }')
if [[ $settings_after_hash == "$settings_hash" ]]; then
    pass "governance install does not edit settings.json"
else
    fail "governance install modified settings.json"
fi

cross_device_root=
cross_device_diagnostic=
if ! sandbox_device=$(stat -Lc '%d' -- "$sandbox"); then
    fail "governance cross-device regression cannot resolve sandbox filesystem"
    cross_device_diagnostic="sandbox filesystem identity is unavailable"
else
    for cross_device_candidate in /dev/shm /run/shm /var/tmp /tmp; do
        [[ -d $cross_device_candidate && -w $cross_device_candidate &&
            -x $cross_device_candidate ]] || continue
        candidate_device=$(stat -Lc '%d' -- "$cross_device_candidate" \
            2>/dev/null) || continue
        [[ $candidate_device != "$sandbox_device" ]] || continue
        if candidate_root=$(mktemp -d \
            "$cross_device_candidate/project-manager-cross-device.XXXXXX"); then
            external_cleanup_paths+=("$candidate_root")
            candidate_root_device=$(stat -Lc '%d' -- "$candidate_root" \
                2>/dev/null) || candidate_root_device=
            if [[ -n $candidate_root_device &&
                $candidate_root_device != "$sandbox_device" ]]; then
                cross_device_root=$candidate_root
                break
            fi
            rm -rf -- "$candidate_root"
        fi
    done
fi

if [[ -z $cross_device_root ]]; then
    if [[ -z $cross_device_diagnostic ]]; then
        cross_device_diagnostic="no writable temporary directory is available on a distinct resolved device"
    fi
    printf 'diag governance cross-device regression not run: %s\n' \
        "$cross_device_diagnostic"
else
    cross_device_home=$sandbox/cross-device-copilot-home
    cross_device_hooks=$cross_device_root/hooks
    cross_device_retired_files=(
        "$cross_device_home/agents/beryllium-scope-review.agent.md"
        "$cross_device_home/skills/beryllium-scope-management/SKILL.md"
    )
    mkdir -p -- "$cross_device_home/agents" \
        "$cross_device_home/skills/beryllium-scope-management" \
        "$cross_device_hooks"
    ln -s -- "$cross_device_hooks" "$cross_device_home/hooks"
    cp "$settings_baseline" "$cross_device_home/settings.json"
    cp "$retired_agent_known" "${cross_device_retired_files[0]}"
    cp "$retired_skill_known" "${cross_device_retired_files[1]}"
    cross_device_retired_state=$(governance_file_state \
        "${cross_device_retired_files[@]}")

    cross_device_files=(
        "$cross_device_hooks/beryllium-governance-hook.sh"
        "$cross_device_hooks/beryllium-governance.json"
    )
    for i in "${!cross_device_files[@]}"; do
        printf 'cross-device managed fixture %s\n' "$i" \
            >"${cross_device_files[$i]}"
    done
    chmod 0700 "${cross_device_files[0]}"
    chmod 0660 "${cross_device_files[1]}"

    cross_device_unrelated_files=(
        "$cross_device_home/unrelated.keep"
        "$cross_device_hooks/unrelated.keep"
    )
    printf 'sandbox unrelated fixture\n' \
        >"${cross_device_unrelated_files[0]}"
    printf 'external unrelated fixture\n' \
        >"${cross_device_unrelated_files[1]}"
    chmod 0604 "${cross_device_unrelated_files[0]}"
    chmod 0642 "${cross_device_unrelated_files[1]}"

    cross_device_hashes=()
    cross_device_modes=()
    for f in "${cross_device_files[@]}"; do
        cross_device_hashes+=("$(sha256sum "$f" | awk '{ print $1 }')")
        cross_device_modes+=("$(stat -c '%a' "$f")")
    done
    cross_device_unrelated_hashes=()
    cross_device_unrelated_modes=()
    for f in "${cross_device_unrelated_files[@]}"; do
        cross_device_unrelated_hashes+=(
            "$(sha256sum "$f" | awk '{ print $1 }')"
        )
        cross_device_unrelated_modes+=("$(stat -c '%a' "$f")")
    done

    cross_device_install_output=$(env COPILOT_HOME="$cross_device_home" \
        bash "$governance_installer" install 2>&1)
    cross_device_install_status=$?
    if ((cross_device_install_status == 1)); then
        pass "governance install refuses a symlinked cross-device destination"
    else
        fail "governance cross-device install returned $cross_device_install_status instead of 1"
    fi
    if grep -Fq -- \
        'cannot atomically install governance hook across filesystems' \
        <<<"$cross_device_install_output"; then
        pass "governance cross-device refusal comes from the resolved destination guard"
    else
        fail "governance cross-device refusal did not report the destination filesystem mismatch"
    fi

    cross_device_intact=1
    for i in "${!cross_device_files[@]}"; do
        f=${cross_device_files[$i]}
        if [[ ! -f $f || -L $f ]] ||
            [[ $(sha256sum "$f" | awk '{ print $1 }') != \
                "${cross_device_hashes[$i]}" ]] ||
            [[ $(stat -c '%a' "$f") != "${cross_device_modes[$i]}" ]]; then
            cross_device_intact=0
            fail "governance cross-device refusal changed original hash or mode: $f"
        fi
    done
    if ((cross_device_intact)); then
        pass "governance cross-device refusal preserves every original managed hash and mode"
    fi

    cross_device_symlink_intact=1
    for i in "${!cross_device_files[@]}"; do
        f=${cross_device_files[$i]}
        if [[ $(sha256sum "$f" | awk '{ print $1 }') != \
            "${cross_device_hashes[$i]}" ]] ||
            [[ $(stat -c '%a' "$f") != "${cross_device_modes[$i]}" ]]; then
            cross_device_symlink_intact=0
        fi
    done
    if ((cross_device_symlink_intact)); then
        pass "governance cross-device refusal writes no managed file through the destination symlink"
    else
        fail "governance cross-device refusal wrote a managed file through the destination symlink"
    fi

    if [[ $(governance_file_state "${cross_device_retired_files[@]}") == \
        "$cross_device_retired_state" ]]; then
        pass "governance cross-device refusal removes no retired copy"
    else
        fail "governance cross-device refusal removed or changed a retired copy"
    fi

    cross_device_unrelated_intact=1
    for i in "${!cross_device_unrelated_files[@]}"; do
        f=${cross_device_unrelated_files[$i]}
        if [[ ! -f $f || -L $f ]] ||
            [[ $(sha256sum "$f" | awk '{ print $1 }') != \
                "${cross_device_unrelated_hashes[$i]}" ]] ||
            [[ $(stat -c '%a' "$f") != \
                "${cross_device_unrelated_modes[$i]}" ]]; then
            cross_device_unrelated_intact=0
            fail "governance cross-device refusal changed or removed unrelated file: $f"
        fi
    done
    if ((cross_device_unrelated_intact)); then
        pass "governance cross-device refusal removes no unrelated file"
    fi
fi

for i in "${!installed_governance_files[@]}"; do
    printf '\nrollback fixture %s\n' "$i" \
        >>"${installed_governance_files[$i]}"
done
chmod 0600 "$installed_config"
chmod 0700 "$installed_hook"
rollback_state=$(governance_file_state "${installed_governance_files[@]}")
hooks_dir=$governance_home/hooks
hooks_dir_mode=$(stat -c '%a' "$hooks_dir")
commit_failure_log=$sandbox/governance-commit-failure.log
if chmod 0500 "$hooks_dir"; then
    env COPILOT_HOME="$governance_home" \
        bash "$governance_installer" install \
        >"$commit_failure_log" 2>&1
    commit_failure_status=$?
    if chmod "$hooks_dir_mode" "$hooks_dir"; then
        pass "governance commit-failure test restored hook-directory permissions"
    else
        fail "governance commit-failure test could not restore hook-directory permissions"
    fi
else
    commit_failure_status=0
    fail "governance commit-failure test could not restrict hook-directory permissions"
fi
if ((commit_failure_status != 0)); then
    pass "governance reinstall reports a real destination commit failure"
else
    fail "governance reinstall unexpectedly succeeded with a non-writable hooks directory"
fi
if grep -Fq -- \
    'cannot install governance hook; previous files were restored' \
    "$commit_failure_log"; then
    pass "governance commit failure is reported at the governance-hook replacement"
else
    fail "governance commit failure did not reach the governance-hook replacement"
fi
if [[ $(governance_file_state "${installed_governance_files[@]}") == \
    "$rollback_state" ]]; then
    pass "governance commit failure keeps every original file/hash/mode"
else
    fail "governance commit failure changed an original file, hash, or mode"
fi

# Fail only the second staged commit, so the replaced hook must be restored.
mv_shim_dir=$sandbox/governance-mv-shim
mkdir -p "$mv_shim_dir"
{
    printf '#!%s\n' "$BASH"
    printf '%s\n' 'for arg in "$@"; do [[ $arg == */new.1 ]] && exit 1; done'
    printf 'exec %q "$@"\n' "$(command -v mv)"
} >"$mv_shim_dir/mv"
chmod 0755 "$mv_shim_dir/mv"
later_failure_log=$sandbox/governance-later-commit-failure.log
env PATH="$mv_shim_dir:$PATH" COPILOT_HOME="$governance_home" \
    bash "$governance_installer" install >"$later_failure_log" 2>&1
later_failure_status=$?
if ((later_failure_status != 0)) &&
    grep -Fq -- 'rollback restored governance hook' "$later_failure_log" &&
    grep -Fq -- \
        'cannot install hook configuration; previous files were restored' \
        "$later_failure_log"; then
    pass "governance later-destination commit failure rolls back the replaced hook"
else
    fail "governance later-destination commit failure did not roll back the replaced hook"
fi
if [[ $(governance_file_state "${installed_governance_files[@]}") == \
    "$rollback_state" ]]; then
    pass "governance rollback restores every original file/hash/mode with no missing destination"
else
    fail "governance rollback did not restore every original file, hash, and mode"
fi
expect_exit "governance reinstall repairs rollback-fixture drift" 0 \
    env COPILOT_HOME="$governance_home" bash "$governance_installer" install
expect_exit "governance check passes after rollback-fixture repair" 0 \
    env COPILOT_HOME="$governance_home" bash "$governance_installer" check

printf '\n# tampered\n' >>"$installed_hook"
expect_exit "governance check detects SHA-256 tampering" 1 \
    env COPILOT_HOME="$governance_home" bash "$governance_installer" check
expect_exit "governance uninstall preserves a drifted file" 1 \
    env COPILOT_HOME="$governance_home" bash "$governance_installer" uninstall
if [[ -f $installed_hook && -f $installed_config ]]; then
    pass "governance failed uninstall is atomic"
else
    fail "governance failed uninstall removed a managed file"
fi
expect_exit "governance reinstall repairs explicit sandbox drift" 0 \
    env COPILOT_HOME="$governance_home" bash "$governance_installer" install

jq '.disableAllHooks = true' "$settings_baseline" \
    >"$governance_home/settings.json"
expect_exit "governance check rejects disableAllHooks" 1 \
    env COPILOT_HOME="$governance_home" bash "$governance_installer" check

jq '.disabledHooks = ["fixture-disabled-hook"]' "$settings_baseline" \
    >"$governance_home/settings.json"
expect_exit "governance check rejects unresolved disabledHooks" 1 \
    env COPILOT_HOME="$governance_home" bash "$governance_installer" check

jq '.planEffortLevel = "medium"' "$settings_baseline" \
    >"$governance_home/settings.json"
expect_exit "governance check rejects a non-max plan effort" 1 \
    env COPILOT_HOME="$governance_home" bash "$governance_installer" check

for settings_model in gpt-5.6-sol claude-opus-5 opus auto; do
    jq --arg model "$settings_model" '.model = $model' "$settings_baseline" \
        >"$governance_home/settings.json"
    expect_exit "governance check rejects user model $settings_model" 1 \
        env COPILOT_HOME="$governance_home" bash "$governance_installer" check
done
jq 'del(.model)' "$settings_baseline" >"$governance_home/settings.json"
expect_exit "governance check rejects an unset user model" 1 \
    env COPILOT_HOME="$governance_home" bash "$governance_installer" check
jq 'del(.model) | .planModel = "claude-opus-5.5"' "$settings_baseline" \
    >"$governance_home/settings.json"
expect_exit "governance check requires the session model despite a plan model" 1 \
    env COPILOT_HOME="$governance_home" bash "$governance_installer" check
jq '.planModel = "claude-opus-5"' "$settings_baseline" \
    >"$governance_home/settings.json"
expect_exit "governance check rejects a different plan model" 1 \
    env COPILOT_HOME="$governance_home" bash "$governance_installer" check
jq '.planModel = "claude-opus-5.5" | .planEffortLevel = "max" |
    .planContextTier = "long_context"' "$settings_baseline" \
    >"$governance_home/settings.json"
expect_exit "governance check accepts explicit SOP plan settings" 0 \
    env COPILOT_HOME="$governance_home" bash "$governance_installer" check

jq '.model = "claude-opus-5"' "$settings_baseline" \
    >"$governance_home/settings.json"
preflight_state=$(governance_file_state "${installed_governance_files[@]}")
expect_exit "governance install preflight refuses a non-SOP user model" 1 \
    env COPILOT_HOME="$governance_home" bash "$governance_installer" install
if [[ $(governance_file_state "${installed_governance_files[@]}") == \
    "$preflight_state" ]]; then
    pass "governance refused preflight changes no managed file"
else
    fail "governance refused preflight changed a managed file"
fi

cp "$settings_baseline" "$governance_home/settings.json"
expect_exit "governance check recovers after settings restoration" 0 \
    env COPILOT_HOME="$governance_home" bash "$governance_installer" check

# Retired scope-review agent and skill copies (PMD-20261006-001).
seed_known_retired
retired_check_output=$(env COPILOT_HOME="$governance_home" \
    bash "$governance_installer" check 2>&1)
retired_check_status=$?
if ((retired_check_status == 1)) &&
    grep -Fq -- "retired scope reviewer is still installed: $retired_agent" \
        <<<"$retired_check_output" &&
    grep -Fq -- \
        "retired scope-management skill is still installed: $retired_skill" \
        <<<"$retired_check_output"; then
    pass "governance check flags present retired copies"
else
    fail "governance check did not flag present retired copies (exit $retired_check_status)"
fi
expect_exit "governance install removes exact retired copies" 0 \
    env COPILOT_HOME="$governance_home" bash "$governance_installer" install
if [[ ! -e $retired_agent && ! -L $retired_agent &&
    ! -e $retired_skill_dir && -d $governance_home/agents &&
    -d $governance_home/skills ]]; then
    pass "governance install removed the retired files and empty skill directory only"
else
    fail "governance install left a retired path or removed a user directory"
fi
expect_exit "governance check passes once retired copies are removed" 0 \
    env COPILOT_HOME="$governance_home" bash "$governance_installer" check

seed_known_retired
printf '\nlocal edit\n' >>"$retired_skill"
retired_state=$(governance_file_state "${installed_governance_files[@]}" \
    "$retired_agent" "$retired_skill")
retired_install_output=$(env COPILOT_HOME="$governance_home" \
    bash "$governance_installer" install 2>&1)
retired_install_status=$?
if ((retired_install_status == 1)) &&
    grep -Fq -- 'nothing was changed; inspect and remove it manually' \
        <<<"$retired_install_output"; then
    pass "governance install refuses unknown retired content"
else
    fail "governance install did not refuse unknown retired content (exit $retired_install_status)"
fi
if [[ $(governance_file_state "${installed_governance_files[@]}" \
    "$retired_agent" "$retired_skill") == "$retired_state" ]]; then
    pass "governance refused install changes no managed or retired file"
else
    fail "governance refused install changed a managed or retired file"
fi
retired_check_output=$(env COPILOT_HOME="$governance_home" \
    bash "$governance_installer" check 2>&1)
if grep -Fq -- \
    "retired scope-management skill path holds unknown content or is not a regular file: $retired_skill; inspect and remove it manually" \
    <<<"$retired_check_output"; then
    pass "governance check flags unknown retired content"
else
    fail "governance check did not flag unknown retired content"
fi
expect_exit "governance uninstall refuses unknown retired content" 1 \
    env COPILOT_HOME="$governance_home" bash "$governance_installer" uninstall
if [[ $(governance_file_state "${installed_governance_files[@]}" \
    "$retired_agent" "$retired_skill") == "$retired_state" ]]; then
    pass "governance refused uninstall changes no managed or retired file"
else
    fail "governance refused uninstall changed a managed or retired file"
fi

rm -f -- "$retired_skill"
ln -s -- "$retired_skill_known" "$retired_skill"
retired_state=$(governance_file_state "${installed_governance_files[@]}" \
    "$retired_agent" "$retired_skill")
expect_exit "governance install refuses a non-regular retired path" 1 \
    env COPILOT_HOME="$governance_home" bash "$governance_installer" install
if [[ $(governance_file_state "${installed_governance_files[@]}" \
    "$retired_agent" "$retired_skill") == "$retired_state" ]]; then
    pass "governance non-regular retired refusal changes nothing"
else
    fail "governance non-regular retired refusal changed a path"
fi
rm -f -- "$retired_skill"
cp "$retired_skill_known" "$retired_skill"

governance_uninstall_output=$(env COPILOT_HOME="$governance_home" \
    bash "$governance_installer" uninstall 2>&1)
governance_uninstall_status=$?
if ((governance_uninstall_status == 0)); then
    pass "governance sandbox uninstall succeeds"
else
    fail "governance sandbox uninstall failed with exit $governance_uninstall_status"
fi
if [[ ! -e $installed_hook && ! -e $installed_config &&
    ! -e $retired_agent && ! -L $retired_agent && ! -e $retired_skill_dir ]]; then
    pass "governance uninstall removes managed files and exact retired copies"
else
    fail "governance uninstall left a managed file or retired copy"
fi
if grep -Fq -- \
    'Already-running registered sessions may still point at removed hook or configuration paths; uninstall while governed sessions are idle.' \
    <<<"$governance_uninstall_output"; then
    pass "governance uninstall output warns about registered running sessions"
else
    fail "governance uninstall output omits the registered-session warning"
fi
expect_exit "governance check fails after sandbox uninstall" 1 \
    env COPILOT_HOME="$governance_home" bash "$governance_installer" check

# The private unlisted-model table (PMD-20261201-001), exercised in a fixture
# parent so that no real table is read, copied, or printed.
table_parent=$sandbox/unlisted-table-parent
table_home=$sandbox/unlisted-table-home
mkdir -p "$table_parent/project-manager/scripts" "$table_home"
cp "$governance_installer" "$governance_hook" "$governance_hook_config" \
    "$table_parent/project-manager/scripts/"
printf '# Fixture source of truth\n' >"$table_parent/SOT.md"
git -C "$table_parent" init -q -b main
cp "$settings_baseline" "$table_home/settings.json"
table_installer=$table_parent/project-manager/scripts/beryllium-governance.sh
table_config=$table_home/hooks/beryllium-governance.json
table_file=$table_parent/.publication-gate/unlisted-models.json
rendered_table() {
    jq -r '.hooks.preToolUse[0].env.BERYLLIUM_UNLISTED_MODELS' "$table_config"
}
expect_exit "governance install renders without a private table" 0 \
    env COPILOT_HOME="$table_home" bash "$table_installer" install
if [[ $(rendered_table) == '{}' ]]; then
    pass "governance install renders an empty unlisted-model table when none exists"
else
    fail "governance install did not render an empty unlisted-model table"
fi
mkdir -p "$table_parent/.publication-gate"
cat >"$table_file" <<'EOF'
{
  "fixture-unlisted-model": {
    "reasoning_effort": "max",
    "context_tier": "long_context"
  }
}
EOF
expect_exit "governance check fails when the private table changes" 1 \
    env COPILOT_HOME="$table_home" bash "$table_installer" check
expect_exit "governance install embeds a valid private table" 0 \
    env COPILOT_HOME="$table_home" bash "$table_installer" install
if [[ $(rendered_table) == '{"fixture-unlisted-model":{"context_tier":"long_context","reasoning_effort":"max"}}' ]]; then
    pass "governance install embeds the private table in compact sorted form"
else
    fail "governance install did not embed the private table exactly"
fi
expect_exit "governance check passes with the embedded private table" 0 \
    env COPILOT_HOME="$table_home" bash "$table_installer" check
hook_unlisted_models=$(rendered_table)
payload=$(make_hook_payload "$governance_workspace" task \
    "$(jq -c '. + {model:"fixture-unlisted-model",reasoning_effort:"max",context_tier:"long_context"}' \
        <<<"$base_task_args")")
expect_hook_pass "governance hook admits a model from the rendered private table" \
    "$payload"
unset hook_unlisted_models
table_state=$(governance_file_state "$table_home/hooks/beryllium-governance-hook.sh" \
    "$table_config")
table_valid_copy=$sandbox/unlisted-table-valid.json
cp "$table_file" "$table_valid_copy"
# Each refused table leaves the managed files unchanged and is never printed.
refused_table_case() {
    local label=$1 message=$2 output status
    output=$(env COPILOT_HOME="$table_home" \
        bash "$table_installer" install 2>&1)
    status=$?
    if ((status == 1)) && grep -Fq -- "$message" <<<"$output" &&
        ! grep -Fq 'fixture-unlisted-model' <<<"$output"; then
        pass "governance install refuses a private table ($label) without printing it"
    else
        fail "governance install did not refuse a private table ($label) cleanly (exit $status)"
    fi
    if [[ $(governance_file_state "$table_home/hooks/beryllium-governance-hook.sh" \
        "$table_config") == "$table_state" ]]; then
        pass "governance refusal of a private table ($label) changes no managed file"
    else
        fail "governance refusal of a private table ($label) changed a managed file"
    fi
    expect_exit "governance check fails on a private table ($label)" 1 \
        env COPILOT_HOME="$table_home" bash "$table_installer" check
}
printf '{"fixture-unlisted-model":{"reasoning_effort":"max"}}\n' >"$table_file"
refused_table_case malformed 'private unlisted-model table is malformed'
{ printf '[]\n'; cat "$table_valid_copy"; } >"$table_file"
refused_table_case multi-document 'private unlisted-model table is malformed'
: >"$table_file"
refused_table_case empty 'private unlisted-model table is malformed'
rm -f -- "$table_file"
ln -s -- "$table_valid_copy" "$table_file"
refused_table_case symlinked 'private unlisted-model table is not a regular file'
rm -f -- "$table_file"
mkdir -- "$table_file"
refused_table_case directory 'private unlisted-model table is not a regular file'
rmdir -- "$table_file"

# --- inspect-components.sh ----------------------------------------------------------

inspect=$repository_root/scripts/inspect-components.sh
expect_exit "inspect-components without a mode exits 2" 2 bash "$inspect"
expect_exit "inspect-components with an unknown mode exits 2" 2 bash "$inspect" bogus
expect_exit "inspect-components state of an unregistered entry exits 1" 1 \
    bash "$inspect" state not-a-component
expect_exit "inspect-components components rejects extra arguments" 2 \
    bash "$inspect" components extra

# Build a synthetic workspace of tiny repositories so registry-check and the
# table modes are tested without depending on live component state. The
# symlink targets live beside the workspace, as the tracked
# ../agentic-os-research/... links expect.
synth=$sandbox/workspace
mkdir -p "$synth" "$sandbox/agentic-os-research"
init_repo() {
    local dir=$1 name=$2
    mkdir -p "$dir" &&
        git -C "$dir" init -q -b main &&
        git -C "$dir" -c user.name=fixture -c user.email=fixture@example.invalid \
            -c commit.gpgsign=false commit -q --allow-empty -m "fixture $name"
}
init_repo "$synth" workspace
for name in project-manager beryllium-hypervisor helium-te-poc formal-verification-research osr-claude \
    provenance-review analysis-workbook threat-modeler security-reviewer communications; do
    init_repo "$synth/$name" "$name"
done
init_repo "$sandbox/agentic-os-research/cheri-riscv-notes" cheri
init_repo "$sandbox/agentic-os-research/cheri-hypervisor-research" xrv
ln -s ../agentic-os-research/cheri-riscv-notes "$synth/cheri-riscv-notes"
ln -s ../agentic-os-research/cheri-hypervisor-research "$synth/cheri-hypervisor-research"

expect_exit "inspect-components components succeeds on the synthetic workspace" 0 \
    env PM_WORKSPACE_ROOT="$synth" bash "$inspect" components
expect_output "inspect-components components reports the direct Beryllium integration" \
    "beryllium-hypervisor	direct	clean	main" \
    env PM_WORKSPACE_ROOT="$synth" bash "$inspect" components
expect_output "inspect-components symlinks reports resolution" \
    "cheri-riscv-notes	../agentic-os-research/cheri-riscv-notes	resolved" \
    env PM_WORKSPACE_ROOT="$synth" bash "$inspect" symlinks
expect_output "inspect-components state reports no upstream" "upstream	none" \
    env PM_WORKSPACE_ROOT="$synth" bash "$inspect" state threat-modeler
expect_output "inspect-components status includes the parent section" \
    "== parent coordination repository ==" \
    env PM_WORKSPACE_ROOT="$synth" bash "$inspect" status
printf 'base\n' >"$synth/beryllium-hypervisor/fingerprint.txt"
git -C "$synth/beryllium-hypervisor" add fingerprint.txt
git -C "$synth/beryllium-hypervisor" \
    -c user.name=fixture -c user.email=fixture@example.invalid \
    -c commit.gpgsign=false commit -q -m "fingerprint fixture"
printf 'dirty\n' >>"$synth/beryllium-hypervisor/fingerprint.txt"
expect_output "inspect-components fingerprints a tracked dirty state" \
    "tracked-diff-sha256	" \
    env PM_WORKSPACE_ROOT="$synth" bash "$inspect" fingerprint beryllium-hypervisor
git -C "$synth/beryllium-hypervisor" checkout -q -- fingerprint.txt
printf 'untracked\n' >"$synth/beryllium-hypervisor/untracked.txt"
expect_exit "inspect-components fingerprint rejects untracked state" 1 \
    env PM_WORKSPACE_ROOT="$synth" bash "$inspect" fingerprint beryllium-hypervisor
rm -f -- "$synth/beryllium-hypervisor/untracked.txt"

registry=$synth/COMPONENTS.md
{
    printf '# Fixture registry\n\n'
    printf '**Current workstation root:** `%s`\n\n' "$synth"
    printf '| Workspace entry | Integration | Observed state | Role and boundary |\n'
    printf '| --- | --- | --- | --- |\n'
    for name in project-manager beryllium-hypervisor helium-te-poc formal-verification-research osr-claude \
        provenance-review analysis-workbook threat-modeler security-reviewer communications; do
        printf '| `%s/` | Ignored direct checkout | Clean `main` at `%s` | Fixture |\n' \
            "$name" "$(git -C "$synth/$name" rev-parse --short HEAD)"
    done
    for name in cheri-riscv-notes cheri-hypervisor-research; do
        printf '| `%s` | Tracked symlink | Clean `main` at `%s` | Fixture |\n' \
            "$name" "$(git -C "$synth/$name" rev-parse --short HEAD)"
    done
} >"$registry"
expect_exit "registry-check passes when every recorded revision matches" 0 \
    env PM_WORKSPACE_ROOT="$synth" bash "$inspect" registry-check "$registry"

alpha_registry=$synth/COMPONENTS.alpha.md
cp "$registry" "$alpha_registry"
sed -i 's/`project-manager\/`.*Clean `main` at `[0-9a-f]\{7\}`/`project-manager\/` | Ignored direct checkout | Clean `main` at `abcdefa`/' \
    "$alpha_registry"
expect_output "registry-check parses an all-alpha abbreviated revision" \
    "project-manager	abcdefa	" \
    env PM_WORKSPACE_ROOT="$synth" bash "$inspect" registry-check "$alpha_registry"

absent_registry=$synth/COMPONENTS.absent.md
cp "$registry" "$absent_registry"
mv "$synth/provenance-review" "$sandbox/provenance-review-absent"
sed -i '/`provenance-review\/`/c\| `provenance-review/` | Ignored direct checkout | **Absent** at the canonical path | Fixture |' \
    "$absent_registry"
expect_exit "registry-check accepts an explicitly recorded absent component" 0 \
    env PM_WORKSPACE_ROOT="$synth" bash "$inspect" registry-check "$absent_registry"
expect_output "registry-check reports an absent component match" \
    "provenance-review	absent	absent	match" \
    env PM_WORKSPACE_ROOT="$synth" bash "$inspect" registry-check "$absent_registry"
mv "$sandbox/provenance-review-absent" "$synth/provenance-review"

git -C "$synth/osr-claude" -c user.name=fixture -c user.email=fixture@example.invalid \
    -c commit.gpgsign=false commit -q --allow-empty -m "fixture drift"
expect_exit "registry-check fails after a component moves" 1 \
    env PM_WORKSPACE_ROOT="$synth" bash "$inspect" registry-check "$registry"
expect_output "registry-check names the drifted row" "osr-claude" \
    env PM_WORKSPACE_ROOT="$synth" bash "$inspect" registry-check "$registry"

sed -i '/`threat-modeler\/`/d' "$registry"
expect_output "registry-check reports a missing row" "threat-modeler	-	-	missing-row" \
    env PM_WORKSPACE_ROOT="$synth" bash "$inspect" registry-check "$registry"
printf '| `not-registered/` | Ignored direct checkout | Clean `main` at `0123456` | Fixture |\n' >>"$registry"
expect_output "registry-check reports an unregistered row" "not-registered	0123456	-	unregistered-row" \
    env PM_WORKSPACE_ROOT="$synth" bash "$inspect" registry-check "$registry"

rm -rf -- "$synth/provenance-review"
expect_output "inspect-components components reports an absent entry" \
    "provenance-review	direct	absent" \
    env PM_WORKSPACE_ROOT="$synth" bash "$inspect" components

# quiescence: a sandbox copy of the script with stub queue/tasking checks, so
# no live check is stubbed through an environment override.
qtool=$sandbox/qtool
qws=$sandbox/qws
qscratch=$sandbox/qscratch
mkdir -p "$qtool/scripts" "$qws" "$sandbox/qlinks" "$qscratch/locks"
cp "$inspect" "$qtool/scripts/inspect-components.sh"
for stub in pull-queues project-tasking; do
    printf '#!/usr/bin/env bash\n[[ ! -e "%s/fail-%s" ]]\n' "$qtool" "$stub" \
        >"$qtool/scripts/$stub.sh"
done
qinspect=$qtool/scripts/inspect-components.sh
qcommit() {
    git -C "$1" -c user.name=fixture -c user.email=fixture@example.invalid \
        -c commit.gpgsign=false commit -q "${@:2}"
}
init_repo "$qws" workspace
for name in project-manager beryllium-hypervisor helium-te-poc formal-verification-research osr-claude \
    provenance-review analysis-workbook threat-modeler security-reviewer communications; do
    init_repo "$qws/$name" "$name"
    printf '/%s/\n' "$name" >>"$qws/.gitignore"
done
printf '/worktrees/\n' >>"$qws/.gitignore"
init_repo "$sandbox/qlinks/cheri-riscv-notes" cheri
init_repo "$sandbox/qlinks/cheri-hypervisor-research" xrv
ln -s ../qlinks/cheri-riscv-notes "$qws/cheri-riscv-notes"
ln -s ../qlinks/cheri-hypervisor-research "$qws/cheri-hypervisor-research"
{
    printf '| Workspace entry | Integration | Observed state | Role |\n| --- | --- | --- | --- |\n'
    for name in project-manager beryllium-hypervisor helium-te-poc formal-verification-research osr-claude \
        provenance-review analysis-workbook threat-modeler security-reviewer communications \
        cheri-riscv-notes cheri-hypervisor-research; do
        printf '| `%s/` | Fixture | Clean `main` at `%s` | Fixture |\n' \
            "$name" "$(git -C "$qws/$name" rev-parse --short HEAD)"
    done
} >"$qws/COMPONENTS.md"
git -C "$qws" add .gitignore COMPONENTS.md cheri-riscv-notes cheri-hypervisor-research
qcommit "$qws" -m "fixture registry"
git -C "$qws/beryllium-hypervisor" worktree add -q -b in-container "$qws/worktrees/be-a"
git -C "$qws/beryllium-hypervisor" worktree add -q -b outside "$sandbox/qoutside-wt"
git -C "$qws" worktree add -q -b parent-linked "$sandbox/qparent-wt"
qrun() {
    env -u PM_MAINTENANCE_RESERVATION \
        PM_WORKSPACE_ROOT="$qws" PM_OWNER_SESSION_SCRATCH="$qscratch" \
        bash "$qinspect" quiescence
}

expect_exit "quiescence rejects extra arguments" 2 \
    env PM_WORKSPACE_ROOT="$qws" bash "$qinspect" quiescence extra
expect_exit "quiescence passes automated preconditions on a clean sandbox" 0 qrun
expect_output "quiescence reports automated preconditions passing" \
    "automated-preconditions	pass" qrun
expect_output "quiescence never claims quiescence is established" \
    "not established by this check" qrun
expect_output "quiescence keeps human confirmation manual" \
    "human-confirmation	same-turn	manual" qrun
expect_output "quiescence keeps active-session reports manual" \
    "active-session-reports	handoffs-returns-runtime	manual" qrun
expect_output "quiescence reports a free global reservation without failing" \
    "global-reservation	maintenance	free" qrun
expect_output "quiescence enumerates an ignored worktrees/ linked worktree" \
    "beryllium-hypervisor:$qws/worktrees/be-a	pass" qrun
expect_output "quiescence enumerates an outside-workspace linked worktree" \
    "beryllium-hypervisor:$sandbox/qoutside-wt	pass" qrun
expect_output "quiescence enumerates parent-repository linked worktrees" \
    "workspace:$sandbox/qparent-wt	pass" qrun

printf 'x\n' >"$qws/worktrees/be-a/dirty.txt"
expect_exit "quiescence fails on a dirty ignored worktrees/ linked worktree" 1 qrun
expect_output "quiescence names the dirty ignored linked worktree" \
    "beryllium-hypervisor:$qws/worktrees/be-a	fail	dirty" qrun
rm -f -- "$qws/worktrees/be-a/dirty.txt"

printf 'x\n' >"$sandbox/qoutside-wt/dirty.txt"
expect_output "quiescence fails on a dirty outside-workspace linked worktree" \
    "beryllium-hypervisor:$sandbox/qoutside-wt	fail	dirty" qrun
rm -f -- "$sandbox/qoutside-wt/dirty.txt"

printf 'x\n' >"$sandbox/qparent-wt/dirty.txt"
expect_output "quiescence fails on a dirty parent linked worktree" \
    "workspace:$sandbox/qparent-wt	fail	dirty" qrun
rm -f -- "$sandbox/qparent-wt/dirty.txt"

printf 'x\n' >"$qws/threat-modeler/untracked.txt"
expect_exit "quiescence fails on an untracked path in a registered entry" 1 qrun
expect_output "quiescence names the dirty registered entry" \
    "entry	threat-modeler	fail	dirty" qrun
rm -f -- "$qws/threat-modeler/untracked.txt"
git -C "$qws/threat-modeler" config status.showUntrackedFiles no
printf 'x\n' >"$qws/threat-modeler/hidden.txt"
expect_output "quiescence sees untracked paths despite status.showUntrackedFiles=no" \
    "entry	threat-modeler	fail	dirty" qrun
rm -f -- "$qws/threat-modeler/hidden.txt"
git -C "$qws/threat-modeler" config --unset status.showUntrackedFiles

printf 'x\n' >"$qws/stray.txt"
expect_output "quiescence fails on a parent untracked path" \
    "entry	workspace	fail	dirty" qrun
rm -f -- "$qws/stray.txt"

: >"$qtool/fail-pull-queues"
expect_output "quiescence fails when the queue check fails" \
    "queues	pull-queues.sh	fail" qrun
rm -f -- "$qtool/fail-pull-queues"
: >"$qtool/fail-project-tasking"
expect_output "quiescence fails when tasking is stale" \
    "tasking	project-tasking.sh	fail" qrun
rm -f -- "$qtool/fail-project-tasking"

: >"$qscratch/locks/threat-modeler.lock"
exec {qlock_fd}>"$qscratch/locks/threat-modeler.lock"
flock -n "$qlock_fd"
expect_exit "quiescence fails while an owner-session writer lock is held" 1 qrun
expect_output "quiescence names the held writer lock" \
    "writer-lock	threat-modeler.lock	fail	held" qrun
exec {qlock_fd}>&-
expect_exit "quiescence passes again once the writer lock is released" 0 qrun
maint=$repository_root/scripts/maintenance-reservation.sh
expect_output "quiescence passes inside a held global reservation" \
    "global-reservation	maintenance	pass	held" \
    env PM_OWNER_SESSION_SCRATCH="$qscratch" bash "$maint" hold -- \
    env PM_WORKSPACE_ROOT="$qws" bash "$qinspect" quiescence
expect_exit "quiescence exits 0 inside a held global reservation" 0 \
    env PM_OWNER_SESSION_SCRATCH="$qscratch" bash "$maint" hold -- \
    env PM_WORKSPACE_ROOT="$qws" bash "$qinspect" quiescence
exec {qglobal_fd}>>"$qscratch/global/maintenance.lock"
flock -n -x "$qglobal_fd"
expect_exit "quiescence fails while another holder has the global reservation" 1 qrun
expect_output "quiescence names a foreign global reservation holder" \
    "global-reservation	maintenance	fail	held by another holder" qrun
exec {qglobal_fd}>&-
mv "$qscratch/global/maintenance.lock" "$qscratch/global/maintenance.lock.real"
ln -s "$sandbox/nonexistent-lock" "$qscratch/global/maintenance.lock"
expect_output "quiescence fails on a dangling symlinked global lock" \
    "global-reservation	maintenance	fail	unsupported" qrun
rm -f -- "$qscratch/global/maintenance.lock"
mv "$qscratch/global/maintenance.lock.real" "$qscratch/global/maintenance.lock"
mv "$qscratch/locks" "$qscratch/locks.real"
ln -s "$qscratch/locks.real" "$qscratch/locks"
expect_output "quiescence fails on a symlinked writer-lock directory" \
    "writer-locks	owner-sessions	fail	lock root is a symbolic link" qrun
rm -f -- "$qscratch/locks"
mv "$qscratch/locks.real" "$qscratch/locks"
ln -s "$qscratch/locks/threat-modeler.lock" "$qscratch/locks/link.lock"
expect_output "quiescence fails on a non-regular writer lock entry" \
    "writer-lock	link.lock	fail	unsupported" qrun
rm -f -- "$qscratch/locks/link.lock"

rm -rf -- "$sandbox/qoutside-wt"
expect_output "quiescence fails on a missing (prunable) linked worktree" \
    "beryllium-hypervisor:$sandbox/qoutside-wt	fail	prunable" qrun

qcommit "$qws/osr-claude" --allow-empty -m "fixture drift"
expect_output "quiescence fails on registry drift" \
    "registry-check	COMPONENTS.md	fail	drift" qrun

# --- pull-queues.sh ------------------------------------------------------------------

pull=$repository_root/scripts/pull-queues.sh
expect_exit "pull-queues without a mode exits 2" 2 bash "$pull"
expect_exit "pull-queues with an unknown mode exits 2" 2 \
    bash "$pull" --workspace "$fixture_workspace" --ledger "$ledgers/complete.md" bogus
expect_exit "pull-queues check passes on the complete fixture ledger" 0 \
    bash "$pull" --workspace "$fixture_workspace" --ledger "$ledgers/complete.md" check
expect_exit "pull-queues check fails when a source row has no ledger row" 1 \
    bash "$pull" --workspace "$fixture_workspace" --ledger "$ledgers/missing.md" check
expect_exit "pull-queues check fails when a ledger claims an unapplied status" 1 \
    bash "$pull" --workspace "$fixture_workspace" --ledger "$ledgers/false-applied.md" check
expect_exit "pull-queues check fails on an orphan ledger row" 1 \
    bash "$pull" --workspace "$fixture_workspace" --ledger "$ledgers/orphan.md" check
expect_exit "pull-queues check fails on accepted/applied transfer rows" 1 \
    bash "$pull" --workspace "$fixture_workspace" --ledger "$ledgers/transfer-bad.md" check
expect_exit "pull-queues check fails when the ledger is absent" 1 \
    bash "$pull" --workspace "$fixture_workspace" --ledger "$ledgers/absent.md" check
expect_output "pull-queues list shows awaiting rows with their ledger IDs" \
    "analysis-workbook	PMQ-002	unconfirmed	PML-0002	deferred" \
    bash "$pull" --workspace "$fixture_workspace" --ledger "$ledgers/complete.md" list
expect_output "pull-queues list skips the None placeholder row" \
    "threat-modeler	DISC-001	new	PML-0004	routed" \
    bash "$pull" --workspace "$fixture_workspace" --ledger "$ledgers/complete.md" list
expect_output "pull-queues list shows transfer rows without code ticks" \
    "analysis-workbook-transfer	HET-001	new	PML-0005	routed" \
    bash "$pull" --workspace "$fixture_workspace" --ledger "$ledgers/complete.md" list
expect_output "pull-queues edits maps deferred to the analysis-workbook vocabulary" \
    "new value: deferred" \
    bash "$pull" --workspace "$fixture_workspace" --ledger "$ledgers/complete.md" edits
expect_output "pull-queues edits maps routed to the threat-modeler vocabulary" \
    "new value: routed" \
    bash "$pull" --workspace "$fixture_workspace" --ledger "$ledgers/complete.md" edits
expect_output "pull-queues edits never instructs an edit from project-manager" \
    "apply them in the owning component, never from project-manager" \
    bash "$pull" --workspace "$fixture_workspace" --ledger "$ledgers/complete.md" edits
expect_output "pull-queues summary counts awaiting rows" "analysis-workbook	3	2	3	0" \
    bash "$pull" --workspace "$fixture_workspace" --ledger "$ledgers/complete.md" summary
expect_output "pull-queues summary counts transfer rows once" "analysis-workbook-transfer	1	1	1	0" \
    bash "$pull" --workspace "$fixture_workspace" --ledger "$ledgers/complete.md" summary
expect_exit "pull-queues check passes on the live ledger" 0 bash "$pull" check

# --- project-tasking.sh -------------------------------------------------------

tasking=$repository_root/scripts/project-tasking.sh
tasking_workspace=$sandbox/tasking-workspace
tasking_pm=$tasking_workspace/project-manager
tasking_target=$sandbox/tasking-symlink-target
recovery_component=$tasking_workspace/recovery-component
owner_session_scratch=$sandbox/owner-session-scratch
owner_bootstrap_scratch=$sandbox/owner-bootstrap-scratch
owner_bootstrap_error_scratch=$sandbox/owner-bootstrap-error-scratch
owner_bootstrap_launch_scratch=$sandbox/owner-bootstrap-launch-scratch
owner_bootstrap_postpacket_scratch=$sandbox/owner-bootstrap-postpacket-scratch
owner_postpacket_error_scratch=$sandbox/owner-postpacket-error-scratch
owner_recovery_scratch=$sandbox/owner-recovery-scratch
mkdir -p "$tasking_pm/components" "$tasking_pm/outbox/tasking" "$tasking_pm/scripts" \
    "$tasking_pm/outbox/owner-recovery" \
    "$tasking_workspace/direct-component/.github/agents" "$tasking_target" \
    "$recovery_component" "$tasking_workspace/threat-modeler/.github/agents"
cp "$tasking" "$tasking_pm/scripts/project-tasking.sh"
cp "$owner_session" "$tasking_pm/scripts/owner-session.sh"
cp "$owner_recovery" "$tasking_pm/scripts/owner-recovery.sh"
chmod +x "$tasking_pm/scripts/owner-session.sh"
ln -s "$tasking_target" "$tasking_workspace/symlink-component"
printf '/outbox/tasking/*.md\n/scratch/\n' >"$tasking_pm/.gitignore"
printf '# direct-component\n' >"$tasking_pm/components/direct-component.md"
printf '# symlink-component\n' >"$tasking_pm/components/symlink-component.md"
printf '# other-component\n' >"$tasking_pm/components/other-component.md"
printf '# recovery-component\n' >"$tasking_pm/components/recovery-component.md"
printf '# threat-modeler\n' >"$tasking_pm/components/threat-modeler.md"
printf '# Global startup status fixture\n' >"$tasking_workspace/SOT.md"
cat >"$tasking_pm/outbox/component-requests.md" <<'EOF'
# Component requests

| Request ID | Raised on | Component | Request | Basis | Status | Priority | Resolved on | Note |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| PMR-001 | 2000-01-01 | direct-component | Do the direct task. | Fixture basis. | open | P2 | Not applicable | Direct note. |
| PMR-002 | 2000-01-01 | symlink-component | Do the symlink task. | Fixture basis. | open | P1 | Not applicable | Symlink note. |
| PMR-003 | 2000-01-01 | direct-component | Ignore the closed task. | Fixture basis. | closed | - | 2000-01-02 | Closed note. |
| PMR-004 | 2000-01-01 | other-component | Coordinate with `direct-component`. | Fixture basis. | open | P1 | Not applicable | Cross-component note. |
| PMR-006 | 2000-01-01 | project-manager | Keep this task self-managed. | Fixture basis. | open | P2 | Not applicable | Self-managed note. |
| PMR-007 | 2000-01-01 | direct-component | Do the second direct task. | Second fixture basis. | open | P3 | Not applicable | Second direct note. |
| PMR-008 | 2000-01-01 | recovery-component | Recover the exact dirty work. | Recovery fixture basis. | open | P1 | Not applicable | Sole recovery task. |
| PMR-064 | 2000-01-01 | threat-modeler | Adopt the exact Project Manager resolver. | Tasking bootstrap fixture basis. | open | P3 | Not applicable | Exact threat bootstrap request. |
| PMR-117 | 2000-01-01 | threat-modeler | Adopt the SOT-first startup contract. | SOT bootstrap fixture basis. | open | P3 | Not applicable | Exact threat SOT bootstrap request. |
| PMR-120 | 2000-01-01 | threat-modeler | Adopt the hidden maintenance owner. | Owner bootstrap fixture basis. | open | P2 | Not applicable | Exact hidden-owner bootstrap request. |
EOF
git -C "$recovery_component" init -q -b main
printf 'base\n' >"$recovery_component/work.txt"
git -C "$recovery_component" add work.txt
git -C "$recovery_component" \
    -c user.name=fixture -c user.email=fixture@example.invalid \
    -c commit.gpgsign=false commit -q -m "recovery component fixture"
recovery_head=$(git -C "$recovery_component" rev-parse HEAD)
printf 'dirty\n' >>"$recovery_component/work.txt"
recovery_diff_sha=$(
    git -C "$recovery_component" -c diff.external= \
        diff --binary --full-index --no-ext-diff --no-textconv HEAD -- |
        sha256sum | awk '{ print $1 }'
)
cat >"$tasking_pm/outbox/owner-recovery/PMR-008.tsv" <<EOF
component	recovery-component
request	PMR-008
branch	main
head	$recovery_head
prior-session	closed
tracked-diff-sha256	$recovery_diff_sha
status	 M work.txt
EOF
git -C "$tasking_pm" init -q
git -C "$tasking_pm" add .gitignore components outbox/component-requests.md \
    outbox/owner-recovery/PMR-008.tsv scripts/project-tasking.sh \
    scripts/owner-session.sh scripts/owner-recovery.sh
git -C "$tasking_pm" -c user.name=fixture -c user.email=fixture@example.invalid \
    -c commit.gpgsign=false commit -qm "tasking fixture"
git -C "$tasking_workspace/direct-component" init -q -b main
printf '%s\n' '---' 'name: fixture-owner' '---' \
    >"$tasking_workspace/direct-component/.github/agents/fixture-owner.agent.md"
git -C "$tasking_workspace/direct-component" add .github/agents/fixture-owner.agent.md
git -C "$tasking_workspace/direct-component" \
    -c user.name=fixture -c user.email=fixture@example.invalid \
    -c commit.gpgsign=false commit -q -m "direct component fixture"
git -C "$tasking_workspace/threat-modeler" init -q -b main
printf '%s\n' '---' 'name: threat-model-maintainer' '---' \
    >"$tasking_workspace/threat-modeler/.github/agents/threat-model-maintainer.agent.md"
printf '%s\n' '---' 'name: threat-modeler' '---' \
    >"$tasking_workspace/threat-modeler/.github/agents/threat-modeler.agent.md"
git -C "$tasking_workspace/threat-modeler" add .github/agents
git -C "$tasking_workspace/threat-modeler" \
    -c user.name=fixture -c user.email=fixture@example.invalid \
    -c commit.gpgsign=false commit -q -m "threat-modeler fixture"
fixture_request_blob=$(git -C "$tasking_pm" rev-parse \
    HEAD:outbox/component-requests.md)
fixture_sot_sha=$(sha256sum "$tasking_workspace/SOT.md" | awk '{ print $1 }')
fixture_threat_head=$(git -C "$tasking_workspace/threat-modeler" rev-parse HEAD)
sed -i \
    -e "s|^bootstrap_applied_request_blob=.*|bootstrap_applied_request_blob=$fixture_request_blob|" \
    -e "s|^bootstrap_review_sot_sha=.*|bootstrap_review_sot_sha=$fixture_sot_sha|" \
    -e "s|^bootstrap_review_component_head=.*|bootstrap_review_component_head=$fixture_threat_head|" \
    "$tasking_pm/scripts/owner-session.sh"
git -C "$tasking_pm" add scripts/owner-session.sh
git -C "$tasking_pm" -c user.name=fixture -c user.email=fixture@example.invalid \
    -c commit.gpgsign=false commit -q -m "bind bootstrap scope fixture"
owner_session=$tasking_pm/scripts/owner-session.sh
git -C "$tasking_target" init -q -b main
git -C "$tasking_target" -c user.name=fixture -c user.email=fixture@example.invalid \
    -c commit.gpgsign=false commit -q --allow-empty -m "symlink component fixture"

expect_exit "project-tasking without a mode exits 2" 2 \
    env PM_TASKING_ROOT="$tasking_pm" PM_TASKING_WORKSPACE="$tasking_workspace" \
    bash "$tasking"
expect_exit "project-tasking rejects an unknown mode" 2 \
    env PM_TASKING_ROOT="$tasking_pm" PM_TASKING_WORKSPACE="$tasking_workspace" \
    bash "$tasking" bogus
expect_exit "project-tasking generates committed request views" 0 \
    env PM_TASKING_ROOT="$tasking_pm" PM_TASKING_WORKSPACE="$tasking_workspace" \
    bash "$tasking" generate
require_file "$tasking_pm/outbox/tasking/direct-component.md"
require_file "$tasking_pm/outbox/tasking/other-component.md"
require_file "$tasking_pm/outbox/tasking/recovery-component.md"
require_file "$tasking_pm/outbox/tasking/symlink-component.md"
require_text "$tasking_pm/outbox/tasking/direct-component.md" 'PMR-004'
require_text "$tasking_pm/outbox/tasking/direct-component.md" '| Assigned to |'
require_text "$tasking_pm/outbox/tasking/direct-component.md" \
    '| `PMR-004` | P1 | `other-component` |'
tasking_anchor_sha=$(sha256sum "$tasking_workspace/SOT.md" | awk '{ print $1 }')
require_text "$tasking_pm/outbox/tasking/direct-component.md" \
    '**Global startup/status anchor:** `workspace://SOT.md`'
require_text "$tasking_pm/outbox/tasking/direct-component.md" \
    "**Global startup/status SHA-256:** \`$tasking_anchor_sha\`"
refute_pattern "$tasking_pm/outbox/tasking/direct-component.md" 'PMR-00[23]'
expect_output "project-tasking resolves a component name" "PMR-001" \
    env PM_TASKING_ROOT="$tasking_pm" PM_TASKING_WORKSPACE="$tasking_workspace" \
    bash "$tasking" resolve direct-component
expect_output "project-tasking resolves a direct component path" "PMR-001" \
    env PM_TASKING_ROOT="$tasking_pm" PM_TASKING_WORKSPACE="$tasking_workspace" \
    bash "$tasking" resolve "$tasking_workspace/direct-component"
expect_output "project-tasking resolves a tracked symlink path" "PMR-002" \
    env PM_TASKING_ROOT="$tasking_pm" PM_TASKING_WORKSPACE="$tasking_workspace" \
    bash "$tasking" resolve "$tasking_workspace/symlink-component"
expect_output "project-tasking dispatches one directly assigned request" \
    "# Project Manager dispatch packet v1" \
    env PM_TASKING_ROOT="$tasking_pm" PM_TASKING_WORKSPACE="$tasking_workspace" \
    bash "$tasking" dispatch direct-component PMR-001
expect_output "project-tasking dispatch packet includes the owner action" \
    "Do the direct task." \
    env PM_TASKING_ROOT="$tasking_pm" PM_TASKING_WORKSPACE="$tasking_workspace" \
    bash "$tasking" dispatch direct-component PMR-001
expect_output "project-tasking dispatch packet includes the request blob" \
    "**Source request blob:**" \
    env PM_TASKING_ROOT="$tasking_pm" PM_TASKING_WORKSPACE="$tasking_workspace" \
    bash "$tasking" dispatch direct-component PMR-001
expect_output "project-tasking dispatch packet includes the startup anchor" \
    "**Global startup/status anchor:** \`workspace://SOT.md\`" \
    env PM_TASKING_ROOT="$tasking_pm" PM_TASKING_WORKSPACE="$tasking_workspace" \
    bash "$tasking" dispatch direct-component PMR-001
expect_output "project-tasking dispatch packet includes the current anchor hash" \
    "**Global startup/status SHA-256:** \`$tasking_anchor_sha\`" \
    env PM_TASKING_ROOT="$tasking_pm" PM_TASKING_WORKSPACE="$tasking_workspace" \
    bash "$tasking" dispatch direct-component PMR-001
expect_output "project-tasking dispatch packet preserves the no-gate boundary" \
    "does not grant or infer implementation authorization" \
    env PM_TASKING_ROOT="$tasking_pm" PM_TASKING_WORKSPACE="$tasking_workspace" \
    bash "$tasking" dispatch direct-component PMR-001
dispatch_output=$(env PM_TASKING_ROOT="$tasking_pm" \
    PM_TASKING_WORKSPACE="$tasking_workspace" \
    bash "$tasking" dispatch direct-component PMR-001 2>/dev/null || true)
if [[ $dispatch_output == *PMR-001* &&
      $dispatch_output != *PMR-002* &&
      $dispatch_output != *PMR-003* &&
      $dispatch_output != *PMR-004* &&
      $dispatch_output != *PMR-006* ]]; then
    pass "project-tasking dispatch packet contains only the selected request"
else
    fail "project-tasking dispatch packet leaked another request"
fi
expect_exit "project-tasking dispatch rejects a closed request" 1 \
    env PM_TASKING_ROOT="$tasking_pm" PM_TASKING_WORKSPACE="$tasking_workspace" \
    bash "$tasking" dispatch direct-component PMR-003
expect_exit "project-tasking dispatch rejects the wrong component" 1 \
    env PM_TASKING_ROOT="$tasking_pm" PM_TASKING_WORKSPACE="$tasking_workspace" \
    bash "$tasking" dispatch direct-component PMR-002
expect_exit "project-tasking dispatch rejects a cross-named request" 1 \
    env PM_TASKING_ROOT="$tasking_pm" PM_TASKING_WORKSPACE="$tasking_workspace" \
    bash "$tasking" dispatch direct-component PMR-004
expect_output "project-tasking dispatch accepts the directly assigned component" \
    "Coordinate with \`direct-component\`." \
    env PM_TASKING_ROOT="$tasking_pm" PM_TASKING_WORKSPACE="$tasking_workspace" \
    bash "$tasking" dispatch other-component PMR-004
expect_exit "project-tasking dispatch rejects an unknown request" 1 \
    env PM_TASKING_ROOT="$tasking_pm" PM_TASKING_WORKSPACE="$tasking_workspace" \
    bash "$tasking" dispatch direct-component PMR-999
expect_exit "project-tasking dispatch rejects a malformed request ID" 1 \
    env PM_TASKING_ROOT="$tasking_pm" PM_TASKING_WORKSPACE="$tasking_workspace" \
    bash "$tasking" dispatch direct-component PMR-1
expect_exit "project-tasking dispatch rejects a path in place of a component" 1 \
    env PM_TASKING_ROOT="$tasking_pm" PM_TASKING_WORKSPACE="$tasking_workspace" \
    bash "$tasking" dispatch "$tasking_workspace/direct-component" PMR-001
expect_exit "project-tasking dispatch rejects missing arguments" 2 \
    env PM_TASKING_ROOT="$tasking_pm" PM_TASKING_WORKSPACE="$tasking_workspace" \
    bash "$tasking" dispatch direct-component
expect_exit "project-tasking dispatch rejects extra arguments" 2 \
    env PM_TASKING_ROOT="$tasking_pm" PM_TASKING_WORKSPACE="$tasking_workspace" \
    bash "$tasking" dispatch direct-component PMR-001 extra
expect_exit "project-tasking dispatch rejects project-manager self-dispatch" 1 \
    env PM_TASKING_ROOT="$tasking_pm" PM_TASKING_WORKSPACE="$tasking_workspace" \
    bash "$tasking" dispatch project-manager PMR-006
resolve_from_workspace_entry() {
    local entry=$1
    (
        cd -- "$entry" || exit 2
        env PM_TASKING_ROOT="$tasking_pm" \
            PM_TASKING_WORKSPACE="$tasking_workspace" \
            bash "${PWD%/*}/project-manager/scripts/project-tasking.sh" resolve .
    )
}
expect_output "documented resolver works from a symlink workspace entry" "PMR-002" \
    resolve_from_workspace_entry "$tasking_workspace/symlink-component"
resolve_from_workspace_root() {
    (
        cd -- "$tasking_workspace" || exit 2
        env PM_TASKING_ROOT="$tasking_pm" \
            PM_TASKING_WORKSPACE="$tasking_workspace" \
            bash ./project-manager/scripts/project-tasking.sh resolve direct-component
    )
}
expect_output "workspace-root resolver form works" "PMR-001" \
    resolve_from_workspace_root
resolve_from_physical_symlink_target() {
    (
        cd -- "$tasking_target" || exit 2
        env PM_TASKING_ROOT="$tasking_pm" \
            PM_TASKING_WORKSPACE="$tasking_workspace" \
            bash "$tasking_pm/scripts/project-tasking.sh" resolve .
    )
}
expect_output "explicit PM tasking roots resolve a physical symlink target" "PMR-002" \
    resolve_from_physical_symlink_target
expect_exit "project-tasking check accepts current generated views" 0 \
    env PM_TASKING_ROOT="$tasking_pm" PM_TASKING_WORKSPACE="$tasking_workspace" \
    bash "$tasking" check
printf 'changed\n' >>"$tasking_workspace/SOT.md"
expect_exit "project-tasking rejects a changed startup anchor" 1 \
    env PM_TASKING_ROOT="$tasking_pm" PM_TASKING_WORKSPACE="$tasking_workspace" \
    bash "$tasking" resolve direct-component
expect_exit "project-tasking dispatch rejects a changed startup anchor" 1 \
    env PM_TASKING_ROOT="$tasking_pm" PM_TASKING_WORKSPACE="$tasking_workspace" \
    bash "$tasking" dispatch direct-component PMR-001
printf '# Global startup status fixture\n' >"$tasking_workspace/SOT.md"
expect_exit "project-tasking accepts a restored startup anchor" 0 \
    env PM_TASKING_ROOT="$tasking_pm" PM_TASKING_WORKSPACE="$tasking_workspace" \
    bash "$tasking" check
mv -- "$tasking_workspace/SOT.md" "$tasking_workspace/SOT.md.saved"
expect_exit "project-tasking rejects a missing startup anchor" 1 \
    env PM_TASKING_ROOT="$tasking_pm" PM_TASKING_WORKSPACE="$tasking_workspace" \
    bash "$tasking" resolve direct-component
expect_exit "project-tasking generate rejects a missing startup anchor" 1 \
    env PM_TASKING_ROOT="$tasking_pm" PM_TASKING_WORKSPACE="$tasking_workspace" \
    bash "$tasking" generate
mv -- "$tasking_workspace/SOT.md.saved" "$tasking_workspace/SOT.md"
mv -- "$tasking_workspace/SOT.md" "$tasking_workspace/SOT.md.real"
ln -s SOT.md.real "$tasking_workspace/SOT.md"
expect_exit "project-tasking rejects a symlinked startup anchor" 1 \
    env PM_TASKING_ROOT="$tasking_pm" PM_TASKING_WORKSPACE="$tasking_workspace" \
    bash "$tasking" resolve direct-component
expect_exit "project-tasking generate rejects a symlinked startup anchor" 1 \
    env PM_TASKING_ROOT="$tasking_pm" PM_TASKING_WORKSPACE="$tasking_workspace" \
    bash "$tasking" generate
rm -f -- "$tasking_workspace/SOT.md"
mv -- "$tasking_workspace/SOT.md.real" "$tasking_workspace/SOT.md"

expect_exit "owner-session prepares a multi-PMR ordinary owner packet" 0 \
    env PM_TASKING_ROOT="$tasking_pm" PM_TASKING_WORKSPACE="$tasking_workspace" \
    PM_OWNER_SESSION_SCRATCH="$owner_session_scratch" \
    bash "$owner_session" prepare direct-component PMR-001 PMR-007
owner_packets=("$owner_session_scratch"/*.md)
if ((${#owner_packets[@]} == 1)); then
    pass "owner-session writes one private packet"
    owner_packet=${owner_packets[0]}
    require_text "$owner_packet" '# Human-started component owner session packet v1'
    require_text "$owner_packet" '**Selected requests:** `PMR-001` `PMR-007`'
    require_text "$owner_packet" 'components/direct-component.md'
    require_text "$owner_packet" 'Do the direct task.'
    require_text "$owner_packet" 'Do the second direct task.'
    refute_pattern "$owner_packet" 'PMR-00[2346]'
    require_text "$owner_packet" 'Never infer an unanswered gate.'
    require_text "$owner_packet" 'Do not perform another PMR, push, fetch'
    require_text "$owner_packet" \
        "bash $tasking_pm/scripts/project-tasking.sh resolve direct-component"
    require_text "$owner_packet" \
        'Load `cross-repo-collaboration` before substantively consuming'
    refute_pattern "$owner_packet" 'Tasking bootstrap'
    refute_pattern "$owner_packet" \
        'Exact bootstrap scope steering|resume-threat-owner-rollout|threat-owner-standard-v1-correction'
else
    fail "owner-session did not write exactly one private packet"
fi
ordinary_logs=("$owner_session_scratch"/preflight/*.log)
if ((${#ordinary_logs[@]} == 1)); then
    mapfile -t ordinary_log_lines <"${ordinary_logs[0]}"
    if ((${#ordinary_log_lines[@]} == 10)) &&
        [[ ${ordinary_log_lines[0]} == schema=OWNER_SESSION_PREFLIGHT_V1 &&
           ${ordinary_log_lines[1]} =~ ^timestamp=[0-9]{8}T[0-9]{6}Z$ &&
           ${ordinary_log_lines[2]} == mode=prepare &&
           ${ordinary_log_lines[3]} == component=direct-component &&
           ${ordinary_log_lines[4]} == agent=ordinary-default &&
           ${ordinary_log_lines[5]} == requests=PMR-001,PMR-007 &&
           ${ordinary_log_lines[6]} == tasking_bootstrap=no &&
           ${ordinary_log_lines[7]} == stage=complete &&
           ${ordinary_log_lines[8]} == result=prepared &&
           ${ordinary_log_lines[9]} == reason=none ]]; then
        pass "ordinary owner prepare log has the exact field allowlist"
    else
        fail "ordinary owner prepare log field set or values differ"
    fi
    if [[ $(stat -c '%a' "${ordinary_logs[0]}") == 600 ]]; then
        pass "ordinary owner preflight log is mode 0600"
    else
        fail "ordinary owner preflight log mode is not 0600"
    fi
    if [[ $(stat -c '%a' "$owner_session_scratch/preflight") == 700 ]]; then
        pass "ordinary owner preflight directory is mode 0700"
    else
        fail "ordinary owner preflight directory mode is not 0700"
    fi
else
    fail "owner-session did not write exactly one ordinary prepare log"
fi
expect_exit "owner-session prepares the exact threat tasking bootstrap" 0 \
    env PM_TASKING_ROOT="$tasking_pm" PM_TASKING_WORKSPACE="$tasking_workspace" \
    PM_OWNER_SESSION_SCRATCH="$owner_bootstrap_scratch" \
    bash "$owner_session" --tasking-bootstrap --agent threat-model-maintainer \
    prepare threat-modeler PMR-120
bootstrap_packets=("$owner_bootstrap_scratch"/*.md)
if ((${#bootstrap_packets[@]} == 1)); then
    pass "owner-session writes one exact tasking-bootstrap packet"
    bootstrap_packet=${bootstrap_packets[0]}
    require_text "$bootstrap_packet" \
        '**Tasking bootstrap:** `threat-modeler/PMR-120`'
    require_text "$bootstrap_packet" '**Selected component agent:** `threat-model-maintainer`'
    require_text "$bootstrap_packet" '**Selected requests:** `PMR-120`'
    require_text "$bootstrap_packet" "**Source Project Manager commit:**"
    require_text "$bootstrap_packet" "**Source request blob:**"
    require_text "$bootstrap_packet" "**Bound SOT SHA-256:** \`$tasking_anchor_sha\`"
    require_text "$bootstrap_packet" \
        'Do not execute a parent or sibling script or Git command.'
    require_text "$bootstrap_packet" \
        "$tasking_pm/outbox/tasking/threat-modeler.md"
    require_text "$bootstrap_packet" \
        "$tasking_pm/templates/owner-agent-response.md"
    require_text "$bootstrap_packet" \
        "$tasking_pm/templates/owner-return.md"
    require_text "$bootstrap_packet" \
        'This exception is unusable after PMR-120 closes'
    require_text "$bootstrap_packet" \
        '## Exact bootstrap scope steering'
    require_text "$bootstrap_packet" \
        '**Review ID:** `threat-owner-standard-v1-correction-20261003-09`'
    require_text "$bootstrap_packet" '**Verdict:** `adjust`'
    require_text "$bootstrap_packet" \
        '**Authority:** `steering_only_no_approval_or_human_gate`'
    require_text "$bootstrap_packet" \
        '**Reviewed source request blob:** `0d7e84201e160c94080055fec121ff2dbf5540a8`'
    require_text "$bootstrap_packet" \
        "**Applied request blob:** \`$fixture_request_blob\`"
    require_text "$bootstrap_packet" \
        "**Reviewed SOT SHA-256:** \`$fixture_sot_sha\`"
    require_text "$bootstrap_packet" \
        "**Reviewed threat-modeler HEAD:** \`$fixture_threat_head\`"
    require_text "$bootstrap_packet" \
        '**Applied open request:** `PMR-120`'
    require_text "$bootstrap_packet" \
        '.github/agents/threat-modeler-owner.agent.md'
    require_text "$bootstrap_packet" \
        'six existing PMR-120 paths are a ceiling'
    require_text "$bootstrap_packet" \
        'templates/owner-agent-response.md'
    require_text "$bootstrap_packet" \
        'Required fields are exactly `protocol`, `component`,'
    require_text "$bootstrap_packet" \
        '`owner_profile`, `request_id`, structured `source`'
    require_text "$bootstrap_packet" \
        '`requested_pm_action`; `question`;'
    require_text "$bootstrap_packet" \
        'all six exact states'
    require_text "$bootstrap_packet" \
        '`progress`, `needs_human`, `completed`, `partial`,'
    require_text "$bootstrap_packet" \
        'live-only'
    require_text "$bootstrap_packet" \
        'templates/owner-return.md'
    require_text "$bootstrap_packet" \
        '`completed`, `partial`, `blocked`, `needs_human`, `refused`, and'
    require_text "$bootstrap_packet" \
        'Protocol-string presence alone is insufficient.'
    require_text "$bootstrap_packet" \
        'do not rewrite the'
    require_text "$bootstrap_packet" \
        'project-wide PM templates'
    require_text "$bootstrap_packet" \
        'perform PMR-064/117'
    require_text "$bootstrap_packet" \
        'cross-repo-collaboration` is not triggered and must not be loaded'
    require_text "$bootstrap_packet" \
        'If no scope-review task runner or'
    require_text "$bootstrap_packet" \
        'that absence is not'
    require_text "$bootstrap_packet" \
        'one additional validated correction work commit'
    require_text "$bootstrap_packet" \
        'do not perform step 6 of the component'
    require_text "$bootstrap_packet" \
        'This packet does not trigger `cross-repo-collaboration`.'
    require_text "$bootstrap_packet" \
        'The collaboration skill'\''s absence is not a blocker'
    refute_pattern "$bootstrap_packet" \
        'Load `cross-repo-collaboration` before substantively consuming'
    require_text "$bootstrap_packet" \
        'material reassessment or replan'
    require_text "$bootstrap_packet" \
        'new human steering, requirements,'
    require_text "$bootstrap_packet" \
        'Stricter component-local instructions remain controlling.'
    require_text "$bootstrap_packet" \
        'original PMR-120 binding is consumed'
    require_text "$bootstrap_packet" \
        'after this component HEAD moves'
    refute_pattern "$bootstrap_packet" \
        "bash $tasking_pm/scripts/project-tasking.sh resolve threat-modeler"
else
    fail "owner-session did not write exactly one tasking-bootstrap packet"
fi
bootstrap_logs=("$owner_bootstrap_scratch"/preflight/*.log)
if ((${#bootstrap_logs[@]} == 1)); then
    mapfile -t bootstrap_log_lines <"${bootstrap_logs[0]}"
    if ((${#bootstrap_log_lines[@]} == 10)) &&
        [[ ${bootstrap_log_lines[0]} == schema=OWNER_SESSION_PREFLIGHT_V1 &&
           ${bootstrap_log_lines[1]} =~ ^timestamp=[0-9]{8}T[0-9]{6}Z$ &&
           ${bootstrap_log_lines[2]} == mode=prepare &&
           ${bootstrap_log_lines[3]} == component=threat-modeler &&
           ${bootstrap_log_lines[4]} == agent=threat-model-maintainer &&
           ${bootstrap_log_lines[5]} == requests=PMR-120 &&
           ${bootstrap_log_lines[6]} == tasking_bootstrap=yes &&
           ${bootstrap_log_lines[7]} == stage=complete &&
           ${bootstrap_log_lines[8]} == result=prepared &&
           ${bootstrap_log_lines[9]} == reason=none ]]; then
        pass "tasking-bootstrap prepare log has the exact field allowlist"
    else
        fail "tasking-bootstrap prepare log field set or values differ"
    fi
else
    fail "owner-session did not write exactly one tasking-bootstrap prepare log"
fi
bootstrap_mismatch_script=$sandbox/owner-session-bootstrap-mismatch.sh
cp "$owner_session" "$bootstrap_mismatch_script"
chmod +x "$bootstrap_mismatch_script"
sed -i \
    's/^bootstrap_applied_request_blob=.*/bootstrap_applied_request_blob=0000000000000000000000000000000000000000/' \
    "$bootstrap_mismatch_script"
expect_exit "tasking bootstrap rejects applied request-blob drift" 1 \
    env PM_TASKING_ROOT="$tasking_pm" PM_TASKING_WORKSPACE="$tasking_workspace" \
    PM_OWNER_SESSION_SCRATCH="$sandbox/bootstrap-request-mismatch-scratch" \
    bash "$bootstrap_mismatch_script" --tasking-bootstrap \
    --agent threat-model-maintainer prepare threat-modeler PMR-120
cp "$owner_session" "$bootstrap_mismatch_script"
sed -i \
    's/^bootstrap_review_sot_sha=.*/bootstrap_review_sot_sha=0000000000000000000000000000000000000000000000000000000000000000/' \
    "$bootstrap_mismatch_script"
expect_exit "tasking bootstrap rejects scope-review SOT drift" 1 \
    env PM_TASKING_ROOT="$tasking_pm" PM_TASKING_WORKSPACE="$tasking_workspace" \
    PM_OWNER_SESSION_SCRATCH="$sandbox/bootstrap-sot-mismatch-scratch" \
    bash "$bootstrap_mismatch_script" --tasking-bootstrap \
    --agent threat-model-maintainer prepare threat-modeler PMR-120
cp "$owner_session" "$bootstrap_mismatch_script"
sed -i \
    's/^bootstrap_review_component_head=.*/bootstrap_review_component_head=0000000000000000000000000000000000000000/' \
    "$bootstrap_mismatch_script"
expect_exit "tasking bootstrap rejects scope-review component drift" 1 \
    env PM_TASKING_ROOT="$tasking_pm" PM_TASKING_WORKSPACE="$tasking_workspace" \
    PM_OWNER_SESSION_SCRATCH="$sandbox/bootstrap-head-mismatch-scratch" \
    bash "$bootstrap_mismatch_script" --tasking-bootstrap \
    --agent threat-model-maintainer prepare threat-modeler PMR-120
expect_exit "tasking bootstrap rejects the default owner context" 1 \
    env PM_TASKING_ROOT="$tasking_pm" PM_TASKING_WORKSPACE="$tasking_workspace" \
    PM_OWNER_SESSION_SCRATCH="$owner_bootstrap_error_scratch" \
    bash "$owner_session" --tasking-bootstrap \
    prepare threat-modeler PMR-120
bootstrap_error_logs=("$owner_bootstrap_error_scratch"/preflight/*.log)
if ((${#bootstrap_error_logs[@]} == 1)); then
    mapfile -t bootstrap_error_lines <"${bootstrap_error_logs[0]}"
    if ((${#bootstrap_error_lines[@]} == 10)) &&
        [[ ${bootstrap_error_lines[0]} == schema=OWNER_SESSION_PREFLIGHT_V1 &&
           ${bootstrap_error_lines[1]} =~ ^timestamp=[0-9]{8}T[0-9]{6}Z$ &&
           ${bootstrap_error_lines[2]} == mode=prepare &&
           ${bootstrap_error_lines[3]} == component=threat-modeler &&
           ${bootstrap_error_lines[4]} == agent=ordinary-default &&
           ${bootstrap_error_lines[5]} == requests=PMR-120 &&
           ${bootstrap_error_lines[6]} == tasking_bootstrap=yes &&
           ${bootstrap_error_lines[7]} == stage=bootstrap-admission &&
           ${bootstrap_error_lines[8]} == result=error &&
           ${bootstrap_error_lines[9]} == reason=preflight-failed ]]; then
        pass "tasking-bootstrap failure log has the exact field allowlist"
    else
        fail "tasking-bootstrap failure log field set or values differ"
    fi
else
    fail "owner-session did not write exactly one bootstrap failure log"
fi
error_packets=("$owner_bootstrap_error_scratch"/*.md)
if [[ ! -e ${error_packets[0]} ]]; then
    pass "pre-packet bootstrap failure writes no owner packet"
else
    fail "pre-packet bootstrap failure retained an owner packet"
fi
expect_exit "tasking bootstrap rejects the threat-modeler orchestrator" 1 \
    env PM_TASKING_ROOT="$tasking_pm" PM_TASKING_WORKSPACE="$tasking_workspace" \
    PM_OWNER_SESSION_SCRATCH="$owner_bootstrap_scratch" \
    bash "$owner_session" --tasking-bootstrap --agent threat-modeler \
    prepare threat-modeler PMR-120
expect_exit "tasking bootstrap rejects another component" 1 \
    env PM_TASKING_ROOT="$tasking_pm" PM_TASKING_WORKSPACE="$tasking_workspace" \
    PM_OWNER_SESSION_SCRATCH="$owner_bootstrap_scratch" \
    bash "$owner_session" --tasking-bootstrap --agent threat-model-maintainer \
    prepare direct-component PMR-120
expect_exit "tasking bootstrap rejects the former PMR pair" 1 \
    env PM_TASKING_ROOT="$tasking_pm" PM_TASKING_WORKSPACE="$tasking_workspace" \
    PM_OWNER_SESSION_SCRATCH="$owner_bootstrap_scratch" \
    bash "$owner_session" --tasking-bootstrap --agent threat-model-maintainer \
    prepare threat-modeler PMR-064 PMR-117
expect_exit "tasking bootstrap rejects another threat request" 1 \
    env PM_TASKING_ROOT="$tasking_pm" PM_TASKING_WORKSPACE="$tasking_workspace" \
    PM_OWNER_SESSION_SCRATCH="$owner_bootstrap_scratch" \
    bash "$owner_session" --tasking-bootstrap --agent threat-model-maintainer \
    prepare threat-modeler PMR-117
expect_exit "tasking bootstrap rejects an extra PMR" 1 \
    env PM_TASKING_ROOT="$tasking_pm" PM_TASKING_WORKSPACE="$tasking_workspace" \
    PM_OWNER_SESSION_SCRATCH="$owner_bootstrap_scratch" \
    bash "$owner_session" --tasking-bootstrap --agent threat-model-maintainer \
    prepare threat-modeler PMR-120 PMR-064
expect_exit "owner-session rejects a wrong-component request" 1 \
    env PM_TASKING_ROOT="$tasking_pm" PM_TASKING_WORKSPACE="$tasking_workspace" \
    PM_OWNER_SESSION_SCRATCH="$owner_postpacket_error_scratch" \
    bash "$owner_session" prepare direct-component PMR-002
ordinary_postpacket_packets=("$owner_postpacket_error_scratch"/*.md)
if [[ ! -e ${ordinary_postpacket_packets[0]} ]]; then
    pass "ordinary post-packet failure removes the owner packet"
else
    fail "ordinary post-packet failure retained the owner packet"
fi
ordinary_postpacket_logs=("$owner_postpacket_error_scratch"/preflight/*.log)
if ((${#ordinary_postpacket_logs[@]} == 1)); then
    mapfile -t ordinary_postpacket_lines <"${ordinary_postpacket_logs[0]}"
    if ((${#ordinary_postpacket_lines[@]} == 10)) &&
        [[ ${ordinary_postpacket_lines[0]} == schema=OWNER_SESSION_PREFLIGHT_V1 &&
           ${ordinary_postpacket_lines[1]} =~ ^timestamp=[0-9]{8}T[0-9]{6}Z$ &&
           ${ordinary_postpacket_lines[2]} == mode=prepare &&
           ${ordinary_postpacket_lines[3]} == component=direct-component &&
           ${ordinary_postpacket_lines[4]} == agent=ordinary-default &&
           ${ordinary_postpacket_lines[5]} == requests=PMR-002 &&
           ${ordinary_postpacket_lines[6]} == tasking_bootstrap=no &&
           ${ordinary_postpacket_lines[7]} == stage=dispatch-packets &&
           ${ordinary_postpacket_lines[8]} == result=error &&
           ${ordinary_postpacket_lines[9]} == reason=preflight-failed ]]; then
        pass "ordinary post-packet failure log persists exact state"
    else
        fail "ordinary post-packet failure log differs"
    fi
else
    fail "ordinary post-packet failure did not retain one preflight log"
fi
expect_exit "owner-session rejects a closed request" 1 \
    env PM_TASKING_ROOT="$tasking_pm" PM_TASKING_WORKSPACE="$tasking_workspace" \
    PM_OWNER_SESSION_SCRATCH="$owner_session_scratch" \
    bash "$owner_session" prepare direct-component PMR-003
expect_exit "owner-session rejects duplicate request IDs" 1 \
    env PM_TASKING_ROOT="$tasking_pm" PM_TASKING_WORKSPACE="$tasking_workspace" \
    PM_OWNER_SESSION_SCRATCH="$owner_session_scratch" \
    bash "$owner_session" prepare direct-component PMR-001 PMR-001

copilot_stub=$sandbox/copilot-stub
copilot_capture=$sandbox/copilot-argv.txt
cat >"$copilot_stub" <<'EOF'
#!/bin/sh
: >"$COPILOT_CAPTURE"
for argument in "$@"; do
    printf '%s\n' "$argument" >>"$COPILOT_CAPTURE"
done
if [ -n "${COPILOT_READY:-}" ]; then
    : >"$COPILOT_READY"
fi
if [ "${COPILOT_SLEEP:-0}" != 0 ]; then
    sleep "$COPILOT_SLEEP"
fi
EOF
chmod +x "$copilot_stub"
require_pinned_launch() {
    # require_pinned_launch <capture> <label>: one argument per line, each
    # SOP flag immediately followed by its value (PMD-20261108-003).
    if awk 'prev == "--model" && $0 == "claude-opus-5.5" {m = 1}
        prev == "--reasoning-effort" && $0 == "max" {e = 1}
        prev == "--context" && $0 == "long_context" {c = 1}
        {prev = $0}
        END {exit !(m && e && c)}' "$1"; then
        pass "$2 pins --model claude-opus-5.5 --reasoning-effort max --context long_context"
    else
        fail "$2 does not pin the SOP model, effort, and context tier"
    fi
}
expect_exit "owner-session launches Copilot with the preloaded packet" 0 \
    env PM_TASKING_ROOT="$tasking_pm" PM_TASKING_WORKSPACE="$tasking_workspace" \
    PM_OWNER_SESSION_SCRATCH="$owner_session_scratch" \
    COPILOT_BIN="$copilot_stub" COPILOT_CAPTURE="$copilot_capture" \
    bash "$owner_session" launch direct-component PMR-001
require_text "$copilot_capture" '--no-auto-update'
require_text "$copilot_capture" '--yolo'
require_text "$copilot_capture" '-C'
require_text "$copilot_capture" "$tasking_workspace/direct-component"
require_text "$copilot_capture" '-i'
require_text "$copilot_capture" 'Read the complete owner-session packet at '
require_pinned_launch "$copilot_capture" "owner-session launch"
refute_pattern "$copilot_capture" '^-p$|^--prompt$|^--add-dir$|^--agent$'
expect_exit "owner-session selects an explicit component agent" 0 \
    env PM_TASKING_ROOT="$tasking_pm" PM_TASKING_WORKSPACE="$tasking_workspace" \
    PM_OWNER_SESSION_SCRATCH="$owner_session_scratch" \
    COPILOT_BIN="$copilot_stub" COPILOT_CAPTURE="$copilot_capture" \
    bash "$owner_session" --agent fixture-owner launch direct-component PMR-001
require_text "$copilot_capture" '--agent'
require_text "$copilot_capture" 'fixture-owner'
require_pinned_launch "$copilot_capture" "owner-session --agent launch"
bootstrap_capture=$sandbox/copilot-bootstrap-argv.txt
expect_exit "owner-session launches the exact threat tasking bootstrap" 0 \
    env PM_TASKING_ROOT="$tasking_pm" PM_TASKING_WORKSPACE="$tasking_workspace" \
    PM_OWNER_SESSION_SCRATCH="$owner_bootstrap_launch_scratch" \
    COPILOT_BIN="$copilot_stub" COPILOT_CAPTURE="$bootstrap_capture" \
    bash "$owner_session" --tasking-bootstrap --agent threat-model-maintainer \
    launch threat-modeler PMR-120
require_text "$bootstrap_capture" '--agent'
require_text "$bootstrap_capture" 'threat-model-maintainer'
require_pinned_launch "$bootstrap_capture" "owner-session tasking-bootstrap launch"
require_text "$bootstrap_capture" \
    'This human-run launcher already verified its SHA-256'
require_text "$bootstrap_capture" \
    'do not execute a parent or sibling command to rehash or resolve tasking'
require_text "$bootstrap_capture" \
    'compare the packet'\''s PM commit, request blob, SOT SHA-256'
refute_pattern "$bootstrap_capture" \
    'First verify its SHA-256 is'
bootstrap_launch_logs=("$owner_bootstrap_launch_scratch"/preflight/*.log)
if ((${#bootstrap_launch_logs[@]} == 1)); then
    mapfile -t bootstrap_launch_lines <"${bootstrap_launch_logs[0]}"
    if ((${#bootstrap_launch_lines[@]} == 10)) &&
        [[ ${bootstrap_launch_lines[0]} == schema=OWNER_SESSION_PREFLIGHT_V1 &&
           ${bootstrap_launch_lines[1]} =~ ^timestamp=[0-9]{8}T[0-9]{6}Z$ &&
           ${bootstrap_launch_lines[2]} == mode=launch &&
           ${bootstrap_launch_lines[3]} == component=threat-modeler &&
           ${bootstrap_launch_lines[4]} == agent=threat-model-maintainer &&
           ${bootstrap_launch_lines[5]} == requests=PMR-120 &&
           ${bootstrap_launch_lines[6]} == tasking_bootstrap=yes &&
           ${bootstrap_launch_lines[7]} == stage=complete &&
           ${bootstrap_launch_lines[8]} == result=launching &&
           ${bootstrap_launch_lines[9]} == reason=none ]]; then
        pass "tasking-bootstrap launch log has the exact field allowlist"
    else
        fail "tasking-bootstrap launch log field set or values differ"
    fi
else
    fail "owner-session did not write exactly one bootstrap launch log"
fi
expect_exit "owner-session rejects an unavailable component agent" 1 \
    env PM_TASKING_ROOT="$tasking_pm" PM_TASKING_WORKSPACE="$tasking_workspace" \
    PM_OWNER_SESSION_SCRATCH="$owner_session_scratch" \
    bash "$owner_session" --agent missing-owner prepare direct-component PMR-001
expect_exit "owner-session rejects an invalid component name" 1 \
    env PM_TASKING_ROOT="$tasking_pm" PM_TASKING_WORKSPACE="$tasking_workspace" \
    PM_OWNER_SESSION_SCRATCH="$owner_session_scratch" \
    bash "$owner_session" prepare Bad_Component PMR-001
expect_exit "owner-session rejects an invalid PMR ID" 1 \
    env PM_TASKING_ROOT="$tasking_pm" PM_TASKING_WORKSPACE="$tasking_workspace" \
    PM_OWNER_SESSION_SCRATCH="$owner_session_scratch" \
    bash "$owner_session" prepare direct-component PMR-1
expect_exit "owner-session prepares through a tracked symlink entry" 0 \
    env PM_TASKING_ROOT="$tasking_pm" PM_TASKING_WORKSPACE="$tasking_workspace" \
    PM_OWNER_SESSION_SCRATCH="$owner_session_scratch" \
    bash "$owner_session" prepare symlink-component PMR-002
expect_exit "owner-session rejects a missing Copilot binary" 1 \
    env PM_TASKING_ROOT="$tasking_pm" PM_TASKING_WORKSPACE="$tasking_workspace" \
    PM_OWNER_SESSION_SCRATCH="$owner_session_scratch" \
    COPILOT_BIN="$sandbox/missing-copilot" \
    bash "$owner_session" launch direct-component PMR-001

printf '\n# dirty fixture\n' >>"$tasking_pm/.gitignore"
expect_exit "owner-session rejects a dirty Project Manager worktree" 1 \
    env PM_TASKING_ROOT="$tasking_pm" PM_TASKING_WORKSPACE="$tasking_workspace" \
    PM_OWNER_SESSION_SCRATCH="$owner_session_scratch" \
    bash "$owner_session" prepare direct-component PMR-001
git -C "$tasking_pm" checkout -q -- .gitignore

git -C "$tasking_pm" -c user.name=fixture -c user.email=fixture@example.invalid \
    -c commit.gpgsign=false commit -q --allow-empty -m "stale owner packet fixture"
expect_exit "owner-session rejects stale generated tasking" 1 \
    env PM_TASKING_ROOT="$tasking_pm" PM_TASKING_WORKSPACE="$tasking_workspace" \
    PM_OWNER_SESSION_SCRATCH="$owner_session_scratch" \
    bash "$owner_session" prepare direct-component PMR-001
expect_exit "tasking bootstrap rejects stale generated tasking" 1 \
    env PM_TASKING_ROOT="$tasking_pm" PM_TASKING_WORKSPACE="$tasking_workspace" \
    PM_OWNER_SESSION_SCRATCH="$owner_bootstrap_scratch" \
    bash "$owner_session" --tasking-bootstrap --agent threat-model-maintainer \
    prepare threat-modeler PMR-120
expect_exit "owner-session accepts regenerated tasking" 0 \
    env PM_TASKING_ROOT="$tasking_pm" PM_TASKING_WORKSPACE="$tasking_workspace" \
    bash "$tasking" generate

copilot_ready=$sandbox/copilot-ready
copilot_first_capture=$sandbox/copilot-first-argv.txt
env PM_TASKING_ROOT="$tasking_pm" PM_TASKING_WORKSPACE="$tasking_workspace" \
    PM_OWNER_SESSION_SCRATCH="$owner_session_scratch" \
    COPILOT_BIN="$copilot_stub" COPILOT_CAPTURE="$copilot_first_capture" \
    COPILOT_READY="$copilot_ready" COPILOT_SLEEP=2 \
    bash "$owner_session" launch direct-component PMR-001 >/dev/null 2>&1 &
owner_session_pid=$!
for _ in $(seq 1 20); do
    [[ -e $copilot_ready ]] && break
    sleep 0.1
done
if [[ -e $copilot_ready ]]; then
    pass "owner-session first writer holds the launcher"
    expect_exit "owner-session rejects a concurrent writer" 1 \
        env PM_TASKING_ROOT="$tasking_pm" PM_TASKING_WORKSPACE="$tasking_workspace" \
        PM_OWNER_SESSION_SCRATCH="$owner_session_scratch" \
        COPILOT_BIN="$copilot_stub" COPILOT_CAPTURE="$copilot_capture" \
        bash "$owner_session" launch direct-component PMR-001
else
    fail "owner-session first writer did not reach Copilot"
fi
wait "$owner_session_pid"
if (($? == 0)); then
    pass "owner-session releases the writer reservation on exit"
else
    fail "owner-session first writer failed"
fi

rm -f -- "$copilot_ready"
bootstrap_first_capture=$sandbox/copilot-bootstrap-first-argv.txt
env PM_TASKING_ROOT="$tasking_pm" PM_TASKING_WORKSPACE="$tasking_workspace" \
    PM_OWNER_SESSION_SCRATCH="$owner_bootstrap_scratch" \
    COPILOT_BIN="$copilot_stub" COPILOT_CAPTURE="$bootstrap_first_capture" \
    COPILOT_READY="$copilot_ready" COPILOT_SLEEP=2 \
    bash "$owner_session" --tasking-bootstrap --agent threat-model-maintainer \
    launch threat-modeler PMR-120 >/dev/null 2>&1 &
owner_session_pid=$!
for _ in $(seq 1 20); do
    [[ -e $copilot_ready ]] && break
    sleep 0.1
done
if [[ -e $copilot_ready ]]; then
    pass "tasking-bootstrap first writer holds the launcher"
    expect_exit "tasking bootstrap rejects a concurrent writer" 1 \
        env PM_TASKING_ROOT="$tasking_pm" PM_TASKING_WORKSPACE="$tasking_workspace" \
        PM_OWNER_SESSION_SCRATCH="$owner_bootstrap_scratch" \
        COPILOT_BIN="$copilot_stub" COPILOT_CAPTURE="$bootstrap_capture" \
        bash "$owner_session" --tasking-bootstrap --agent threat-model-maintainer \
        launch threat-modeler PMR-120
else
    fail "tasking-bootstrap first writer did not reach Copilot"
fi
wait "$owner_session_pid"
if (($? == 0)); then
    pass "tasking-bootstrap writer reservation releases on exit"
else
    fail "tasking-bootstrap first writer failed"
fi

maint=$repository_root/scripts/maintenance-reservation.sh
expect_combined() {
    local description=$1 needle=$2 output
    shift 2
    output=$("$@" 2>&1)
    if printf '%s\n' "$output" | grep -Fq -- "$needle"; then
        pass "$description"
    else
        fail "$description (output lacks: $needle)"
    fi
}
expect_holder_success() {
    local description=$1 pid=$2
    if wait "$pid"; then
        pass "$description"
    else
        fail "$description (holder failed)"
    fi
}
expect_exit "maintenance-reservation rejects a missing command" 2 \
    env PM_OWNER_SESSION_SCRATCH="$owner_session_scratch" bash "$maint" hold --
expect_exit "maintenance-reservation rejects an unknown mode" 2 \
    env PM_OWNER_SESSION_SCRATCH="$owner_session_scratch" bash "$maint" status -- true
expect_exit "maintenance-reservation exports its marker to the command" 0 \
    env PM_OWNER_SESSION_SCRATCH="$owner_session_scratch" bash "$maint" hold -- \
    sh -c 'test "$PM_MAINTENANCE_RESERVATION" = held'
expect_exit "maintenance-reservation returns the command status" 7 \
    env PM_OWNER_SESSION_SCRATCH="$owner_session_scratch" bash "$maint" hold -- sh -c 'exit 7'
maint_ready=$sandbox/maintenance-ready
env PM_OWNER_SESSION_SCRATCH="$owner_session_scratch" bash "$maint" hold -- \
    sh -c ': >"$1"; sleep 4' sh "$maint_ready" >/dev/null 2>&1 &
maint_pid=$!
for _ in $(seq 1 20); do
    [[ -e $maint_ready ]] && break
    sleep 0.1
done
if [[ -e $maint_ready ]]; then
    pass "maintenance-reservation holds the global reservation"
    rm -f -- "$copilot_capture"
    expect_combined "owner-session launch is refused during the global reservation" \
        "global maintenance reservation is held" \
        env PM_TASKING_ROOT="$tasking_pm" PM_TASKING_WORKSPACE="$tasking_workspace" \
        PM_OWNER_SESSION_SCRATCH="$owner_session_scratch" \
        COPILOT_BIN="$copilot_stub" COPILOT_CAPTURE="$copilot_capture" \
        bash "$owner_session" launch direct-component PMR-001
    if [[ ! -e $copilot_capture ]]; then
        pass "refused owner-session launch did not start Copilot"
    else
        fail "refused owner-session launch started Copilot"
    fi
    rm -f -- "$bootstrap_capture"
    expect_combined "tasking-bootstrap launch is refused during the global reservation" \
        "global maintenance reservation is held" \
        env PM_TASKING_ROOT="$tasking_pm" PM_TASKING_WORKSPACE="$tasking_workspace" \
        PM_OWNER_SESSION_SCRATCH="$owner_session_scratch" \
        COPILOT_BIN="$copilot_stub" COPILOT_CAPTURE="$bootstrap_capture" \
        bash "$owner_session" --tasking-bootstrap --agent threat-model-maintainer \
        launch threat-modeler PMR-120
    if [[ ! -e $bootstrap_capture ]]; then
        pass "refused tasking-bootstrap launch did not start Copilot"
    else
        fail "refused tasking-bootstrap launch started Copilot"
    fi
    expect_combined "a second global reservation is refused" \
        "global maintenance reservation is busy" \
        env PM_OWNER_SESSION_SCRATCH="$owner_session_scratch" bash "$maint" hold -- true
else
    fail "maintenance-reservation did not reach its command"
fi
expect_holder_success "maintenance-reservation holder completes" "$maint_pid"
rm -f -- "$copilot_ready"
env PM_TASKING_ROOT="$tasking_pm" PM_TASKING_WORKSPACE="$tasking_workspace" \
    PM_OWNER_SESSION_SCRATCH="$owner_session_scratch" \
    COPILOT_BIN="$copilot_stub" COPILOT_CAPTURE="$copilot_first_capture" \
    COPILOT_READY="$copilot_ready" COPILOT_SLEEP=2 \
    bash "$owner_session" launch direct-component PMR-001 >/dev/null 2>&1 &
owner_session_pid=$!
for _ in $(seq 1 20); do
    [[ -e $copilot_ready ]] && break
    sleep 0.1
done
if [[ -e $copilot_ready ]]; then
    expect_combined "global reservation is refused during an owner-session launch" \
        "global maintenance reservation is busy" \
        env PM_OWNER_SESSION_SCRATCH="$owner_session_scratch" bash "$maint" hold -- true
else
    fail "owner-session launch did not reach Copilot for the reservation test"
fi
expect_holder_success "owner-session holder completes" "$owner_session_pid"
mkdir -p "$sandbox/maint-symlink-scratch/global"
ln -s "$sandbox/nonexistent-lock" "$sandbox/maint-symlink-scratch/global/maintenance.lock"
expect_combined "maintenance-reservation rejects a symlinked lock" "symbolic link" \
    env PM_OWNER_SESSION_SCRATCH="$sandbox/maint-symlink-scratch" bash "$maint" hold -- true
expect_combined "owner-session launch rejects a symlinked global lock" "symbolic link" \
    env PM_TASKING_ROOT="$tasking_pm" PM_TASKING_WORKSPACE="$tasking_workspace" \
    PM_OWNER_SESSION_SCRATCH="$sandbox/maint-symlink-scratch" \
    COPILOT_BIN="$copilot_stub" COPILOT_CAPTURE="$copilot_capture" \
    bash "$owner_session" launch direct-component PMR-001
expect_exit "global reservation succeeds after owner sessions exit" 0 \
    env PM_OWNER_SESSION_SCRATCH="$owner_session_scratch" bash "$maint" hold -- true

printf 'dirty\n' >"$tasking_workspace/direct-component/untracked.txt"
expect_exit "owner-session rejects a dirty component" 1 \
    env PM_TASKING_ROOT="$tasking_pm" PM_TASKING_WORKSPACE="$tasking_workspace" \
    PM_OWNER_SESSION_SCRATCH="$owner_session_scratch" \
    bash "$owner_session" prepare direct-component PMR-001
rm -f -- "$tasking_workspace/direct-component/untracked.txt"

printf 'dirty\n' >"$tasking_workspace/threat-modeler/untracked.txt"
expect_exit "tasking bootstrap rejects a dirty component" 1 \
    env PM_TASKING_ROOT="$tasking_pm" PM_TASKING_WORKSPACE="$tasking_workspace" \
    PM_OWNER_SESSION_SCRATCH="$owner_bootstrap_scratch" \
    bash "$owner_session" --tasking-bootstrap --agent threat-model-maintainer \
    prepare threat-modeler PMR-120
rm -f -- "$tasking_workspace/threat-modeler/untracked.txt"

sed -i '/^| PMR-120 |/ s/| open | P2 | Not applicable |/| closed | - | 2000-01-02 |/' \
    "$tasking_pm/outbox/component-requests.md"
git -C "$tasking_pm" add outbox/component-requests.md
git -C "$tasking_pm" -c user.name=fixture -c user.email=fixture@example.invalid \
    -c commit.gpgsign=false commit -q -m "close bootstrap fixture request"
expect_exit "tasking bootstrap rejects stale tasking after closure commit" 1 \
    env PM_TASKING_ROOT="$tasking_pm" PM_TASKING_WORKSPACE="$tasking_workspace" \
    PM_OWNER_SESSION_SCRATCH="$owner_bootstrap_scratch" \
    bash "$owner_session" --tasking-bootstrap --agent threat-model-maintainer \
    prepare threat-modeler PMR-120
expect_exit "tasking regenerates after bootstrap closure fixture" 0 \
    env PM_TASKING_ROOT="$tasking_pm" PM_TASKING_WORKSPACE="$tasking_workspace" \
    bash "$tasking" generate
expect_exit "tasking bootstrap remains unavailable after selected request closure" 1 \
    env PM_TASKING_ROOT="$tasking_pm" PM_TASKING_WORKSPACE="$tasking_workspace" \
    PM_OWNER_SESSION_SCRATCH="$owner_bootstrap_postpacket_scratch" \
    bash "$owner_session" --tasking-bootstrap --agent threat-model-maintainer \
    prepare threat-modeler PMR-120
postpacket_packets=("$owner_bootstrap_postpacket_scratch"/*.md)
if [[ ! -e ${postpacket_packets[0]} ]]; then
    pass "closed bootstrap binding creates no owner packet"
else
    fail "closed bootstrap binding retained an owner packet"
fi
postpacket_logs=("$owner_bootstrap_postpacket_scratch"/preflight/*.log)
if ((${#postpacket_logs[@]} == 1)); then
    mapfile -t postpacket_lines <"${postpacket_logs[0]}"
    if ((${#postpacket_lines[@]} == 10)) &&
        [[ ${postpacket_lines[0]} == schema=OWNER_SESSION_PREFLIGHT_V1 &&
           ${postpacket_lines[1]} =~ ^timestamp=[0-9]{8}T[0-9]{6}Z$ &&
           ${postpacket_lines[2]} == mode=prepare &&
           ${postpacket_lines[3]} == component=threat-modeler &&
           ${postpacket_lines[4]} == agent=threat-model-maintainer &&
           ${postpacket_lines[5]} == requests=PMR-120 &&
           ${postpacket_lines[6]} == tasking_bootstrap=yes &&
           ${postpacket_lines[7]} == stage=bootstrap-review-binding &&
           ${postpacket_lines[8]} == result=error &&
           ${postpacket_lines[9]} == reason=preflight-failed ]]; then
        pass "closed bootstrap binding log persists exact state"
    else
        fail "closed bootstrap binding failure log differs"
    fi
else
    fail "closed bootstrap binding did not retain one preflight log"
fi

expect_exit "owner-recovery rejects missing arguments" 2 \
    env PM_TASKING_ROOT="$tasking_pm" PM_TASKING_WORKSPACE="$tasking_workspace" \
    bash "$owner_recovery" prepare recovery-component
expect_exit "owner-recovery rejects an unknown mode" 2 \
    env PM_TASKING_ROOT="$tasking_pm" PM_TASKING_WORKSPACE="$tasking_workspace" \
    bash "$owner_recovery" bogus recovery-component PMR-008
expect_exit "owner-recovery prepares the exact dirty state" 0 \
    env PM_TASKING_ROOT="$tasking_pm" PM_TASKING_WORKSPACE="$tasking_workspace" \
    PM_OWNER_RECOVERY_SCRATCH="$owner_recovery_scratch" \
    PM_OWNER_SESSION_SCRATCH="$owner_session_scratch" \
    bash "$owner_recovery" prepare recovery-component PMR-008
recovery_packets=("$owner_recovery_scratch"/*.md)
if ((${#recovery_packets[@]} == 1)); then
    pass "owner-recovery writes one private packet"
    recovery_packet=${recovery_packets[0]}
    require_text "$recovery_packet" '# Human-started dirty owner recovery packet v1'
    require_text "$recovery_packet" '**Recovery request:** `PMR-008`'
    require_text "$recovery_packet" '**Expected tracked diff SHA-256:**'
    require_text "$recovery_packet" ' M work.txt'
    require_text "$recovery_packet" 'Recover the exact dirty work.'
else
    fail "owner-recovery did not write exactly one private packet"
fi
expect_exit "owner-recovery launches Copilot with the recovery packet" 0 \
    env PM_TASKING_ROOT="$tasking_pm" PM_TASKING_WORKSPACE="$tasking_workspace" \
    PM_OWNER_RECOVERY_SCRATCH="$owner_recovery_scratch" \
    PM_OWNER_SESSION_SCRATCH="$owner_session_scratch" \
    COPILOT_BIN="$copilot_stub" COPILOT_CAPTURE="$copilot_capture" \
    bash "$owner_recovery" launch recovery-component PMR-008
require_text "$copilot_capture" '--no-auto-update'
require_text "$copilot_capture" '--yolo'
require_text "$copilot_capture" "$recovery_component"
require_text "$copilot_capture" 'Read the complete owner-recovery packet at '
require_pinned_launch "$copilot_capture" "owner-recovery launch"
recovery_logs=("$owner_recovery_scratch"/*.log)
recovery_transcripts=("$owner_recovery_scratch"/*.typescript)
if ((${#recovery_logs[@]} == 1 && ${#recovery_transcripts[@]} == 1)); then
    pass "owner-recovery retains one state log and transcript"
    require_text "${recovery_logs[0]}" 'copilot-exit: 0'
    require_text "${recovery_logs[0]}" 'post-status:'
else
    fail "owner-recovery did not retain exactly one log and transcript"
fi
rm -f -- "$copilot_ready"
recovery_first_capture=$sandbox/recovery-first-argv.txt
env PM_TASKING_ROOT="$tasking_pm" PM_TASKING_WORKSPACE="$tasking_workspace" \
    PM_OWNER_RECOVERY_SCRATCH="$owner_recovery_scratch" \
    PM_OWNER_SESSION_SCRATCH="$owner_session_scratch" \
    COPILOT_BIN="$copilot_stub" COPILOT_CAPTURE="$recovery_first_capture" \
    COPILOT_READY="$copilot_ready" COPILOT_SLEEP=2 \
    bash "$owner_recovery" launch recovery-component PMR-008 >/dev/null 2>&1 &
recovery_pid=$!
for _ in $(seq 1 20); do
    [[ -e $copilot_ready ]] && break
    sleep 0.1
done
if [[ -e $copilot_ready ]]; then
    pass "owner-recovery first writer holds the shared launcher lock"
    expect_combined "global reservation is refused during an owner-recovery launch" \
        "global maintenance reservation is busy" \
        env PM_OWNER_SESSION_SCRATCH="$owner_session_scratch" bash "$maint" hold -- true
    expect_exit "owner-recovery rejects a concurrent recovery writer" 1 \
        env PM_TASKING_ROOT="$tasking_pm" PM_TASKING_WORKSPACE="$tasking_workspace" \
        PM_OWNER_RECOVERY_SCRATCH="$owner_recovery_scratch" \
        PM_OWNER_SESSION_SCRATCH="$owner_session_scratch" \
        COPILOT_BIN="$copilot_stub" COPILOT_CAPTURE="$copilot_capture" \
        bash "$owner_recovery" launch recovery-component PMR-008
else
    fail "owner-recovery first writer did not reach Copilot"
fi
wait "$recovery_pid"
if (($? == 0)); then
    pass "owner-recovery releases the shared writer lock on exit"
else
    fail "owner-recovery first writer failed"
fi
maint_ready=$sandbox/maintenance-recovery-ready
env PM_OWNER_SESSION_SCRATCH="$owner_session_scratch" bash "$maint" hold -- \
    sh -c ': >"$1"; sleep 3' sh "$maint_ready" >/dev/null 2>&1 &
maint_pid=$!
for _ in $(seq 1 20); do
    [[ -e $maint_ready ]] && break
    sleep 0.1
done
if [[ -e $maint_ready ]]; then
    expect_combined "owner-recovery launch is refused during the global reservation" \
        "global maintenance reservation is held" \
        env PM_TASKING_ROOT="$tasking_pm" PM_TASKING_WORKSPACE="$tasking_workspace" \
        PM_OWNER_RECOVERY_SCRATCH="$owner_recovery_scratch" \
        PM_OWNER_SESSION_SCRATCH="$owner_session_scratch" \
        COPILOT_BIN="$copilot_stub" COPILOT_CAPTURE="$copilot_capture" \
        bash "$owner_recovery" launch recovery-component PMR-008
else
    fail "maintenance-reservation did not reach its command for the recovery test"
fi
expect_holder_success "maintenance-reservation recovery-test holder completes" "$maint_pid"
printf 'unexpected\n' >>"$recovery_component/work.txt"
expect_exit "owner-recovery rejects changed dirty state" 1 \
    env PM_TASKING_ROOT="$tasking_pm" PM_TASKING_WORKSPACE="$tasking_workspace" \
    PM_OWNER_RECOVERY_SCRATCH="$owner_recovery_scratch" \
    bash "$owner_recovery" prepare recovery-component PMR-008
printf 'base\ndirty\n' >"$recovery_component/work.txt"
sed -i $'s/prior-session\tclosed/prior-session\tunknown/' \
    "$tasking_pm/outbox/owner-recovery/PMR-008.tsv"
expect_exit "owner-recovery rejects a prior session not recorded closed" 1 \
    env PM_TASKING_ROOT="$tasking_pm" PM_TASKING_WORKSPACE="$tasking_workspace" \
    PM_OWNER_RECOVERY_SCRATCH="$owner_recovery_scratch" \
    bash "$owner_recovery" prepare recovery-component PMR-008
git -C "$tasking_pm" checkout -q -- outbox/owner-recovery/PMR-008.tsv
printf 'status\t?? untracked.txt\n' >>"$tasking_pm/outbox/owner-recovery/PMR-008.tsv"
expect_exit "owner-recovery rejects an untracked recovery specification" 1 \
    env PM_TASKING_ROOT="$tasking_pm" PM_TASKING_WORKSPACE="$tasking_workspace" \
    PM_OWNER_RECOVERY_SCRATCH="$owner_recovery_scratch" \
    bash "$owner_recovery" prepare recovery-component PMR-008
git -C "$tasking_pm" checkout -q -- outbox/owner-recovery/PMR-008.tsv
git -C "$recovery_component" checkout -q -- work.txt
expect_exit "owner-recovery rejects a clean component" 1 \
    env PM_TASKING_ROOT="$tasking_pm" PM_TASKING_WORKSPACE="$tasking_workspace" \
    PM_OWNER_RECOVERY_SCRATCH="$owner_recovery_scratch" \
    bash "$owner_recovery" prepare recovery-component PMR-008
printf 'dirty\n' >>"$recovery_component/work.txt"
cat >>"$tasking_pm/outbox/component-requests.md" <<'EOF'
| PMR-009 | 2000-01-01 | recovery-component | Do another recovery task. | Additional recovery fixture basis. | open | P2 | Not applicable | Additional visible recovery row. |
EOF
git -C "$tasking_pm" add outbox/component-requests.md
git -C "$tasking_pm" -c user.name=fixture -c user.email=fixture@example.invalid \
    -c commit.gpgsign=false commit -qm "multiple recovery task fixture"
env PM_TASKING_ROOT="$tasking_pm" PM_TASKING_WORKSPACE="$tasking_workspace" \
    bash "$tasking" generate >/dev/null
expect_exit "owner-recovery rejects multiple visible requests" 1 \
    env PM_TASKING_ROOT="$tasking_pm" PM_TASKING_WORKSPACE="$tasking_workspace" \
    PM_OWNER_RECOVERY_SCRATCH="$owner_recovery_scratch" \
    bash "$owner_recovery" prepare recovery-component PMR-008

rm -f -- "$tasking_pm/outbox/tasking/symlink-component.md"
expect_exit "project-tasking dispatch rejects a missing component view" 1 \
    env PM_TASKING_ROOT="$tasking_pm" PM_TASKING_WORKSPACE="$tasking_workspace" \
    bash "$tasking" dispatch symlink-component PMR-002
expect_exit "project-tasking check rejects a missing component view" 1 \
    env PM_TASKING_ROOT="$tasking_pm" PM_TASKING_WORKSPACE="$tasking_workspace" \
    bash "$tasking" check
expect_exit "project-tasking restores a complete view set" 0 \
    env PM_TASKING_ROOT="$tasking_pm" PM_TASKING_WORKSPACE="$tasking_workspace" \
    bash "$tasking" generate
printf '\n' >>"$tasking_pm/outbox/component-requests.md"
expect_exit "project-tasking dispatch rejects a dirty request table" 1 \
    env PM_TASKING_ROOT="$tasking_pm" PM_TASKING_WORKSPACE="$tasking_workspace" \
    bash "$tasking" dispatch direct-component PMR-001
expect_exit "project-tasking rejects a dirty request table" 1 \
    env PM_TASKING_ROOT="$tasking_pm" PM_TASKING_WORKSPACE="$tasking_workspace" \
    bash "$tasking" resolve direct-component
git -C "$tasking_pm" add outbox/component-requests.md
expect_exit "project-tasking dispatch rejects a staged request table" 1 \
    env PM_TASKING_ROOT="$tasking_pm" PM_TASKING_WORKSPACE="$tasking_workspace" \
    bash "$tasking" dispatch direct-component PMR-001
git -C "$tasking_pm" reset -q HEAD -- outbox/component-requests.md
git -C "$tasking_pm" checkout -q -- outbox/component-requests.md
git -C "$tasking_pm" -c user.name=fixture -c user.email=fixture@example.invalid \
    -c commit.gpgsign=false commit -q --allow-empty -m "advance fixture"
expect_exit "project-tasking dispatch rejects a stale PM commit" 1 \
    env PM_TASKING_ROOT="$tasking_pm" PM_TASKING_WORKSPACE="$tasking_workspace" \
    bash "$tasking" dispatch direct-component PMR-001
expect_exit "project-tasking rejects a stale PM commit" 1 \
    env PM_TASKING_ROOT="$tasking_pm" PM_TASKING_WORKSPACE="$tasking_workspace" \
    bash "$tasking" check
expect_exit "project-tasking regenerates after a PM commit" 0 \
    env PM_TASKING_ROOT="$tasking_pm" PM_TASKING_WORKSPACE="$tasking_workspace" \
    bash "$tasking" generate
expect_exit "project-tasking check accepts regenerated views" 0 \
    env PM_TASKING_ROOT="$tasking_pm" PM_TASKING_WORKSPACE="$tasking_workspace" \
    bash "$tasking" check

sed -i -E '/Source request blob:/ s/`[0-9a-f]{40}`/`0000000000000000000000000000000000000000`/' \
    "$tasking_pm/outbox/tasking/direct-component.md"
expect_exit "project-tasking dispatch rejects incorrect view metadata" 1 \
    env PM_TASKING_ROOT="$tasking_pm" PM_TASKING_WORKSPACE="$tasking_workspace" \
    bash "$tasking" dispatch direct-component PMR-001
expect_exit "project-tasking restores view metadata after regeneration" 0 \
    env PM_TASKING_ROOT="$tasking_pm" PM_TASKING_WORKSPACE="$tasking_workspace" \
    bash "$tasking" generate

printf '%s\n' \
    '| PMR-001 | 2000-01-01 | direct-component | Duplicate task. | Duplicate basis. | open | P2 | Not applicable | Duplicate note. |' \
    >>"$tasking_pm/outbox/component-requests.md"
git -C "$tasking_pm" add outbox/component-requests.md
git -C "$tasking_pm" -c user.name=fixture -c user.email=fixture@example.invalid \
    -c commit.gpgsign=false commit -qm "duplicate tasking fixture"
expect_exit "project-tasking regenerates a duplicate request fixture" 0 \
    env PM_TASKING_ROOT="$tasking_pm" PM_TASKING_WORKSPACE="$tasking_workspace" \
    bash "$tasking" generate
expect_exit "project-tasking dispatch rejects a duplicate request ID" 1 \
    env PM_TASKING_ROOT="$tasking_pm" PM_TASKING_WORKSPACE="$tasking_workspace" \
    bash "$tasking" dispatch direct-component PMR-001
sed -i '$d' "$tasking_pm/outbox/component-requests.md"
printf '%s\n' \
    '| PMR-005 | 2000-01-01 | direct-component | Missing basis task. |  | open | P2 | Not applicable | Missing basis note. |' \
    >>"$tasking_pm/outbox/component-requests.md"
git -C "$tasking_pm" add outbox/component-requests.md
git -C "$tasking_pm" -c user.name=fixture -c user.email=fixture@example.invalid \
    -c commit.gpgsign=false commit -qm "malformed tasking fixture"
expect_exit "project-tasking regenerates a malformed request fixture" 0 \
    env PM_TASKING_ROOT="$tasking_pm" PM_TASKING_WORKSPACE="$tasking_workspace" \
    bash "$tasking" generate
expect_exit "project-tasking dispatch rejects a missing evidence basis" 1 \
    env PM_TASKING_ROOT="$tasking_pm" PM_TASKING_WORKSPACE="$tasking_workspace" \
    bash "$tasking" dispatch direct-component PMR-005

# --- new-record.sh -------------------------------------------------------------------

record_sandbox=$sandbox/records
mkdir -p "$record_sandbox/records/decisions"
cp -R "$repository_root/scripts" "$repository_root/templates" "$record_sandbox/"
today=$(date -u +%Y%m%d)
expect_exit "new-record rejects an unsupported kind" 1 \
    bash "$record_sandbox/scripts/new-record.sh" note some-slug
expect_exit "new-record rejects a malformed slug" 1 \
    bash "$record_sandbox/scripts/new-record.sh" decision Bad_Slug
expect_exit "new-record rejects a long slug" 1 \
    bash "$record_sandbox/scripts/new-record.sh" decision \
    "$(printf 'a%.0s' $(seq 1 49))"
expect_output "new-record creates the first record of the day" \
    "records/decisions/PMD-$today-001-first-slug.md" \
    bash "$record_sandbox/scripts/new-record.sh" decision first-slug
expect_output "new-record allocates the next sequence" \
    "records/decisions/PMD-$today-002-second-slug.md" \
    bash "$record_sandbox/scripts/new-record.sh" decision second-slug --title 'Second & last | title'
if [[ -f $record_sandbox/records/decisions/PMD-$today-002-second-slug.md ]]; then
    require_text "$record_sandbox/records/decisions/PMD-$today-002-second-slug.md" \
        "**Record ID:** \`PMD-$today-002\`"
    require_text "$record_sandbox/records/decisions/PMD-$today-002-second-slug.md" \
        '# Second & last | title'
    refute_pattern "$record_sandbox/records/decisions/PMD-$today-002-second-slug.md" '@@'
fi

# --- publication gate (PMD-20261108-001) --------------------------------------
# Synthetic entries only: no real denylist entry appears in this repository.
# Every Git command below runs with a sandbox HOME and GIT_CONFIG_GLOBAL, so
# the real user configuration is never read or written.

gate=$repository_root/scripts/publication-gate.py
gate_hook=$repository_root/scripts/publication-gate-hook.sh
gate_setup=$repository_root/scripts/publication-gate-setup.sh
gate_skill=$repository_root/user-assets/skills/beryllium-publication-gate/SKILL.md
for f in "$gate" "$gate_hook" "$gate_setup" "$gate_skill"; do
    require_file "$f"
done
for f in "$gate" "$gate_hook" "$gate_setup"; do
    require_executable "$f"
done
require_text "$gate" 'This program holds no denylisted term.'
require_text "$gate_setup" 'HUMAN-RUN installer/checker for the Beryllium publication gate'
require_pattern "$gate_skill" '^name: beryllium-publication-gate$'
require_text "$gate_skill" 'check publication gate'
require_text "$gate_skill" 'Call a non-public model `unlisted`, and say nothing else about it'
require_text "$gate_skill" '`git push --no-verify`'
require_text "$repository_root/scripts/owner-actions.sh" \
    'publication_gate "$dir" "$remote" "$branch" "$id"'
require_text "$repository_root/scripts/project-tasking.sh" '^P[0-4]$'
for f in "$repository_root/.github/copilot-instructions.md" \
    "$repository_root/.github/agents/project-manager.agent.md" \
    "$repository_root/.github/skills/beryllium-project-management/SKILL.md" \
    "$repository_root/AGENT-INTERFACE.md" "$repository_root/README.md"; do
    require_text "$f" 'PMD-20261108-001'
    require_text "$f" 'scripts/publication-gate-setup.sh'
done
require_text "$repository_root/AGENT-ROSTER.md" 'check publication gate'
require_text "$repository_root/REHYDRATE.md" 'publication-gate-setup.sh install'

expect_exit "publication gate self-test passes" 0 \
    env HOME="$sandbox/gate-self" XDG_CONFIG_HOME="$sandbox/gate-self/.config" \
    python3 -I -B "$gate" self-test
expect_exit "publication gate rejects an unknown mode" 2 \
    python3 -I -B "$gate" bogus

gate_dir=$sandbox/gate
mkdir -p "$gate_dir/tree/docs"
printf 'abc\n' >"$gate_dir/short"
printf '# comment only\n' >"$gate_dir/empty"
printf 'caf\303\251-entry\n' >"$gate_dir/non-ascii"
printf '# synthetic\nblorptangle\n' >"$gate_dir/denylist"
chmod 0600 "$gate_dir/short" "$gate_dir/empty" "$gate_dir/non-ascii" "$gate_dir/denylist"
expect_exit "gate rejects an entry with fewer than four letters or digits" 2 \
    python3 -I -B "$gate" validate-denylist --denylist "$gate_dir/short"
expect_exit "gate rejects a denylist without entries" 2 \
    python3 -I -B "$gate" validate-denylist --denylist "$gate_dir/empty"
expect_exit "gate rejects a non-ASCII entry" 2 \
    python3 -I -B "$gate" validate-denylist --denylist "$gate_dir/non-ascii"
expect_exit "gate fails closed without an installed denylist" 2 \
    env HOME="$gate_dir/no-home" XDG_CONFIG_HOME="$gate_dir/no-home/.config" \
    python3 -I -B "$gate" scan-tree "$gate_dir/short"
gate_octal=$(python3 -c 'print("".join("\\%03o" % ord(c) for c in "blorptangle"))')
printf 'ordinary\n' >"$gate_dir/tree/docs/notes-blorptangle.md"
printf "x=\$(printf '%s')\n" "$gate_octal" >"$gate_dir/tree/encoded.sh"
printf 'clean text\n' >"$gate_dir/tree/clean.txt"
gate_tree_output=$(python3 -I -B "$gate" scan-tree --denylist "$gate_dir/denylist" \
    "$gate_dir/tree" 2>&1)
gate_tree_status=$?
if ((gate_tree_status == 1)); then
    pass "gate scan-tree blocks an encoded entry and a carrying file name (exit 1)"
else
    fail "gate scan-tree expected exit 1, got $gate_tree_status"
fi
if grep -q 'octal-escape' <<<"$gate_tree_output" &&
    grep -q 'name withheld' <<<"$gate_tree_output"; then
    pass "gate scan-tree names the variant and withholds the carrying name"
else
    fail "gate scan-tree output lacks the variant or the withheld name"
fi
if grep -qi 'blorp' <<<"$gate_tree_output" ||
    grep -Fq -- "$gate_octal" <<<"$gate_tree_output"; then
    fail "gate output printed matched text or a carrying name"
else
    pass "gate output never prints matched text or a carrying name"
fi
expect_exit "gate scan-tree passes clean files" 0 \
    python3 -I -B "$gate" scan-tree --denylist "$gate_dir/denylist" "$gate_dir/tree/clean.txt"

gate_ws=$sandbox/gate-ws
gate_home=$gate_ws/home
gate_base=$gate_home/.config/beryllium/publication-gate
gate_env=(env HOME="$gate_home" XDG_CONFIG_HOME="$gate_home/.config"
    COPILOT_HOME="$gate_home/.copilot" GIT_CONFIG_GLOBAL="$gate_home/.gitconfig"
    GIT_CONFIG_NOSYSTEM=1 GIT_AUTHOR_NAME=Fixture
    GIT_AUTHOR_EMAIL=fixture@example.invalid GIT_COMMITTER_NAME=Fixture
    GIT_COMMITTER_EMAIL=fixture@example.invalid)
gate_pm=$gate_ws/parent/project-manager
mkdir -p "$gate_home" "$gate_pm/scripts" \
    "$gate_pm/user-assets/skills/beryllium-publication-gate" \
    "$gate_ws/parent/.publication-gate"
cp "$gate" "$gate_hook" "$gate_setup" "$gate_pm/scripts/"
cp "$gate_skill" "$gate_pm/user-assets/skills/beryllium-publication-gate/"
printf '# synthetic\nblorptangle\n' >"$gate_ws/parent/.publication-gate/denylist"
printf 'fixture\n' >"$gate_ws/parent/SOT.md"
"${gate_env[@]}" git -C "$gate_ws/parent" init -q -b main
"${gate_env[@]}" git -C "$gate_ws/parent" add SOT.md .publication-gate
"${gate_env[@]}" git -C "$gate_ws/parent" -c commit.gpgsign=false commit -q -m fixture
gate_sandbox_setup=$gate_pm/scripts/publication-gate-setup.sh
expect_exit "gate check fails before a sandbox install" 1 \
    "${gate_env[@]}" bash "$gate_sandbox_setup" check
expect_exit "gate installs into a sandbox HOME and passes its check" 0 \
    "${gate_env[@]}" bash "$gate_sandbox_setup" install
if compgen -G "$gate_pm/scratch/publication-gate-setup/publication-gate-setup-install-*.log" \
    >/dev/null; then
    pass "gate setup writes a timestamped log under the Project Manager scratch directory"
else
    fail "gate setup did not write its log under the Project Manager scratch directory"
fi
if [[ $(stat -c '%a' "$gate_base/denylist" 2>/dev/null) == 600 ]]; then
    pass "installed denylist has mode 0600"
else
    fail "installed denylist is absent or not mode 0600"
fi
if [[ $(grep -c '^\[includeIf ' "$gate_home/.gitconfig" 2>/dev/null) -ge 7 ]]; then
    pass "gate install adds the scoped includeIf entries to the sandbox global config"
else
    fail "gate install did not add the scoped includeIf entries"
fi
gate_comp=$gate_ws/parent/component
"${gate_env[@]}" git init -q -b main "$gate_comp"
"${gate_env[@]}" git init -q --bare "$gate_ws/public.git"
"${gate_env[@]}" git init -q --bare "$gate_ws/private.git"
"${gate_env[@]}" git -C "$gate_comp" remote add origin "$gate_ws/public.git"
"${gate_env[@]}" git -C "$gate_comp" remote add private "$gate_ws/private.git"
if [[ $("${gate_env[@]}" git -C "$gate_comp" config --get core.hooksPath) == \
    "$gate_base/hooks" ]]; then
    pass "a repository under the workspace root resolves core.hooksPath to the gate"
else
    fail "a repository under the workspace root does not resolve core.hooksPath to the gate"
fi
printf '#!/bin/sh\ntouch "%s/chained-pre-commit-ran"\n' "$gate_ws" \
    >"$gate_comp/.git/hooks/pre-commit"
chmod 0755 "$gate_comp/.git/hooks/pre-commit"
printf 'hello\n' >"$gate_comp/clean.txt"
"${gate_env[@]}" git -C "$gate_comp" add clean.txt
"${gate_env[@]}" git -C "$gate_comp" -c commit.gpgsign=false commit -q -m clean
if [[ -f $gate_ws/chained-pre-commit-ran ]]; then
    pass "the dispatcher chains the repository's own pre-commit hook"
else
    fail "the dispatcher did not chain the repository's own pre-commit hook"
fi
rm -f -- "$gate_comp/.git/hooks/pre-commit"
expect_exit "gate passes a clean push to a public remote" 0 \
    "${gate_env[@]}" BERYLLIUM_PUBLICATION_GATE_TREAT_AS_PUBLIC="$gate_ws/public.git" \
    git -C "$gate_comp" push -q origin main
printf "x=\$(printf '%s')\n" "$gate_octal" >"$gate_comp/encoded.sh"
"${gate_env[@]}" git -C "$gate_comp" add encoded.sh
"${gate_env[@]}" git -C "$gate_comp" -c commit.gpgsign=false commit -q -m 'add helper'
gate_push_output=$("${gate_env[@]}" \
    BERYLLIUM_PUBLICATION_GATE_TREAT_AS_PUBLIC="$gate_ws/public.git" \
    git -C "$gate_comp" push origin main 2>&1)
gate_push_status=$?
if ((gate_push_status != 0)) && grep -q 'BLOCKED' <<<"$gate_push_output"; then
    pass "gate refuses a public push that carries an encoded entry"
else
    fail "gate did not refuse a public push that carries an encoded entry (exit $gate_push_status)"
fi
if grep -qi 'blorp' <<<"$gate_push_output"; then
    fail "gate pre-push output printed matched text"
else
    pass "gate pre-push output never prints matched text"
fi
expect_exit "gate leaves a private push unscanned" 0 \
    "${gate_env[@]}" git -C "$gate_comp" push -q private main
expect_exit "gate audit --remote passes the clean live view of a public remote" 0 \
    "${gate_env[@]}" BERYLLIUM_PUBLICATION_GATE_TREAT_AS_PUBLIC="$gate_ws/public.git" \
    python3 -I -B "$gate" audit --repo "$gate_comp" --remote origin
expect_exit "gate audit --remote passes a remote that is not public" 0 \
    "${gate_env[@]}" python3 -I -B "$gate" audit --repo "$gate_comp" --remote private
"${gate_env[@]}" git --git-dir="$gate_ws/public.git" fetch -q "$gate_comp" main:main
gate_live_output=$("${gate_env[@]}" \
    BERYLLIUM_PUBLICATION_GATE_TREAT_AS_PUBLIC="$gate_ws/public.git" \
    python3 -I -B "$gate" audit --repo "$gate_comp" --remote origin 2>&1)
gate_live_status=$?
if ((gate_live_status == 1)) && grep -q 'BLOCKED' <<<"$gate_live_output" &&
    ! grep -qi 'blorp' <<<"$gate_live_output"; then
    pass "gate audit --remote blocks an already-public entry without printing it"
else
    fail "gate audit --remote did not block an already-public entry cleanly (exit $gate_live_status)"
fi
"${gate_env[@]}" git init -q -b main "$gate_ws/elsewhere"
printf 'elsewhere\n' >"$gate_ws/elsewhere/other.txt"
"${gate_env[@]}" git -C "$gate_ws/elsewhere" add other.txt
"${gate_env[@]}" git -C "$gate_ws/elsewhere" -c commit.gpgsign=false commit -q -m other
"${gate_env[@]}" git init -q --bare "$gate_ws/public2.git"
"${gate_env[@]}" git -C "$gate_ws/elsewhere" push -q "$gate_ws/public2.git" main
"${gate_env[@]}" git -C "$gate_comp" remote add other "$gate_ws/public2.git"
expect_exit "gate audit --remote fails closed when a live tip is not present locally" 2 \
    "${gate_env[@]}" BERYLLIUM_PUBLICATION_GATE_TREAT_AS_PUBLIC="$gate_ws/public2.git" \
    python3 -I -B "$gate" audit --repo "$gate_comp" --remote other
expect_exit "gate audit --remote refuses explicit refs" 2 \
    "${gate_env[@]}" python3 -I -B "$gate" audit --repo "$gate_comp" --remote origin main
"${gate_env[@]}" git -C "$gate_comp" remote add contained "$gate_ws/contained.git"
"${gate_env[@]}" git -C "$gate_comp" branch clean-base HEAD~1
gate_contained_output=$("${gate_env[@]}" \
    BERYLLIUM_PUBLICATION_GATE_TREAT_AS_PUBLIC="$gate_ws/contained.git" \
    python3 -I -B "$gate" check --repo "$gate_comp" --remote contained 2>&1)
gate_contained_status=$?
if ((gate_contained_status == 1)) && grep -q 'scanning the push as public' <<<"$gate_contained_output" &&
    ! grep -qi 'blorp' <<<"$gate_contained_output"; then
    pass "gate scans a public remote it cannot read anonymously, as if public, and blocks an entry"
else
    fail "gate did not scan an unreadable public remote as public (exit $gate_contained_status)"
fi
expect_exit "gate passes a clean push to a public remote it cannot read anonymously" 0 \
    "${gate_env[@]}" BERYLLIUM_PUBLICATION_GATE_TREAT_AS_PUBLIC="$gate_ws/contained.git" \
    python3 -I -B "$gate" check --repo "$gate_comp" --remote contained refs/heads/clean-base
expect_exit "gate audit --remote refuses a public remote it cannot read anonymously" 2 \
    "${gate_env[@]}" BERYLLIUM_PUBLICATION_GATE_TREAT_AS_PUBLIC="$gate_ws/contained.git" \
    python3 -I -B "$gate" audit --repo "$gate_comp" --remote contained
"${gate_env[@]}" git -C "$gate_comp" config core.hooksPath /dev/null
expect_exit "gate check fails on a repository-local core.hooksPath override" 1 \
    "${gate_env[@]}" bash "$gate_sandbox_setup" check
"${gate_env[@]}" git -C "$gate_comp" config --unset core.hooksPath
printf '#!/bin/sh\nexit 0\n' >"$gate_comp/.git/hooks/reference-transaction"
chmod 0755 "$gate_comp/.git/hooks/reference-transaction"
expect_exit "gate check fails when a repository relies on an unchained hook" 1 \
    "${gate_env[@]}" bash "$gate_sandbox_setup" check
rm -f -- "$gate_comp/.git/hooks/reference-transaction"
expect_exit "gate check passes again after the override and hook are removed" 0 \
    "${gate_env[@]}" bash "$gate_sandbox_setup" check
expect_exit "gate uninstalls from the sandbox HOME" 0 \
    "${gate_env[@]}" bash "$gate_sandbox_setup" uninstall
if [[ ! -e $gate_base && $(grep -c '^\[includeIf ' "$gate_home/.gitconfig" 2>/dev/null) == 0 ]] &&
    [[ -z $("${gate_env[@]}" git -C "$gate_comp" config --get core.hooksPath) ]]; then
    pass "gate uninstall removes the managed directory and every includeIf entry"
else
    fail "gate uninstall left the managed directory or an includeIf entry"
fi

# --- validate-pm.sh ------------------------------------------------------------------

validate=$repository_root/scripts/validate-pm.sh
expect_exit "validate-pm passes on the valid fixture" 0 bash "$validate" --no-parent "$valid_pm"
expect_exit "validate-pm passes on this repository without parent checks" 0 \
    bash "$validate" --no-parent
expect_exit "validate-pm rejects an unknown option" 2 bash "$validate" --bogus

mutate() {
    # mutate <name> -> path of a fresh copy of the valid fixture
    local copy=$sandbox/mutant-$1
    rm -rf -- "$copy"
    cp -R "$valid_pm" "$copy"
    printf '%s' "$copy"
}

copy=$(mutate handoff)
sed -i '/^## Pending coordination/d' "$copy/HANDOFF.md"
expect_exit "validate-pm fails when the handoff loses a required section" 1 \
    bash "$validate" --no-parent "$copy"

copy=$(mutate ledger-status)
sed -i 's/| pending | no |/| approved | no |/' "$copy/queue/LEDGER.md"
expect_exit "validate-pm fails on an invalid ledger status" 1 bash "$validate" --no-parent "$copy"

copy=$(mutate ledger-order)
sed -i 's/PML-0002/PML-0001/' "$copy/queue/LEDGER.md"
expect_exit "validate-pm fails when ledger identifiers repeat" 1 bash "$validate" --no-parent "$copy"

copy=$(mutate ledger-applied)
sed -i 's/| yes 2000-01-02 |/| yes |/' "$copy/queue/LEDGER.md"
expect_exit "validate-pm fails on a malformed applied value" 1 bash "$validate" --no-parent "$copy"

copy=$(mutate request-status)
sed -i 's/| closed | - | 2000-01-02 |/| done | - | 2000-01-02 |/' "$copy/outbox/component-requests.md"
expect_exit "validate-pm fails on an invalid request status" 1 bash "$validate" --no-parent "$copy"

copy=$(mutate request-priority)
sed -i 's/| open | P2 |/| open | P9 |/' "$copy/outbox/component-requests.md"
expect_exit "validate-pm fails on an invalid request priority" 1 bash "$validate" --no-parent "$copy"

copy=$(mutate request-priority-p0)
sed -i 's/| open | P2 |/| open | P0 |/' "$copy/outbox/component-requests.md"
expect_exit "validate-pm accepts a stop-the-line P0 request priority" 0 \
    bash "$validate" --no-parent "$copy"

copy=$(mutate denylist-copy)
mkdir -p "$copy/.publication-gate"
printf 'synthetic\n' >"$copy/.publication-gate/denylist"
expect_exit "validate-pm fails when a denylist-like file is in this public repository" 1 \
    bash "$validate" --no-parent "$copy"

copy=$(mutate bare-copilot-launch)
printf '\nStart a session with `cd fixture && copilot`.\n' >>"$copy/AGENT-ROSTER.md"
expect_exit "validate-pm fails on a Copilot launch without --model claude-opus-5.5" 1 \
    bash "$validate" --no-parent "$copy"

copy=$(mutate code-block-copilot-launch)
printf '\n```sh\ncopilot --yolo\n```\n' >>"$copy/AGENT-ROSTER.md"
expect_exit "validate-pm fails on an unpinned Copilot launch in a code block" 1 \
    bash "$validate" --no-parent "$copy"

copy=$(mutate model-only-copilot-launch)
printf '\nStart with `copilot --model claude-opus-5.5 --yolo`.\n' >>"$copy/AGENT-ROSTER.md"
expect_exit "validate-pm fails on a Copilot launch without the effort and context options" 1 \
    bash "$validate" --no-parent "$copy"

copy=$(mutate pinned-copilot-launch)
printf '\nStart a session with `cd fixture && copilot --model claude-opus-5.5 --reasoning-effort max --context long_context`.\n' \
    >>"$copy/AGENT-ROSTER.md"
expect_exit "validate-pm accepts a Copilot launch that names --model claude-opus-5.5" 0 \
    bash "$validate" --no-parent "$copy"

copy=$(mutate request-priority-closed)
sed -i 's/| closed | - | 2000-01-02 |/| closed | P1 | 2000-01-02 |/' "$copy/outbox/component-requests.md"
expect_exit "validate-pm fails when a closed request keeps a priority" 1 bash "$validate" --no-parent "$copy"

copy=$(mutate decision-placeholder)
sed -i 's/The fixture records a disposition./@@DISPOSITION@@/' \
    "$copy/records/decisions/PMD-20000101-001-fixture-decision.md"
expect_exit "validate-pm fails on a decision with template placeholders" 1 \
    bash "$validate" --no-parent "$copy"

copy=$(mutate decision-name)
mv "$copy/records/decisions/PMD-20000101-001-fixture-decision.md" \
    "$copy/records/decisions/PMD-2000-001-Fixture.md"
expect_exit "validate-pm fails on a misnamed decision record" 1 bash "$validate" --no-parent "$copy"

copy=$(mutate grant)
printf '\nThe agent approves publication of this fixture.\n' >>"$copy/AGENT-ROSTER.md"
expect_exit "validate-pm fails when an artifact grants a human gate" 1 \
    bash "$validate" --no-parent "$copy"

copy=$(mutate negated-grant)
printf '\nThe agent never approves publication; a responsible human does.\n' >>"$copy/AGENT-ROSTER.md"
expect_exit "validate-pm accepts a negated gate statement" 0 bash "$validate" --no-parent "$copy"

copy=$(mutate wrapped-negation)
printf '\nHelium is a review-and-test proof of concept and is not formally\nverified or hardware validated.\n' >>"$copy/AGENT-ROSTER.md"
expect_exit "validate-pm accepts a negation wrapped across lines" 0 \
    bash "$validate" --no-parent "$copy"

copy=$(mutate verified-claim)
printf '\nThe pathfinder is formally verified.\n' >>"$copy/AGENT-ROSTER.md"
expect_exit "validate-pm fails on an unqualified verification claim" 1 \
    bash "$validate" --no-parent "$copy"

copy=$(mutate absolute-path)
printf '\nSee /home/someone/private/notes.md for details.\n' >>"$copy/AGENT-ROSTER.md"
expect_exit "validate-pm fails on an absolute workstation path" 1 bash "$validate" --no-parent "$copy"

copy=$(mutate credential)
printf '\ntoken: ghp_%s\n' "$(printf 'A%.0s' $(seq 1 30))" >>"$copy/AGENT-ROSTER.md"
expect_exit "validate-pm fails on an apparent credential" 1 bash "$validate" --no-parent "$copy"

copy=$(mutate whitespace)
printf 'trailing   \n' >>"$copy/AGENT-ROSTER.md"
expect_exit "validate-pm fails on trailing whitespace" 1 bash "$validate" --no-parent "$copy"

copy=$(mutate no-cards)
rm -f "$copy"/components/*.md
expect_exit "validate-pm fails without a component card" 1 bash "$validate" --no-parent "$copy"

# The scaffold prompts that validate-pm.sh rejects must be the ones the
# template actually emits; keep the two in step.
template=$repository_root/templates/decision.md
require_pattern "$template" '^- `\.\./<component>/<path>` at `<commit>`: '
require_pattern "$template" '^State the coordination question'
require_pattern "$template" '^State the Project Manager disposition'
require_pattern "$template" '^- One specific next action, with the exact path or command\.$'

# A record scaffolded by new-record.sh must satisfy validate-pm once filled in.
copy=$(mutate scaffolded)
cp -R "$repository_root/scripts" "$copy/"
scaffolded=$(bash "$copy/scripts/new-record.sh" decision scaffolded-record 2>/dev/null)
if [[ -n $scaffolded && -f $copy/$scaffolded ]]; then
    expect_exit "validate-pm fails on an unfilled scaffold" 1 bash "$validate" --no-parent "$copy"
    sed -i -e 's/^- `..\/<component>\/<path>` at `<commit>`: what it establishes.$/- `..\/fixture-component\/HANDOFF.md` at `0000000`: fixture input./' \
        -e 's/^State the coordination question.*$/Fixture scope./' \
        -e 's/^State the Project Manager disposition in plain language.$/Fixture disposition./' \
        -e 's/^- One specific next action, with the exact path or command.$/- None./' \
        "$copy/$scaffolded"
    expect_exit "validate-pm passes on a filled scaffold" 0 bash "$validate" --no-parent "$copy"
else
    fail "new-record.sh did not scaffold a record in the sandbox"
fi

# --- owner-auto (PMD-20261127-001) --------------------------------------------

owner_auto=$repository_root/scripts/owner-auto.sh
require_file "$owner_auto"
require_executable "$owner_auto"
expect_exit "owner-auto.sh passes bash -n" 0 bash -n "$owner_auto"
expect_exit "owner-auto contract tests pass" 0 \
    bash "$repository_root/tests/validate-owner-auto.sh"

printf '\n%d passed, %d failed\n' "$pass_count" "$fail_count"
((fail_count == 0))
