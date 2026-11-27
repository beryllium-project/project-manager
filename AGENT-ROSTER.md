# Agent roster

How every Beryllium project agent is invoked, what it consumes and produces,
where it may write, and how it is validated. The Project Manager orchestrates
by starting unattended ordinary owner sessions itself with
`scripts/owner-auto.sh run` (`PMD-20261127-001`) and reading each agent's
outputs; it hands the human these exact invocations only for Beryllium, for
OS-security without the human's yes, or for the human's own work. Under
`PMD-20260917-002`, it may also invoke a distinct adopted component-local
owner for one exact PMR; it still never runs the component command itself.
Its direct writes inside a component remain limited to carried requests in
the three classes of
`records/decisions/PMD-20260904-003-standing-carry-authority.md`.

Each agent component is an independent Git repository. Invoke an agent by
starting Copilot CLI in that directory and selecting the agent, or by loading
the directory with `/add-dir <directory>` from the parent root.

Before owner work begins, provide the agent its current card under
`project-manager/components/` and every open row naming it in
`project-manager/outbox/component-requests.md`. When returning owner work, the agent uses `templates/owner-return.md` to add a
structured `Project Manager return` section to the component-owned handoff
document named by its card, with exact request IDs, commit and paths,
validation, backup state, and requested PM action. The Project Manager pulls
and verifies that return on startup; neither agent writes the other's
repository (`PMD-20260914-002`).

When a task consumes, incorporates, qualifies, or applies sibling research or
analysis, the destination owner first loads `cross-repo-collaboration` and
reads the source repository's root `COLLAB.md` when present
(`PMD-20260917-001`). Complete and validate destination work before recording
use. Write the source only within its explicit guest budget; a missing or
read-only ledger means return completed-use evidence through the source owner
and Project Manager instead. Pointer triage alone does not require this unless
it becomes substantive destination use.

From a registered component's workspace entry, the owner can resolve current
Project Manager tasking without pasted request details:

```sh
bash "${PWD%/*}/project-manager/scripts/project-tasking.sh" resolve .
```

The generated view is discovery only and fails closed when its PM commit or
request-table snapshot is stale.

Before any push to a public remote, public repository creation, visibility
change, or public release, pull-request, issue, or wiki text, follow the
component's `beryllium-publication-gate` skill procedure
(`PMD-20261108-001`). The agent runs the gate only if its allowlist admits
the commands; otherwise it gives them to the human. For a push:

```sh
python3 -I -B ~/.config/beryllium/publication-gate/bin/publication-gate check --repo . --remote <remote>
```

Before public repository creation or a visibility change to public, fetch
every ref that will become visible, tags included, and audit all of them
instead; `check` covers only the pushed refs and passes a private remote
that is not recorded public unscanned:

```sh
python3 -I -B ~/.config/beryllium/publication-gate/bin/publication-gate audit --repo . --all-refs
```

`audit --repo . --remote <remote>` shows what a public remote already
serves. Every command stops on exit 1 or 2; agents never bypass hooks and
call a non-public model `unlisted` with nothing else said about it. Each
component maps the trigger phrase `check publication gate` to that
procedure through its own adoption request (`PMR-141`..`PMR-150`;
security-reviewer's `PMR-141` closed on 2026-11-16 at `68f4379`,
threat-modeler's `PMR-142` closed the same day at `e59051f`,
provenance-review's `PMR-144` closed on 2026-11-25 at work `03bf55e`
and public return `5238a90`, and communications' `PMR-148` closed on
2026-11-26 at work `e484a0d`, local and unpushed). In provenance-review,
an ordinary session can run the gate commands; the orchestrator gives
them to the human, and it and its specialists do not push. The
human installed the gate on `l1` with `scripts/publication-gate-setup.sh
install` on 2026-11-08 (P0 `PMR-140`), and on `lx2` on 2026-11-10 after
the move (`PMD-20261110-001`), so on both the global pre-push hook
gates every public push, as `owner-actions.sh` does; on a workstation
without the install, only `owner-actions.sh` gates public pushes and a
direct `git push` is not hooked.

Every component owner entry point must map `check Project Manager tasking`
and obvious case/singular/plural variants to that exact command. Resolver
failure stops; agents never search session history, task/todo databases,
background agents, prior chat, or memory for a PMR fallback
(`PMD-20260915-008`). Component-owner adoption is tracked by
`PMR-063..PMR-072`.

PMR-108 extends that startup path with the project-wide topology and
workstation-status anchor. Generated tasking views and dispatch packets bind
`workspace://SOT.md` by SHA-256 and fail closed if it is absent, symlinked, or
changed. Each owner context must also read the current anchor from its
registered logical workspace entry before resolving component paths or
beginning work. The 2026-10-01 inventory, refreshed with owner returns on
2026-10-02 and extended by the communications registration on 2026-11-05, is:

| Component | Registered owner context(s) | SOT startup state |
| --- | --- | --- |
| `project-manager` | `project-manager` | Active in Project Manager and parent-root instructions |
| `analysis-workbook` | `analysis-workbook`; hidden `analysis-workbook-owner` | Active in repository-wide instructions; hidden-owner packets also carry the bound anchor |
| `formal-verification-research` | ordinary research owner | Active; instructions resolve topology through parent `SOT.md` |
| `provenance-review` | orchestrator and write-disabled specialists | Active in repository-wide instructions |
| `beryllium-hypervisor` | ordinary Beryllium owner context | SOT-first startup, fail-closed digest checks, bounded contract validation, and current checkout path adopted by work `2313cbe0` / return `55b568b4` / checkpoint `93819fd9`; PMR-112 closed as acknowledgement; as of the last fetch those three commits are contained in remote-tracking `origin/beryllium/k3-b0-bringup` through `k3-b3-bringup`. The `l1` checkout path was updated by PMR-127 work `da65b80` (closed 2026-10-12). PMR-133 work `f0e24f1` / return `80ef261` (closed 2026-10-12; pushed to `origin` 2026-10-13) made `## Project Manager tasking` the first level-two section again on `beryllium/k3-b7-bringup`, where the owner reports `--tasking-contract` passing; the owner reports that the other 21 local branches containing `2e9b5b1a` keep the earlier order, while closed PMR-134 (work `e42c6c6` / return `f6fc6c7`, 2026-10-13) fast-forwarded the development branch to `80ef261`, which has the fix |
| `helium-te-poc` | ordinary Helium/skill owner context | Gap recorded as parked `PMR-113`, alongside `PMR-068` |
| `cheri-riscv-notes` | ordinary notes owner context | SOT-bound startup and current checkout paths adopted by owner work `8d1bc9d` / return `7fb49f4`; PMR-114 closed as acknowledgement, with both commits never pushed and treated as lost since the responsible human's 2026-11-16 direction to assume the history replacement intended (`PMD-20261116-001`); `PMR-158` restored the startup on the canonical `main` on 2026-11-26 (work `394678d`, return `313c71a`, local and unpushed) |
| `cheri-hypervisor-research` | ordinary XRV owner context | SOT-bound startup and dated checkout facts adopted in owner work/return `7361de4`; PMR-115 closed as acknowledgement, with the commit local and unpushed |
| `osr-claude` | OS-security skill owner context | Ask-first gap recorded as `PMR-116`, alongside `PMR-070` |
| `threat-modeler` | `threat-modeler`; `threat-model-maintainer`; adopted hidden `threat-modeler-owner` (not native-handshaken or PM-invocable) | User-facing startup gap remains parked PMR-117 alongside PMR-064; adopted owner packets bind SOT, but native discovery/isolation remains deferred after PMR-120 closure at `e6aed9f` |
| `security-reviewer` | orchestrator and three write-disabled specialists | Active since `PMR-118` closed on 2026-11-08, verified at `8055bec` |
| `communications` | ordinary communications session (no custom agent) | Registered 2026-11-05 (`PMD-20261105-001`); its README directs reading the parent `SOT.md` before resolving a sibling path, and it has no `check Project Manager tasking` mapping; `PMR-166` (P4, 2026-11-26) asks for it |

Project-wide model and review practice follows the single-model,
low-overhead SOP `PMD-20261006-001`, recorded from the responsible human's
CRQ-004 instruction. Every orchestrator, agent, sub-agent, and task uses
`claude-opus-5.5` with reasoning effort `max` and context tier
`long_context`; none switches model, lowers effort, changes context tier, or
falls back silently, and an unavailable setting stops work for a report.
Different-model iterative evaluation reviews, separate scope reviews, and
deep security reviews are not standard practice; a security review runs only
on explicit responsible-human request, on the same model. The record
supersedes the model, review, and effort rules of `PMD-20260916-001`,
`PMD-20260930-001`, `PMD-20260930-002`, and `PMD-20260930-005`; the former
scope-review agent and scope-management skill are retired.

The human-installed user-level hook matches `task|run_dynamic_workflow`
inside the Beryllium workspace. It injects `claude-opus-5.5` / `max` /
`long_context` through `modifiedArgs` when `model`, `reasoning_effort`, or
`context_tier` is absent, null, or empty, denies any explicit other value,
and still denies in-scope `run_dynamic_workflow`. Under `PMD-20260930-003`,
new sessions load user-level hook configuration, matcher, and environment; a
registered running session may execute a replaced hook script body at its
next originally matched call but gains no new matcher from replacement
alone. Agent/skill reread behavior is unknown. User-level hook state is per
workstation (`PMD-20261011-001`): the human-run `check` reports it, `install`
renders it from this repository, and `HANDOFF.md` records the current
status; until `check` passes on the current workstation, pass explicit
`claude-opus-5.5` / `max` / `long_context` on task launches. Direct custom-agent
sessions, SDK-started workflows, out-of-scope worktrees, disabled hooks,
hook timeout, and non-Copilot tooling remain outside or beyond this
command-hook enforcement.

Observed profile alignment on 2026-10-06: analysis-workbook `4cf44d0` pins
`claude-opus-5.5` in `analysis-workbook`, `analysis-workbook-owner`, and
`analysis-evidence`; its CRQ-004 status mirror `PMR-124` closed on 2026-10-12 at
`a301348`.
Beryllium's committed `.github/copilot-instructions.md` at `afa4336` adopts
an equivalent 2026-10-06 SOP (no CRQ-004 / `PMD-20261006-001` citation) and
pins `claude-opus-5.5` / `max` / `long_context`; it receives no SOP request
because it is aligned. Threat-modeler is aligned since closed `PMR-121`
(work `c156c0a`, return `aba3350`, 2026-10-13). Security-reviewer
is aligned since closed `PMR-123` (all four profiles at `claude-opus-5.5`,
verified at `8055bec` on 2026-11-08). Provenance-review's three profiles
are aligned since closed `PMR-122` (work `22ba536`, public return
`5238a90`, closed 2026-11-25). Formal-verification, OS-security, the CHERI notes,
XRV, and Helium carry no model pin. Communications, registered on
2026-11-05, has no agent profile; its repository instructions at `1f66802`
adopt `claude-opus-5.5` / `max` / `long_context`, so it receives no SOP
request.

For allow-listed orchestrators, this resolver is startup discovery outside an
analysis, threat-model, provenance, or security-review package. It is not
target execution, needs no package approval record, and does not use a target
command runner. No other sibling command is permitted by this exception.

Before any listed agent writes, it checks the target repository's worktree
and active-session signals. User statements and handoffs can establish an
active session even when Git is clean; concurrent writes wait for an explicit
handoff.

Owner-worker pilot: `PMR-084` is closed from analysis-workbook checkpoint
`ea72522`, which adds hidden `analysis-workbook-owner`. The profile is
model-invocable, not user-invocable, has no `ask_user`, and writes only its
own repository. The responsible human released the bootstrap session.
Dedicated `PMR-087` then passed the single-use `PMD-20260918-001` read-only
native discovery/root/task-fingerprint/isolation proof and is closed by
`PMD-20260918-002`: exactly one tool call containing only read-only local Git
identity/status queries before and after, exact unchanged
root/branch/HEAD/tree/status/upstream state, the admitted no-write `progress`
response, and no component change. The synchronous probe's
`active_session: self` ended with no reservation. Exact write-enabled
`PMR-086` was then dispatched from Project Manager `9c81f57` / request blob
`18a5343d` against clean expected HEAD `ea72522`. Verified fixture work
`efbfdb8` and durable return `858a73b` change only
`tests/validate-agent.sh` and `HANDOFF.md`; the full suite passes 357 / 0,
protected queue/analysis paths are unchanged, and the synchronous owner
session ended with no reservation. The commits are local and unpushed;
`PMR-088` is a separate undispatched backup follow-up. Exact PMR-038 then
used the same bounded lane from Project Manager `6da2b8f` / request blob
`4d9661d` against clean `858a73b`. Historical work `2374115` was not
reapplied; return `f7079fb` and boundary checkpoint `5e037b1` change only
`HANDOFF.md`, report 357 / 0, and leave clean `main` twelve ahead. The owner
returned `partial` only because the external fleet todo write was correctly
outside its repository boundary; the Project Manager verified the complete
repository result, performed that bookkeeping, and closed PMR-038. No
Beryllium owner profile exists. Exact PMR-004 then ran from Project Manager
`7a24a00` / request blob `20a6f15d` against clean `5e037b1`: work `5684317`
adds only `project-manager` to `scripts/readonly-inspect.sh`, return
`635719e` changes only `HANDOFF.md`, validation passes 357 / 0, and clean
`main` is fourteen ahead. Exact PMR-050 then ran from Project Manager
`e161e24` / request blob `6b8122a` against clean `635719e`: work `231cca4`
adds only `security-reviewer` after `project-manager`, return `692caeb`
changes only `HANDOFF.md`, validation passes 357 / 0, and clean `main` is
sixteen ahead. Exact PMR-055 then ran from Project Manager `656a792` /
request blob `ac82be0` against clean `692caeb`: work `70bea16` changes only
the CRQ-002 mirror, execution packet, and OPEN-001 question row; return
`6d5d03d` changes only `HANDOFF.md`, validation passes 357 / 0, and clean
`main` is eighteen ahead. Exact PMR-059 then ran from Project Manager
`88cb849` / request blob `5bf6149` against clean `6d5d03d`: work `9d76048`
and return `e6c8aad` change only root `HANDOFF.md`, bind existing synchronized
owner commit `1ef1ac6` and carry `c7cc0fa` without reapplying them, validation
passes 357 / 0, and clean `main` is twenty ahead. Exact PMR-063 then ran from
Project Manager `c51a633` / request blob `ca1098b` against clean `e6c8aad`:
work `62bd071` changes only the user-facing agent, instructions, interface,
and agent tests; return `8b5a301` changes only `HANDOFF.md`; the expanded
suite passes 410 / 0; and clean `main` is twenty-two ahead. The operational
analysis housekeeping line is complete.

Threat-modeler rollout is adopted but not native-handshaken. Initial PMR-120
work `ca8fa3c` / return `bbbc534` installed the six-path candidate; correction
work `71bca3f` / return `e6aed9f` aligns standard live/durable V1 contracts
and reports focused 148/0 validation. The profile was adopted at
`gpt-5.6-sol` / `max` / `long_context` and repinned to `claude-opus-5.5` /
`max` / `long_context` by closed `PMR-121` (work `c156c0a`, return
`aba3350`, 2026-10-13); it is model-invocable, not
user-invocable, and has no `ask_user`, delegation, web, or threat-modeling
skill. PMR-120 is closed by
`PMD-20261003-003`; both human bootstrap bindings are consumed. No native
handshake is allocated, so the owner is not PM-invocable and PMR-064/117 are
parked P4. Every other hidden-owner rollout remains deferred.

Withdrawn: `PMR-073` no longer requests a `git-maintainer` specialist.
`PMD-20260918-003` records that the proven owner-worker path supplies the
bounded need; no component agent may infer a generic Git-service authority.

Parked at P4: `PMR-076` requests a future Project Manager-owned OSS
project-alignment skill/agent, using the responsible human's `kcopilotd`
project as prior implementation input once located. It will compare
revision-bound upstream/peer alignment across LLM policy, workflow,
licensing, governance, automation, release, and contribution practices
without writing peer repositories or deciding human gates. It is not active
under `PMD-20260918-003`; the skill/agent does not exist and grants no
authority.

The `PMD-20260916-002` repository-reorganization critical path is complete:
`PMR-044`, `PMR-045`, and `PMR-046` closed at verified owner returns
`49fbfd6`, `456c70b`, and `9a4c5ef`. The active private successors are under
`agentic-os-research`; old homes remain inactive references. At that closure
checkpoint the tracked workspace symlinks had not moved; on 2026-09-22 the
responsible human renamed and retargeted the CHERI notes and XRV links to the
verified successors. Owner results continue through
`templates/owner-return.md`.

## Agent components

| Component | Entry agents | Write-disabled specialists | Skill | Durable output | Outbound queue | Write boundary |
| --- | --- | --- | --- | --- | --- | --- |
| `project-manager/` | `project-manager` (`claude-opus-5.5`, `max`, `long_context` under single-model SOP `PMD-20261006-001`) | `pm-auditor` (read, search; `claude-opus-5.5`, `max`, `long_context`; one same-model pass); the former scope-review specialist is retired | `beryllium-project-management`; the former scope-management skill is retired | `HANDOFF.md`, `components/`, `records/`, `queue/LEDGER.md`, `outbox/component-requests.md` | `outbox/component-requests.md` (to component owners) | Own repository, Project Manager-owned parent-root artifacts, and carried requests in the three classes of `PMD-20260904-003` inside carry-eligible components (never `helium-te-poc/` or `beryllium-hypervisor/`) |
| `analysis-workbook/` | User-invocable `analysis-workbook` (`claude-opus-5.5` at `4cf44d0`); hidden PM-invocable `analysis-workbook-owner` (`claude-opus-5.5`, `max`, `long_context` at `4cf44d0`, no `ask_user`) introduced at `ea72522`; `PMR-124`, `PMR-126`, and `PMR-130` closed 2026-10-12 from one human-started owner session (work `a301348` / `f0b8b35` / `c9d1971`, return `5db4f2c`), and `PMR-132` (closed 2026-10-13) backed up those four commits to the private `origin`; on `l1` (2026-10-25) `analysis/mpt-core-vs-extension-private` (direct-human session `AWB-20261023-001`, created from the DASICS tip of `AWB-20261021-001` and pushed to the private `origin`) is checked out, `origin` is private `beryllium-project/analysis-workbook-private` (so `owner-actions.sh --only push_awb` is a private backup of `main` only), and `public` is the push-disabled existing repository; read-only probe `PMR-087` closed by `PMD-20260918-002`; bounded write-enabled requests PMR-086, PMR-038, PMR-004, PMR-050, PMR-055, PMR-059, and PMR-063 are closed through `8b5a301`; tasking startup is active; Project Manager queue carry `8da398d` is latest; on 2026-11-26 `PMR-163` closed at `2a44ecb`: the human-started owner session put the queue on `integration/all-work-private`, which is checked out and which local `main` now equals; the responsible human pushed `main` to the private `origin` on 2026-11-26 (0/0), so the hidden owner may again be dispatched once the workbook is idle | `analysis-evidence` (read, search; `claude-opus-5.5` at `4cf44d0`); `analysis-research` is absent at `4cf44d0` | `beryllium-analysis` with direct-human and PM-mediated owner modes | `sessions/AWB-YYYYMMDD-NNN-*/`; generated `WORKBOOK.md`; owner results in `HANDOFF.md` and `OWNER_AGENT_RESPONSE_V1`; carries `5a646df` / `8da398d` change only `outbox/pm-queue.md` | `outbox/pm-queue.md` (`PMQ-NNN`), read-only-tracked `outbox/helium-transfer-queue.md` (`HET-NNN`), and maintainer-mirrored `outbox/collaboration-requests.md` (`CRQ-NNN`) | Own repository only; ordinary owner local Git remains limited to identity/diff inspection, exact-path staging, and validated local work/return commits. Closure-line commits are contained in `main` (`3c9d2a3`, now `2a44ecb` on the private `origin` (since 2026-11-26) and `4cf44d0` on `public`); PMR-085/088/089/095/097 remain open for review/authorization reconciliation, not for missing containment; exact earlier backups PMR-085/088/089 and dependent carry backups PMR-095/097 remain separate |
| `threat-modeler/` | `threat-modeler`; `threat-model-maintainer` for repository maintenance and explicitly authorized Git delivery; adopted hidden `threat-modeler-owner` (no `ask_user`) at work `71bca3f` / return `e6aed9f`; all six profiles pin `claude-opus-5.5` since closed `PMR-121` (work `c156c0a` / return `aba3350`, 2026-10-13; pushed to the public `origin` by the responsible human's 2026-11-10 backup run); tasking/SOT startup PMR-064/117 parked P4; owner is not native-handshaken or PM-invocable | `threat-evidence` (read, search); `threat-research` (read, search, web); `threat-model-review` (read, search) | `beryllium-threat-modeling` | `models/TM-YYYYMMDD-NNN-*/`; generated `THREAT-MODELS.md`; owner returns in `HANDOFF.md` | `outbox/pm-queue.md` (`DISC-NNN`) | Own repository only; the four PMR-120 and two PMR-121 commits are on the public `origin` since 2026-11-10 (published by the responsible human's y answer), and so, since 2026-11-16, are `PMR-142` work `e59051f` and return `d51833d`; since the responsible human's 2026-11-25 push, so are addendum `819f351`, `PMR-159` work `c9c5761` and return `51764ef`, and `PMR-160` work `d33d5d1` and return `21d8cc2` (both closed 2026-11-25), leaving `main` 0/0; any push publishes; no handshake or write dispatch is authorized |
| `security-reviewer/` | `security-reviewer` (all four profiles pin `claude-opus-5.5`, verified at `8055bec` when `PMR-123` closed on 2026-11-08; earlier `gpt-5.3-codex` / `xhigh` / `default` from work `2bb4c98` and return `c2edac7`; direct sessions remain outside the task hook) | `security-evidence`, `security-research`, `security-finding-review` (write-disabled; same pin and return) | `beryllium-security-review` | `reviews/SR-YYYYMMDD-NNN-*/` (each with `review-manifest.json`), `syntheses/SRS-YYYYMMDD-NNN-*/`; generated `SECURITY-REVIEWS.md`; none created yet | `outbox/pm-queue.md` (`SRQ-NNN`, kinds `source` and `owner-action`) | Own repository only; target execution remains approval-gated, the PM resolver is separate startup discovery, and the tip is `PMR-151` owner commit `015c561` over `PMR-141` owner commit `68f4379`, 0/0 with the public `origin` since the responsible human's 2026-11-16 push (earlier replacement commit `8055bec` from P0 `PMR-138`; `PMR-111` superseded) |
| `provenance-review/` | `provenance-review`; no hidden owner; all three profiles pinned to `claude-opus-5.5` with `max` / `long_context` defaults (`PMR-122`); publication gate adopted (`PMR-144`); both verified at public `5238a90` and closed 2026-11-25; publication rules aligned (`PMR-162`, work `7e95bdf`) and tasking startup adopted (`PMR-066`, work `16ab7c6`), both closed 2026-11-26 at local, unpushed `f45f114` | `provenance-code-lineage` (read, search); `provenance-research` (read, search, web) | `provenance-analysis` | `reviews/PRV-YYYYMMDD-NNN-*/` with generated `html/` | none | Own repository only; publication-rule alignment `PMR-162` (closed 2026-11-26) authorized no push or review-package edit |

## Invocation and validation

Run each block from the named component directory.

### project-manager

```sh
cd project-manager
# Copilot CLI: copilot --model claude-opus-5.5 --reasoning-effort max --context long_context --yolo, then /agent project-manager
# Human-only user-level read-only check, then install only while governed
# sessions are idle (per workstation; see REHYDRATE.md, PMD-20261011-001):
# bash ./scripts/beryllium-governance.sh check
# bash ./scripts/beryllium-governance.sh install && bash ./scripts/beryllium-governance.sh check
# Under a responsible-human hold on a component, replace status with
# symlinks plus per-entry state for every other entry (see HANDOFF.md):
bash ./scripts/inspect-components.sh status
bash ./scripts/pull-queues.sh check
bash ./scripts/validate-pm.sh
bash ./tests/validate-agent.sh
git diff --check
# Read-only publication gate (PMD-20261108-001) with the private parent
# denylist: this working tree, then a component's live public view.
python3 -I -B ./scripts/publication-gate.py scan-worktree --repo . --denylist ../.publication-gate/denylist
python3 -I -B ./scripts/publication-gate.py audit --repo ../<component> --remote origin --denylist ../.publication-gate/denylist
# Human-only gate install and check (logs under scratch/publication-gate-setup/):
# bash ./scripts/publication-gate-setup.sh install
```

### analysis-workbook

```sh
cd analysis-workbook
# Copilot CLI: copilot --model claude-opus-5.5 --reasoning-effort max --context long_context --yolo, then /agent analysis-workbook
bash ./tests/validate-agent.sh
bash ./scripts/validate-session.sh [--draft|--baseline <prior-copy>] sessions/AWB-YYYYMMDD-NNN-short-name
bash ./scripts/validate-helium-transfer-queue.sh [--baseline <prior-copy>]   # before recording or mirroring a HET change
bash ./scripts/update-workbook.sh --check
git diff --check
```

A session begins in a planning phase and enters analysis only on explicit
confirmation. No component command runs unless the user approves that exact
command by name for the session.

Commit `4c771c0` adds a third `CRQ-NNN` collaboration-request interface;
owner commit `62ee356` makes the maintainer its status writer and mirrors
`CRQ-001` as `routed`. `PMD-20260914-001` keeps it read-only to the Project
Manager; `PMR-038` requests the completion mirror after verified XRV commit
`d618935`. Owner commit `2374115` mirrors `CRQ-001` as `completed`, adds
`CRQ-002`, and partially completes `PMR-038`; return `f7079fb` and boundary
checkpoint `5e037b1` finish the distinct root-handoff return, closing the
request without reapplying those historical changes.
`PMD-20260915-004` records successor-first handling for `CRQ-002`;
`PMR-052..PMR-054` are the three sequenced owner tasks; PMR-055's derived
routed-status and stale-open-ID correction is closed at work `70bea16` /
return `6d5d03d`.
Owner commit `1ef1ac6` adds complete `AWB-20260915-001` and
`PMQ-027..030`; Project Manager carry `c7cc0fa` applies `PML-0030`.
PMR-059 HANDOFF-only work `9d76048` and return `e6c8aad` bind those existing
commits without reapplying them and close the request.

### threat-modeler

```sh
cd threat-modeler
# Copilot CLI: copilot --model claude-opus-5.5 --reasoning-effort max --context long_context --yolo, then /agent threat-modeler
# For repository maintenance or explicitly authorized commit/push:
# /agent threat-model-maintainer
bash ./tests/validate-agent.sh
bash ./scripts/update-index.sh --check
git diff --check
```

The agent performs discovery and asks the user to choose `Review existing`,
`Review and draft successor`, `Create from evidence`, `Edit scope`, or
`Cancel` before allocating a package. Target execution is prohibited.
After `PMR-064`, the PM resolver is separate read-only startup discovery
outside a threat-model package, not target execution.

### security-reviewer

```sh
cd security-reviewer
# Copilot CLI, the component's pinned launch (PMR-151): copilot --model claude-opus-5.5 --reasoning-effort max --context long_context --agent security-reviewer
bash ./tests/validate-agent.sh
bash ./scripts/validate-security-review.sh [--draft|--baseline <prior-copy>] reviews/SR-YYYYMMDD-NNN-short-name
bash ./scripts/update-index.sh --check
git diff --check
```

The agent performs discovery and asks the user to choose `Independent
review`, `Synthesis`, `Edit scope`, or `Cancel` before allocating a package.
Target execution is prohibited except for commands the user approves by exact
command text in the session; each runs only through
`scripts/run-approved-command.sh` against an `APPROVAL-NNN` record and the
expected target commit, with evidence retained under the package and hashed
into `review-manifest.json`. A review package never reads another review
package for the same target; synthesis is the only multi-package mode. Its
contract derives from the Helium `agent-review/` artifacts at `9b3ff4e`
(`AUTHORS.md` in the component); Helium is unchanged.

After `PMR-065`, the PM resolver is separate startup discovery outside a
package, is not target execution, and uses neither `APPROVAL-NNN` nor
`scripts/run-approved-command.sh`.

### provenance-review

```sh
cd provenance-review
# Copilot CLI: copilot --model claude-opus-5.5 --reasoning-effort max --context long_context --yolo, then /agent provenance-review
bash ./tests/validate-agent.sh
bash ./scripts/validate-review.sh reviews/PRV-YYYYMMDD-NNN-short-name
python3 ./scripts/render-review.py --check reviews/PRV-YYYYMMDD-NNN-short-name
git diff --check
```

Reviews include a hyperlinked prior-art summary with a clear latest iteration.

## Components without a user-invocable agent

| Component | Local agent material | Maintained check surface | Who runs it |
| --- | --- | --- | --- |
| `helium-te-poc/` | skill `helium-documentation`; `.github/copilot-instructions.md`; `HANDOFF.md`; tasking startup adoption `PMR-068` | `./he check`, `./he test`, `./he docs-check`, `./he evaluate` | Human or the Helium line's own agent session |
| `beryllium-hypervisor/` | 2026-11-15 on `l1`: a planning session runs on `l1` by the responsible human's answer `beryllium_running_l1` (`PMD-20261115-001`); lock-free `state` showed `beryllium/mvp-s3d-plan` clean at `41e99b42` by 2026-11-16T00:03Z; not read. Earlier: 2026-11-10 on `lx2`: clean local `beryllium/mvp-s3d-plan` at `d56fa1a` (internal `main` unchanged at `c7be2498`); owner record: MVP 1.0 published at `mvp-1.0`, review snapshot deleted; the P0 hold is lifted (`PMD-20261110-003`); clean-up `PMR-157` and gate adoption `PMR-143` open. Earlier: Observed 2026-11-08 on `l1` on clean `main` at `c7be2498`, 0/0 with the private `origin` (`beryllium-project/beryllium-hypervisor-internal`), after the owner-recorded 2026-11-05 cut-over of development to `main`; outside the release, merging the internal release branch into `main` is held until P0 `PMR-139` closes, while the release itself proceeds outside the hold (`PMD-20261108-004`), and gate adoption is `PMR-143`. Earlier: observed 2026-10-25T22:38Z on `l1` on clean local branch `beryllium/mvp-m0` at `977dd4e` ("planning: record the lock refresh, the passing gates, and campaign 2"), no upstream configured, ahead of last-fetched `origin/beryllium/mvp-m0` `1a6898e`; the instructions there record, component-side, the S3 MVP plan accepted at `93967fb`, the development branch pushed to `1fb4641`, and the M0 plan accepted at `4d12980`, with M0 implementation on `beryllium/mvp-m0` and its board campaigns in progress. Earlier, observed 2026-10-23T03:15Z on `lx2` on clean local branch `beryllium/s3-mvp-plan` at `882868b` ("docs: present the S3 MVP plan for review and record the development-branch push"), no upstream, over S3 proposal `06c35f4`; both were then local-only. The instructions there record, component-side, S1 accepted at `fd670dc`, the S2 plan and security model v1 accepted (`5ce7827`, `0e3eec8`), the development branch pushed to `0096de3`, and the S3 MVP plan proposed for review, not accepted. On 2026-10-16T23:38Z the checkout was on `beryllium/s1-synthesis` at `2256101`. Earlier that day on clean `beryllium/k3-b7-bringup` at `PMR-090` owner return `56e36ae` over work `65df753`, both also on the development branch and in `origin` after that owner session's push; earlier `PMR-134` owner return `f6fc6c7` over work `e42c6c6`, `PMR-133` return `80ef261` / work `f0e24f1`, `PMR-127` return `69bf8f8` / work `da65b80`, and owner record `563cca1` ("docs: record the B7 re-check on l1"); its committed `.github/copilot-instructions.md` adopts an equivalent 2026-10-06 SOP (no CRQ-004 / `PMD-20261006-001` citation) pinning `claude-opus-5.5` / `max` / `long_context`, so no SOP request is raised; post-transfer housekeeping `PMR-127` is closed, and `PMR-133` (closed 2026-10-12) made `## Project Manager tasking` the first level-two section again on that branch, and closed `PMR-134` carried it to the development branch by fast-forward. On development branch `beryllium/single-hart-runtime-r0` (2026-10-16: at `56e36ae`, 0 behind / 0 ahead of `origin`, after the `PMR-090` owner session's fast-forward and push on owner-recorded responsible-human form answers outside `PMR-090`; 2026-10-13: fast-forwarded by closed `PMR-134` to `80ef261`, then pushed by the responsible human's backup push): skills `helium-documentation`, `human-review-summary`, `reviewable-turn-summary`; `.github/copilot-instructions.md`; `planning/HANDOFF.md`; history: the last recorded (104th-turn) tip was clean documentation-only PMR-077 return `a8e137e`, behind 0 / ahead 6 of last-fetched private `origin` `4141cf6`, and maintained refs inspection at 2026-10-06T18:16Z showed it at `f213555`, behind 0 / ahead 22. Work `2313cbe0`, owner return `55b568b4`, and checkpoint `93819fd9` adopt SOT-first startup and directly related current-path/contract validation. Canonical return `1f38e699` / checkpoint `4c6acbed` keep PMR-098/100 closed. As of the last fetch, which is not a live remote check, those five commits, `a8e137e`, `f213555`, and `afa4336` are contained in last-fetched `origin` (2026-10-13 refs), while retired candidate `6e93461` (closed `PMR-090`) is on no remote-tracking branch and `0d53120` is in `origin/beryllium/r8-c-h0-pmr-081-v3` since 2026-10-16, and PMR-127 work `da65b80` / return `69bf8f8`, PMR-133 work `f0e24f1` / return `80ef261`, and PMR-134 work `e42c6c6` / return `f6fc6c7` are in `origin/beryllium/k3-b7-bringup` since the responsible human's 2026-10-13 backup push; that containment grants no push, publication, or gate. Maintained refs confirm every named commit and subject. Human-supplied output reports six moved linked worktrees repaired at temporary flat `worktrees/` paths; after the transfer, `PMR-127` repaired five of them at the `l1` root (the sixth is absent); the exact root-relative inventory is in `../COMPONENTS.md` and future namespacing remains owner-only. K0-I acceptance is recorded at earlier target `abd092a`; the handoff records bounded K0-S preparation/status target acceptance but a mutable, unaccepted, not-ready current package; `PMD-20260925-001` keeps Project Manager R8-H0 state committed but unaccepted | `./be status`, `./be model-check`, `./be check`, `./be docs-check`, `./be evaluate`, `./tests/r8/run-make.sh r8-check` (R8 history: the component records R8 H1-H4 dropped on 2026-10-08), and owner-documented per-milestone `make -C bringup/k3-bN check`; PMR-112 owner validation additionally reports `node docs/check-links.mjs --tasking-fence-regression`, `node docs/check-links.mjs --tasking-contract`, and `umask 0022 && npm run docs:source-check` passed; the PMR-127 owner reported `--tasking-contract` failing since `2e9b5b1a`, and the PMR-133 owner reports it passing at work `f0e24f1` on `beryllium/k3-b7-bringup` (expected to fail on branches that keep the earlier order; not run there); on the M0 line, the instructions at `977dd4ee` document `make -C mvp check`, `./mvp/mvp evaluate`, and the kexec rehearsal | 2026-11-15: by the responsible human's answer `beryllium_running_l1`, a Beryllium planning session runs on `l1` and is a coordination lock (`PMD-20261115-001`); no launcher writer lock is held, and any later writer requires fresh tasking, worktree, and one-writer checks. Earlier: no owner-session writer lock was held (2026-10-25 `quiescence` on `l1`), and a Beryllium M0 session may then have been active. The earlier `PMR-090` owner session was not launcher-instrumented, and its return did not itself state a session release. Project Manager remains read-only |
| `formal-verification-research/` | `COLLAB.md` guest protocol, `.github/copilot-instructions.md`, `HANDOFF.md`; synchronized owner refresh `388690d` contains research `62cc207`, owner controls `9109345`, routed-pointer dispositions, current topology, and exact startup resolver. PMR-014/037/041/069 are closed from that durable evidence | none configured | Owner |
| `osr-claude/` | Copilot skill `.github/skills/os-security-research/`; `.github/copilot-instructions.md`; `HANDOFF.md`; clean private successor synchronized at `a6cd0def` ("handoff: record push and pending analysis-workbook review", 2026-10-25 on `l1`), over the 2026-10-23 MPT survey, proposal, and source collection and the earlier independent executable-backlog integration `86645d4`; PMR-044 baseline `49fbfd6` remains reachable; PMR-052 is unstarted; tasking startup adoption `PMR-070`; pointer triage `PMR-107` and `PMR-137` (ask-first) | `tools/md-to-html.sh --check` | Owner |
| `cheri-riscv-notes` | **2026-11-26:** `PMR-158` restored `.github/copilot-instructions.md`, the tasking validator, and the handoff opening (work `394678d`, return `313c71a`; clean `main`, 2 ahead of the private `origin`, unpushed); `PMR-165` waits for the responsible human's D4 answer (`PMR-165-Q01`). Earlier: **Resolved 2026-11-16** (`PMD-20261116-001`): the responsible human directed that the 2026-10-21 history replacement be assumed intended, so `main` at `888f658` is canonical; startup re-adoption is `PMR-158` (P3, direct human-started session). Earlier: **Unresolved** (`PMD-20261023-001`, `PMD-20261025-001`): the checkout on `l1`, as on `lx2`, is `main`-only at `888f658`, contains none of the recorded commits, and lacks `.github/copilot-instructions.md` and the tasking validator; its Git metadata shows the same registered repository with its earlier history replaced (P1 history check in `outbox/OWNER-RUNBOOK.md`). Before 2026-11-16, no owner session was to start there until a named decision resolved it. Last recorded before the 2026-10-21 replacement: `meta/handoff.md`; `CONTRIBUTING.md`; PMR-071/114 `.github/copilot-instructions.md` and maintained tasking validator; clean local `docs/reconcile-project-status` at PMR-119 class-3 carry `7f67154`, 0/3 relative to last-fetched private `origin` tip `34a8b50`. PMR-114 work `8d1bc9d` changes only startup instructions and tasking-validator policy; handoff-only return `7fb49f4` records 35/35 negative mutations and other owner-reported validation; PMR-119 changes only the handoff opening date and next action. No push/fetch occurred; all three commits were never pushed and have no known local copy | At `313c71a`, as its `.github/copilot-instructions.md` documents: `node --check` on each `automation/*.mjs`; `node automation/validate-project-tasking.mjs` (restored by `PMR-158`); `node automation/validate-corpus.mjs`; `node automation/build-wiki.mjs` into a temporary directory; `git diff HEAD --check` | PMR-105 completed at the then-synchronized topic tip `34a8b50` (the human-run remote check of 2026-11-10 found only `main` at `888f658` and no tag on the remote); PMR-114 and PMR-119 are closed and must not be rerun. Merge, publication, D5, force, tags, and remote mutation remain separate or prohibited |
| `cheri-hypervisor-research` | `.github/copilot-instructions.md`; `HANDOFF.md`; `COLLAB.md`; `review-log.md`; local `main` at PMR-115 owner work/return `7361de4`, 0/1 against last-fetched private `origin/main` `5e7387a`, dirty on `l1` (2026-10-25) with the owner's uncommitted 2026-10-23 publication-preparation change set (the two `review-inbox/*.pdf` files now ignored; publication blocked on the owner's disclosure decision). PMR-115 changes only startup instructions and dated handoff path facts; no fetch/push or research/review/source/collaboration change occurred. Existing PMR-075/092/094 predecessor closures remain exact; the Bao-CHERI state remains owner evidence, not a Project Manager disposition | none configured at committed `7361de4`; the uncommitted change set adds a MkDocs wiki build and focused tests | Owner; PMR-115 is closed as acknowledgement, while the local commit remains unpushed; pointer triage `PMR-131` and `PMR-135` wait for the change set to be committed |
| `communications/` | `.github/copilot-instructions.md`; `HANDOFF.md`; `README.md`; no custom agent or skill. 2026-11-26: clean `main` at `40538bb`, 2 ahead of the private `origin/main` `1f66802` and unpushed; `PMR-148` (publication gate, work `e484a0d`) is closed; one README paragraph still calls the repository not yet registered, and the tasking startup is missing (`PMR-166`). Registered 2026-11-05 (`PMD-20261105-001`); the responsible human created the private `beryllium-project/communications` and pushed `main` that day | The workstation phrasing checker named in its README, run on public-safe copy before each commit (outside every repository); `bash tests/validate-agent.sh`, the contract test for the Publication gate section, since `PMR-148` | Human-started ordinary session in `communications/`; every push is the human's |

## Orchestration rules

- The Project Manager dispatches work as a `PMR-NNN` request in
  `outbox/component-requests.md`. Under `PMD-20260904-003` it carries three
  classes of request itself (queue status edits, metadata-only source-index
  entries, Project Manager-role wording), committing inside the eligible
  component with the request identifier; every other request goes to an
  owner session it starts under `PMD-20261127-001`, or to an adopted hidden
  owner, and only otherwise to the human. It never writes into a component's
  `inbox/`, and never writes `helium-te-poc/` or `beryllium-hypervisor/`.
- For an ordinary owner session, the Project Manager starts it itself,
  unattended, with `scripts/owner-auto.sh run` when admission holds (never
  Beryllium; OS-security only after the responsible human's yes; no open
  Copilot session or held writer lock; a clean worktree or only earlier
  changes; one writer per repository; at most four sessions), and verifies
  the result before closing anything. For the
  human's own interactive session it gives the human one exact
  `bash ./project-manager/scripts/owner-session.sh launch <component>
  <PMR-NNN>...` command instead of prompt text. The human-run helper validates
  PM tasking/component state, writes the complete private packet under ignored
  PM scratch, and launches interactive
  `copilot --no-auto-update --yolo --model claude-opus-5.5 --reasoning-effort max --context long_context`
  (`PMD-20261108-003`).
  The Project Manager never uses it for live owner work; maintained tests use
  only sandbox state and a Copilot stub. Multiple PMRs may share one ordinary
  session only when the responsible human selected them and they retain
  distinct scope/evidence.
- For a dirty component whose owner-session liveness may be unknown, the
  Project Manager posts one exact PMR, removes competing current rows, and
  regenerates the component's resolver view. The owner context retrieves the
  sole row through `check Project Manager tasking`; the Project Manager does
  not ask the human to copy, translate, select, or relay a prompt and does not
  launch a second writer.
- If the responsible human confirms that dirty component's previous owner
  session is closed, `PMD-20260926-004` permits a separate human-run
  `owner-recovery.sh` launch only from a committed exact-state specification.
  It shares the writer lock, preloads the sole PMR, and retains a transcript
  and before/after state log under ignored PM scratch. The Project Manager
  never executes it, and it grants no retroactive content authority.
- Fetches, remote creation, public pushes, and the exact recorded owner-side
  edits are the human's; the Project Manager makes private component backups
  itself with `scripts/owner-auto.sh push` (`PMD-20261127-001`). From
  `project-manager/`,
  `bash ./scripts/owner-actions.sh --plan` shows what is outgoing and
  reachable, and `bash ./scripts/owner-actions.sh` performs the fast-forward
  pushes with a prompt per step; `--apply-edits` adds the recorded edits
  (`outbox/owner-edits/`), diff first, committed by the human inside the
  component (see `README.md` "Owner actions" and `outbox/OWNER-RUNBOOK.md`,
  which lists only what the human alone can do). The parent
  repository currently pushes to `upstream`, not the retired `backup` remote
  name. The Project
  Manager never runs that script; it points the human at it only for what the
  human alone does and records the result in the next coordination turn.
- Every sibling orchestrator is declared `disable-model-invocation: true`, so
  no agent can invoke another agent's orchestrator; the human, or the Project
  Manager through `scripts/owner-auto.sh run`, starts each direct engagement.
  The narrow `<component>-owner` exceptions are hidden
  `analysis-workbook-owner` (PM-invocable) and `threat-modeler-owner`
  (adopted at `e6aed9f` with `disable-model-invocation: false` /
  `user-invocable: false`, but not native-handshaken or PM-invocable); each
  remains separately named, tested, and `user-invocable: false`.
- Under `PMD-20260917-002`, dispatch is limited to one exact PMR packet,
  four concurrent repositories, and one writer/reservation per repository.
  Owner workers return human questions to the Project Manager and preserve
  durable results in their component handoff. The current standing carry
  authority remains fallback until a later human retain/narrow/supersede
  decision.
- Agent outputs are evidence for coordination, never approval, acceptance,
  sign-off, publication, or release.
- When a sibling's agents, scripts, or interface documents change, update this
  roster and the matching `components/<component>.md` card in the same
  coordination turn.
