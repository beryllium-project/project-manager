# Beryllium project manager

This independent component holds the Beryllium Project Manager: the agent,
procedures, records, and tooling that coordinate the component repositories
and their agents from the parent workspace. Start Copilot in this directory
with the default model options (`PMD-20261108-003`), then select the
user-facing agent:

```text
copilot --model claude-opus-5.5 --reasoning-effort max --context long_context --yolo
/agent project-manager
```

From the parent workspace root, `/add-dir project-manager` loads the same
agent as trusted configuration.

The agent runs a coordination turn: it re-resolves the canonical topology,
inspects every registered component read-only, pulls the component queues,
catches component owner returns from their own handoffs,
carries recorded requests into components only within the standing carry
authority, starts admissible owner sessions, reconciles the registry and
handoff, validates, commits and pushes its own artifacts, and ends with a
short report: what changed and what only the human can decide. It
orchestrates the other agents through recorded requests and the unattended
owner sessions it starts; it never runs their commands itself and never
edits their research, analysis, threat-model, provenance,
session, model, or review content.

## Position in the workspace

The parent workspace root remains the thin coordination shell: `SOT.md`
(canonical topology and workstation-status anchor), `COMPONENTS.md`
(component registry), `README.md`,
`.gitignore`, `.github/copilot-instructions.md`, the compatibility redirect
`HANDOFF.md`, the tracked component symlink objects, and the private
`.publication-gate/` directory (the publication-gate denylist and private
incident notes; `PMD-20261108-001`). This component owns
the Project Manager handoff, component knowledge cards, the agent roster,
assurance-transfer records, decision records, the queue ledger, and the
component-request outbox.

Before the consolidation recorded in `HANDOFF.md`, these artifacts lived at
the parent root. The compatibility redirect `../HANDOFF.md` remains. The
former `../formal-verification/` redirect files were removed at parent commit
`4a91f7f` and retired by the responsible human in `PMD-20260912-001`;
current assurance records live under `records/assurance/`.

## Bidirectional agent coordination

The coordination model is pull-based (`PMD-20260914-002`):

- component owners return completed, partial, or blocked `PMR`/`PML` work in
  a structured `Project Manager return` section of their component-owned
  handoff document, using `templates/owner-return.md`;
- the Project Manager checks changed component HEADs and open-request owners
  on startup, verifies exact commits and paths, then reconciles its records;
- the Project Manager posts work through `outbox/component-requests.md`,
  `components/<component>.md`, and `outbox/OWNER-RUNBOOK.md`; and
- component agents receive those exact rows and their card before owner work
  begins.

No agent writes another repository merely to deliver a message. Request
closure is the acknowledgement; a distinct follow-up receives a new request
identifier. The existing handoffs and request ledger are sufficient at the
current scale, so there is no second generic returns queue.

`PMD-20260917-002` adds a minimum owner-worker control plane without replacing
that durable model. After a component adopts a validated hidden
`<component>-owner` profile, the Project Manager may select one exact,
already-authorized ready PMR with:

```sh
bash ./scripts/project-tasking.sh dispatch <component> <PMR-NNN>
```

The deterministic packet is bound to the PM commit and request blob; it writes
and launches nothing. The distinct component owner, not the Project Manager,
performs repository work under its own policy. Live
`OWNER_AGENT_RESPONSE_V1` messages accelerate iteration, while the component
handoff remains authoritative. Owner workers return blocking human questions
to the PM instead of calling `ask_user`. At most four repositories run
concurrently and never more than one writer/reservation per repository.

One PM-invocable owner profile exists: hidden `analysis-workbook-owner`, introduced at
`ea72522`, proven read-only under closed `PMR-087`, and used for bounded
write-enabled PMR-086, PMR-038, PMR-004, PMR-050, PMR-055, PMR-059, and
PMR-063 requests through latest return `8b5a301`. Those bounded results
grant no broader owner or Project Manager authority. Historically,
`PMD-20261002-002` staged P2 `PMR-120` as a threat-modeler-only repeated-cost
exception to the deferred rollout. PMR-120 work `ca8fa3c` / return `bbbc534` installs the
hidden `threat-modeler-owner` candidate and the responsible human released
the bootstrap session. `PMD-20261003-001` keeps the request open: the
candidate's `COMPLETE/PARTIAL/BLOCKED` live result omits the established V1
state, checkpoint, question, and push fields. `PMD-20261003-002` selects the
standard-V1 correction; work `71bca3f` / return `e6aed9f` completes it.
`PMD-20261003-003` closes PMR-120 and records the owner adopted but not
native-handshaken or PM-invocable. Both bootstrap bindings are consumed, no
handshake is allocated, and PMR-064/117 are parked P4. Every other component
remains deferred. No Beryllium owner profile exists. V1 adds no
dispatch/return queue, historical
request migration, execution ledger, daemon, lease database, or general Git
automation.

Cross-repository consumption follows `PMD-20260917-001`: destination owners
load `cross-repo-collaboration` before using sibling research or analysis,
read the source `COLLAB.md` when present, and record completed use only within
its explicit guest budget. Missing/read-only ledgers grant no source write;
the use report returns through the source owner and Project Manager. Pointer
triage alone triggers this only if it becomes substantive destination use.

Human intake follows `PMD-20260915-002`: when a decision can be decomposed,
the Project Manager asks one short structured question at a time, carries
prior answers forward, offers a safe recommended default plus exception or
defer choice, and prepares the matrices and durable records itself. It asks
only for genuine human gates. If the human is unavailable, it preserves
partial intake, applies the safe default, and parks the item rather than
repeating it every turn.

Standing automation follows `PMD-20261127-001`. The Project Manager starts
ordinary owner sessions itself, unattended, with `scripts/owner-auto.sh run`
when admission holds (never in Beryllium; in OS-security only after the
responsible human's yes; no open session or held writer lock; a clean
worktree or only earlier changes; at most four sessions, one writer per
repository). At the end of a turn it pushes this
repository, after the publication gate's `check`, and the parent, and it
backs up verified component work to private remotes with
`scripts/owner-auto.sh push`, where the component's own rules allow an
automated push (`PMD-20261127-002`). Any component push to a public remote, force
push, tag, new remote or repository, visibility change, and publication
still needs the human's explicit same-turn confirmation.

Reports are short: what changed, then **Needs you** with only what the
responsible human alone can decide, each item answerable in a word or two
with its safe default. There is no todo table, no list of open requests, and
no restatement of earlier turns; `HANDOFF.md` holds the current state only.

The repository-reorganization critical path in `PMD-20260916-002` is
complete: `PMR-044`, `PMR-045`, and `PMR-046` closed at verified owner
returns `49fbfd6`, `456c70b`, and `9a4c5ef`. The active private
OS-security and XRV successors are under
`agentic-os-research`; old homes remain inactive references. At that closure
checkpoint the tracked workspace symlinks had not moved; on 2026-09-22 the
responsible human renamed and retargeted the CHERI notes and XRV links to the
verified successors. On 2026-12-15 the CHERI-RISC-V notes component left
Beryllium Project Manager coordination and moved to `agentic-os-research`
(`PMD-20261215-001`). Its old D4/D5 dispositions are archived, unchanged,
under `records/archive/cheri-riscv-notes/`; the responsible human's
`publish retirement` ended the hold on publishing them (`PMD-20261216-002`).
This retirement grants no gate. Publication, licensing, redistribution,
release, and assurance gates remain unchanged.

Project-wide model use follows the multi-model SOP of `PMD-20261201-001`,
recorded from the responsible human's 2026-12-01 statement. The default for
every orchestrator, agent, sub-agent, and task is `claude-opus-5.5` with
reasoning effort `max` and context tier `long_context`. When the
responsible human or a repository's own settings request it, harness,
coding, review, security review, architecture, planning, and design work may
use `claude-fable-5.2`, `claude-fable-5.1`, `gpt-6.2-sol`, `gpt-5.6-sol`,
`gpt-6.2-astra`, `gpt-6.3-astra`, or `gemini-4-neon`. Mechanical tasks may use `mai-code-2`,
`gpt-6-luna`, or `gpt-5.6-luna`; `gpt-6-luna` is their default, used as
appropriate. The SOP also admits `unlisted` models, and only the private
parent note `../.publication-gate/model-sop-20261201.md` records which work
an `unlisted` model may do. Every model runs at its maximum reasoning effort
and context tier, and there is no silent fallback: if the chosen model or
its maximum is unavailable, work stops and is reported. A code or security
review defaults, as appropriate, to a different model family from the work
it reviews, and complex coding and planning get one review round, with no
iteration loop. Separate scope
reviews stay retired, and a deep security review runs only on explicit
responsible-human request. The `pm-auditor` audit is one `claude-opus-5.5`
consistency pass with no iteration loop, separate from the review round.
Work focuses on completing deliverables efficiently without scope creep or
added complexity, and every human gate is unchanged.

`PMD-20261201-001` supersedes the one-model rule of `PMD-20261006-001`,
which had superseded the role-to-model matrix of `PMD-20260916-001` and any
remaining `PMD-20260915-007` preference, the scope-review requirement and
effort overrides of `PMD-20260930-001`, the model and effort rules of
`PMD-20260930-002`, and the Codex capability exception of
`PMD-20260930-005`; those stay superseded. The `project-manager`
orchestrator and `pm-auditor` pin `claude-opus-5.5`; the former
scope-review agent and scope-management skill stay retired. Historical
artifacts are unchanged. `PMR-174` (security-reviewer), `PMR-175`
(provenance-review), `PMR-176` (communications), and `PMR-177`
(beryllium-hypervisor) aligned their remaining one-model text (all closed
2026-12-01); threat-modeler
and analysis-workbook pin the default and need no change.

The human-installed user-level hook matches `task|run_dynamic_workflow`
inside the Beryllium workspace. An absent, null, or empty `model` receives
`claude-opus-5.5`, and an absent, null, or empty `reasoning_effort` or
`context_tier` receives the selected model's maximum, through
permission-neutral `modifiedArgs`; it denies a model the SOP does not name
and any effort or context tier other than the model's maximum, and still
denies in-scope `run_dynamic_workflow`. It cannot tell mechanical from other
work or see who requested a model. Because it fills an omitted `model` with
the default, an in-scope launch uses another model only when the launch
itself names it; a model chosen only by an agent profile or a `/subagents`
preference is replaced. The human-run
`scripts/beryllium-governance.sh` manages only the hook script and hook
configuration: `install` embeds `unlisted` models from the private parent
table `../.publication-gate/unlisted-models.json`, `install` and
`uninstall` remove exact-match copies of the retired user-level scope
reviewer and skill, and `check` verifies copied-file SHA-256 values, the
rendered configuration, `jq`, hook-disable settings, the user session and
plan defaults, and the absence of retired scope assets. Direct
custom-agent sessions, SDK-started workflows, out-of-scope worktrees,
disabled hooks, hook timeout, and non-Copilot tooling remain outside or
beyond this enforcement; the main session model comes from the human's
launch and settings, so every Copilot
CLI launch command the Project Manager gives, and every Project Manager
launcher, names `--model claude-opus-5.5 --reasoning-effort max --context long_context`
explicitly (`PMD-20261108-003`).

`PMD-20260930-003` records the user-level reinstall boundary: new sessions
load hook configuration, matcher, and environment, while a registered
running session can execute an atomically replaced hook script body on its
next originally matched call without gaining new matcher coverage. Agent and
skill reread behavior in running sessions is unknown. Install, reinstall, and
uninstall are recommended only while governed sessions are idle; no process
scanner or acknowledgement flag is used. On 2026-10-01 the responsible human
stated exactly `"there is no other running session"` as point-in-time
evidence only. Recheck immediately before execution; PMR-108 actions still
require fresh same-turn confirmation.
The responsible human later reported the exact governance `install && check`
command completed on `lx2` (`"done above"`, 2026-10-01, at the earlier
`lx2` location). That install was stale after the 2026-10-23 relocation and
was replaced by a logged install whose `check` passed every line
(`PMD-20261023-001`). On `l1` the responsible human reported the install
done on 2026-10-13; its script was modified afterwards, and `check` was
not re-run there until 2026-11-16, after the 2026-10-25 return
(`PMD-20261025-001`). On
`lx2`, canonical from 2026-11-10 to 2026-11-15, the installed hook matched
the repository source, the human reported `check` done, and the human's
backup run logged it passing at 2026-11-10T08:57:46Z
(`PMD-20261110-001`). On `l1`, canonical again since 2026-11-15, the
human-run `check` passed every line on 2026-11-16T05:36:55Z
(`PMD-20261115-001`). After the hook source changed under
`PMD-20261201-001`, the human reinstalled it on `l1` at
2026-12-01T21:58Z, with no other session running, and reported that
`check` passed. After the 2026-12-15 removal of the notes symlink
(`PMD-20261215-001`), the human reinstalled and checked it again on `l1`
at 2026-12-16T01:18Z and reported it done; the installed configuration no
longer names the retired path. A Beryllium session was open then; under
`PMD-20260930-003` it keeps whatever configuration it loaded at start until
it restarts (`PMD-20261216-001`). After the hook source gained
`gpt-6.3-astra` (`PMD-20261201-001`), the human reinstalled it on `l1` on
2026-12-18 and reported it done (`done gov hook`). `HANDOFF.md` records
this status. The
Project Manager reads such logs but did not run either mode against real
user configuration or establish install-time session state. User-level
hook state is per workstation
(`PMD-20261011-001`): the human-run `check` reports it, `install` renders it
from this repository, and `HANDOFF.md` records the current status;
`REHYDRATE.md` is the full workstation procedure. Until `check` passes on
the current workstation, the SOP is followed by passing `claude-opus-5.5` /
`max` / `long_context` explicitly; a hook installed before
`PMD-20261201-001` denies every other model.

Every repository write also requires a fresh coordination check. The acting
agent checks worktree state and active-session evidence first; user reports,
handoffs, dirty state, and active session artifacts all block concurrent
writes. A clean tree alone is not a lock grant.

## Safety boundary

The agent writes only:

- inside this repository;
- to the Project Manager-owned parent-root artifacts named in
  `AGENT-INTERFACE.md`, including tracked symlink objects and `.gitignore`;
  and
- inside a carry-eligible component, only to carry a recorded request under
  the standing carry authority
  `records/decisions/PMD-20260904-003-standing-carry-authority.md`, in three
  classes: queue status edits in that component's `outbox/pm-queue.md`,
  metadata-only source-index entries in the owner's designated index, and
  Project Manager-role wording in its Markdown interface, collaboration,
  research-source, and handoff documents. Each carried write needs a clean
  worktree and an open request, and is committed inside that component with
  the request identifier.

It never writes inside another component directory outside those classes,
never writes `helium-te-poc/` or `beryllium-hypervisor/` at all, never stages
component contents in the parent, never resets, cleans, or reconciles a
component worktree, and never retargets a tracked symlink without user
direction. Component outbox queues are consumed ledger-first: the three
`outbox/pm-queue.md` source-discovery files can produce class-1 status edits,
while `../analysis-workbook/outbox/helium-transfer-queue.md` is tracked
read-only and never edited by the Project Manager.

Direct Git is permitted against this repository and the parent root, and
inside a component only as `git -C <component>` `status`, `diff`, `log`,
`show`, `add <exact paths>`, and `commit` while carrying. Apart from the
standing coordination pushes and private component backups of
`PMD-20261127-001`, remote creation, push, tag, publication, and release,
for any repository, happen only after an explicit same-turn user
confirmation.

The agent never grants or infers acceptance, approval, sign-off, licensing,
publication, release, formal verification, hardware validation, or risk
acceptance. Those remain responsible-human gates.

Invoking a separately adopted component owner does not enlarge this agent's
write or execution boundary. The owner may create validated local work and
return commits under its own component rules. A private fast-forward backup
of its result is the Project Manager's, through `scripts/owner-auto.sh push`,
with unchanged expected tips and component-policy permission. Force,
tags, public pushes, remote mutation, publication, and release remain outside
the owner-worker control plane.

`PMR-073` is withdrawn by `PMD-20260918-003`; no Git-maintainer specialist or
authority exists. Component agents continue to use durable PM tasking/returns,
and existing repository ownership, operation prohibitions, active-session
locks, and human gates remain binding.

`PMR-076` is the planned OSS project-alignment skill/agent todo. It is not yet
implemented and grants no authority. It requires the responsible human's
`kcopilotd` project to be located and scoped before design begins; all
upstream/peer material remains read-only untrusted evidence, and licensing,
governance, adoption, redistribution, and release remain human decisions.

## Local requirements

The maintained helpers target the Beryllium Linux workstation and require Bash
4 or later, Git, and GNU userland tools including `awk`, `sed`, `grep`,
`sort`, `sha256sum`, and `mktemp`, plus util-linux `flock` and `script`.
Missing tools are reported as hard limitations; the agent never installs them
implicitly.

## Layout

```text
.github/agents/project-manager.agent.md      user-facing orchestrator
.github/agents/pm-auditor.agent.md           write-disabled consistency auditor
.github/skills/beryllium-project-management/ the coordination-turn procedure
AGENT-INTERFACE.md                           boundaries, inputs, outputs, gates
AGENT-ROSTER.md                              how every project agent is invoked and validated
HANDOFF.md                                   restartable Project Manager handoff
REHYDRATE.md                                 rebuild a workstation from Git: identities, clone layout, per-workstation Copilot setup, non-Git state
user-assets/skills/                          byte-identical copies of user-level skills the project requires (cross-repo-collaboration restored by hand per REHYDRATE.md; beryllium-publication-gate installed by scripts/publication-gate-setup.sh)
components/<component>.md                    one knowledge card per registered component
records/assurance/                           assurance-transfer records
records/decisions/PMD-YYYYMMDD-NNN-*.md      decision records
queue/LEDGER.md                              ledger-first dispositions of component queue rows
outbox/component-requests.md                 requests to component owners, each with a priority; three classes carried by the agent
outbox/owner-recovery/                       exact tracked dirty-recovery specifications
outbox/tasking/README.md                     contract for ignored generated per-component tasking views
outbox/OWNER-RUNBOOK.md                      only what the human alone can do, with exact steps (replaced each turn)
outbox/owner-edits/                          exact text of the recorded owner-side edits applied by the human-run helper
outbox/pmr128-visibility-audit.sh            HUMAN-RUN read-only PMR-128 visibility audit and workbook exposure facts; never executed by the agent
outbox/pmr129-workbook-split.sh              HUMAN-RUN PMR-129 workbook split preflight/execute; never executed by the agent
templates/owner-return.md                    component HANDOFF return shape for PMR/PML owner results
templates/owner-agent-response.md            live PM/owner response and guided-question shape
scripts/                                     maintained helpers (agent-run)
scripts/owner-actions.sh                     HUMAN-RUN owner-side pushes, fetches, recorded edits, artifact search; never executed by the agent
scripts/owner-auto.sh                        agent-run unattended owner sessions, verification, and fast-forward backups (PMD-20261127-001); never Beryllium
scripts/owner-session.sh                     HUMAN-RUN fail-closed ordinary-owner packet, consumed PMR-120 bootstrap bindings, and interactive Copilot CLI launch pinned to claude-opus-5.5 / max / long_context
scripts/owner-recovery.sh                    HUMAN-RUN exact dirty-state recovery packet, transcript, and Copilot CLI launch pinned to claude-opus-5.5 / max / long_context
scripts/publication-gate.py                  publication gate for public pushes (PMD-20261108-001); holds no denylisted entry; agent runs only its read-only modes
scripts/publication-gate-hook.sh             Git hook dispatcher installed by the setup script; pre-push runs the gate, every hook chains to the repository's own
scripts/publication-gate-setup.sh            HUMAN-RUN install/check/uninstall of the gate, dispatcher, skill, private denylist copy, and scoped includeIf entries
templates/                                   record and row templates
tests/validate-agent.sh                      component contract suite
```

## Maintained commands

```sh
bash ./scripts/inspect-components.sh components
bash ./scripts/inspect-components.sh fingerprint <component>
bash ./scripts/inspect-components.sh status
bash ./scripts/inspect-components.sh registry-check
bash ./scripts/inspect-components.sh quiescence
bash ./scripts/inspect-components.sh refs <component> [<ref>...]
bash ./scripts/pull-queues.sh list
bash ./scripts/pull-queues.sh check
bash ./scripts/pull-queues.sh edits
bash ./scripts/project-tasking.sh generate
bash ./scripts/project-tasking.sh check
bash ./scripts/project-tasking.sh resolve <component-or-workspace-path>
bash ./scripts/project-tasking.sh dispatch <component> <PMR-NNN>
bash ./scripts/owner-session.sh prepare <component> <PMR-NNN>...
bash ./scripts/owner-session.sh launch <component> <PMR-NNN>...
bash ./scripts/owner-recovery.sh prepare <component> <PMR-NNN>
bash ./scripts/owner-recovery.sh launch <component> <PMR-NNN>
bash ./scripts/maintenance-reservation.sh hold -- <command>
bash ./scripts/new-record.sh decision <slug>
bash ./scripts/validate-pm.sh
bash ./tests/validate-agent.sh
python3 -I -B ./scripts/publication-gate.py check --remote origin
python3 -I -B ./scripts/publication-gate.py audit --repo <repo> --denylist ../.publication-gate/denylist [<ref>...]
python3 -I -B ./scripts/publication-gate.py scan-worktree --denylist ../.publication-gate/denylist
python3 -I -B ./scripts/publication-gate.py self-test
git diff --check
```

Every mode of `inspect-components.sh` and `pull-queues.sh` is read-only and
runs Git in a sanitized environment without hooks, credentials, or network
access. `inspect-components.sh quiescence` reports PMR-108 automated
preconditions only: it enumerates every linked worktree of the parent and
each registered repository, including ignored and outside-workspace paths,
and fails closed on any absent, prunable, or dirty worktree, registry drift,
queue or tasking failure, held owner-session writer lock, or global
maintenance reservation held without this session's marker (a free
reservation is reported, not failed). Its exit 0 never establishes
quiescence: active-session reports, a held reservation, and same-turn human
confirmation remain required. `new-record.sh` writes only under `records/decisions/`. Carried
writes inside components are made by the agent itself, never by these
scripts.

`project-tasking.sh generate` writes only ignored local projections under
`outbox/tasking/`, after confirming the authoritative request table is
committed and the parent `SOT.md` anchor is a readable regular file. Every
view and dispatch packet records `workspace://SOT.md` and its SHA-256.
`check`, `resolve`, and `dispatch` fail closed unless the view records the
current Project Manager commit, exact committed request blob, and current
anchor hash. From either a direct checkout or tracked workspace symlink, run:

```sh
bash "${PWD%/*}/project-manager/scripts/project-tasking.sh" resolve .
```

`PMD-20260915-008` makes the natural-language startup contract explicit:
`check Project Manager tasking` means run that exact resolver from the
logical workspace entry. An agent must stop on failure; it must not search
session history, task databases, background agents, prior chat, or memory as
a fallback. Every registered component has adopted this startup and the
SOT anchor.

From the workspace root, use
`bash ./project-manager/scripts/project-tasking.sh resolve <component>`.
Tracked-symlink owners verify `pwd` versus `pwd -P` and use the documented
`PM_TASKING_ROOT` / `PM_TASKING_WORKSPACE` inputs when the logical entry is
not preserved. Generated rows show `Assigned to` so cross-named requests are
not mistaken for owner assignments.

## Ordinary owner sessions (human-run)

The Project Manager starts ordinary owner sessions itself, unattended, with
`scripts/owner-auto.sh run` (`PMD-20261127-001`). The launcher below is the
human's own, for Beryllium, for OS-security without the human's yes, or for
work the human wants to do in a component. Do not copy or reconstruct owner
prompts. Run one exact command from the workspace root:

```sh
bash ./project-manager/scripts/owner-session.sh launch <component> <PMR-NNN>...
```

The launcher requires clean current PM tasking and a clean component, writes a
private revision-bound packet under `project-manager/scratch/owner-sessions/`,
and starts interactive
`copilot --no-auto-update --yolo --model claude-opus-5.5 --reasoning-effort max --context long_context`
(`PMD-20261108-003`) with a short packet path/hash/HEAD prompt. `prepare` performs the same checks without launching.
Only `launch` holds the per-component `flock` writer reservation through the
Copilot process; `prepare` reserves no writer. Both `owner-session.sh` and
`owner-recovery.sh` launches also hold a shared lock on the PMR-108 global
maintenance reservation and are refused while it is held.
The Project Manager agent never executes `owner-session.sh` for live owner
work; maintained validation uses only sandbox state and a Copilot stub. The
helper writes no component file before Copilot starts, invokes no hidden owner
worker, grants no gate, and performs no push. The human starts the real
command and answers only genuine unresolved gates.

Every syntactically valid prepare/launch maintains one mode-`0600`,
fixed-field preflight state file under ignored
`project-manager/scratch/owner-sessions/preflight/`. Its exact fields are
schema, UTC timestamp, mode, component, selected agent identifier, selected
request IDs, bootstrap yes/no, current stage, result, and a fixed sanitized
reason. It contains no environment values, command output, URLs, credentials,
component content, user input, or Copilot transcript. An absent log means the
launcher did not reach validated preflight logging, for example because it
stopped during usage/argument parsing or could not create private scratch; a
`launching` result means the launcher reached the Copilot `exec`, not that
Copilot started or that owner work completed.

One narrow bootstrap installed the pre-adoption threat-modeler hidden-owner
candidate, and one exact correction binding aligned standard V1. Both PMR-120
bindings are consumed and remain unusable; request closure and component-HEAD
drift fail closed. Ordinary packets retain mandatory resolver execution, and
the former PMR-064/117 tuple still fails closed. Neither binding granted
direct Project Manager launch, generic fallback, push, gate, or precedent for
another component.

The consumed original bootstrap packet carried scope-review steering
`resume-threat-owner-rollout-20261002-06`. The reviewer saw source request
blob `9c289ab88a4202efb20e5e88ae994f6572c59a75` before PMR-120 existed; the
Project Manager applied its required changes and bound the exact resulting
row through applied request blob
`7508420cd5a91239eb77bdc2198d15c133dbf91f`, SOT SHA-256
`5ccaf1d8a7f4a11a5169595a7744d36b99d6641c6d99cc24f1215aeefe4c1a68`,
and threat-modeler HEAD `c4126b6`. The exact envelope adds only
maintenance-only hidden-owner registration in six named component paths.
It does not change either existing user-facing profile beyond registration,
run package scaffolding or threat discovery, use delegation or web, perform
PMR-064/117, or change a model, queue, outbox, remote, risk decision, or gate.
Unavailable scope-review/collaboration mechanisms are not blockers for
unchanged execution; any replan, new direction, envelope exit, or substantive
sibling research/analysis use stops. The task permits validated local
work/return commits and prohibits push. Static profile/tests do not prove
native discovery or isolation. They also did not detect that the delivered
live response format diverges from `templates/owner-agent-response.md`.
`PMD-20261003-001` recorded the gap and `PMD-20261003-002` selected standard
V1. `PMD-20261003-003` closes adoption while deferring the native handshake
and direct dispatch under the return-to-hypervisor priority.

The re-armed correction packet carries review
`threat-owner-standard-v1-correction-20261003-09`, verdict `adjust`,
authority `steering_only_no_approval_or_human_gate`, reviewed source request
blob `0d7e84201e160c94080055fec121ff2dbf5540a8`, applied request blob
`b6160d3130163ede106141c8cb9494222e16186d`, unchanged SOT SHA-256
`5ccaf1d8a7f4a11a5169595a7744d36b99d6641c6d99cc24f1215aeefe4c1a68`,
and baseline threat-modeler HEAD
`bbbc5349943c3a7d64ced24f19f90d6e0c50ea06`.

`bash ./scripts/maintenance-reservation.sh hold -- <command>` is human-run
only: it takes that reservation exclusively (refused while any owner launch
runs), exports `PM_MAINTENANCE_RESERVATION=held`, and runs the command, normally
the Project Manager PMR-108 rollout session. It does not block
`owner-actions.sh`, hidden owner workers, or non-instrumented sessions, and
grants no gate or write authority.
The Project Manager agent also never executes
`maintenance-reservation.sh` for live work; maintained validation exercises
it only in sandbox state.

## Closed dirty owner recovery (human-run)

Ordinary owner launch intentionally refuses a dirty component. When the
responsible human confirms the prior owner session closed and the Project
Manager records one exact preserved dirty state under `PMD-20260926-004`, run
the request-specific recovery command from the workspace root:

```sh
bash ./project-manager/scripts/owner-recovery.sh launch <component> <PMR-NNN>
```

The launcher requires a committed `outbox/owner-recovery/<PMR-NNN>.tsv`, one
visible directly assigned request, exact branch/HEAD/porcelain-status
agreement and tracked full-index binary-diff SHA-256, current clean PM
tasking, no merge conflict or untracked path, and the shared per-component
writer lock. It preloads the exact packet into interactive
Copilot and records a terminal transcript plus before/after state under
ignored `scratch/owner-recoveries/`. The Project Manager agent never runs
this helper. It writes no component file before Copilot starts and never
cleans, stashes, resets, stages, commits, pushes, or changes a remote.
Recovery supplies coordination, not retroactive authority for dirty content;
missing component authority returns a blocked owner result. The transcript is
private ignored scratch and may contain sensitive interactive output; never
quote secrets or private locators from it into durable records.

## Owner actions (human-run)

`scripts/owner-actions.sh` performs owner-side actions for the responsible
human. The agent never executes it, in any mode; it makes the coordination
pushes and private component backups itself instead (`PMD-20261127-001`).
Run it from this directory; dry-run first:

```sh
bash ./scripts/owner-actions.sh --plan            # read-only: reachability, outgoing commits, what would run
bash ./scripts/owner-actions.sh                   # review, then y/N per push, then fetch + restart snapshot
bash ./scripts/owner-actions.sh --yes             # same without prompts (a dirty worktree is still skipped)
bash ./scripts/owner-actions.sh --apply-edits     # also: the exact recorded owner-side edits (outbox/owner-edits/), diff, y/N, commit in the component
bash ./scripts/owner-actions.sh --only files_search --files-search --files-root <dir>   # only: read-only retained-artifact search; skips GitHub/push preflight
bash ./scripts/owner-actions.sh --fvr-backup      # also: create beryllium-project/formal-verification-research (private), add remote backup, push -u backup main
bash ./scripts/owner-actions.sh --sr-backup       # also: create beryllium-project/security-reviewer (private), add remote origin, push -u origin main (PMR-021)
bash ./scripts/owner-actions.sh --helium-branches --helium-only helium-te-fv,helium-te-h7-approved
bash ./scripts/owner-actions.sh --help            # steps, flags, exit status
```

The helper checks remote tips but not visibility, and a push to a public
repository publishes. `beryllium-project/project-manager` stays public by the
responsible human's decision (`PMD-20261012-001`), and so do
`beryllium-project/threat-modeler` and `beryllium-project/security-reviewer`
(`PMD-20261012-002`; security-reviewer was replaced on GitHub and public
again since 2026-11-10, `PMD-20261110-002`). So `push_pm`, `push_tm`, and
`push_sr`, which the
default and `--yes` runs include, publish the commits they push; add
`--skip push_pm,push_tm,push_sr` unless you intend that.

The helper permits the parent push only when public `project-manager/main`
is exactly at the local Project Manager revision and the committed parent
registry names that revision. It also skips `push_pm` whenever `HANDOFF.md`
carries a coordination push hold marker line or cannot be read; no hold is
active since the `PMD-20261215-001` hold ended (`PMD-20261216-002`).

Default steps: `preflight`, `review`, `push_awb` (analysis-workbook),
`push_tm` (threat-modeler), `push_xrv` (cheri-hypervisor-research to its current
tracked active `origin`), `push_osr`
(osr-claude), `push_fvr` (formal-verification-research `main -> backup` when
the component and remote exist),
`push_sr` (security-reviewer `main -> origin`, once that remote exists),
`push_pm` (this repository to `origin`, the parent to `upstream`),
`fetch_snapshot`. Opt-in: `apply_edits` (`--apply-edits`), `push_fvr` remote
creation (`--fvr-backup`), `push_sr` remote creation (`--sr-backup`),
`push_helium` (`--helium-branches`), `files_search`
(`--files-search`). Every push is a fast-forward verified afterwards with
`git ls-remote`; nothing is ever forced; a component file is changed only by
`apply_edits`, only to the exact text recorded in `outbox/owner-edits/`, only
in a clean worktree, after the diff and a `y`, and never in `helium-te-poc/`
or `beryllium-hypervisor/` (`records/decisions/PMD-20260906-001-owner-edits-and-request-priorities.md`).
The run ends with the open requests by priority; `outbox/OWNER-RUNBOOK.md` has
the exact steps for what only the human can do. Logs go to
`scratch/owner-actions/` (ignored).
Afterwards, start a Project Manager session and say what the run did.
Every push step first runs the publication gate's read-only `check`
(`PMD-20261108-001`) and refuses on a finding, on undeterminable visibility,
or while the gate is not installed; there is no override.

PMR-105 used a separate one-request script rather than the generic helper.
The exact private topic fast-forward completed on 2026-09-29 and is closed by
`PMD-20260929-002`, now in the CHERI-notes archive
(`records/archive/cheri-riscv-notes/`). Its one-off helper
was removed when the component left Beryllium Project Manager coordination;
there is no active CHERI-RISC-V notes backup path here.

## Publication gate (human-installed)

Every push to a public remote from a Beryllium repository passes the
publication gate (`records/decisions/PMD-20261108-001-public-push-publication-gate.md`);
private pushes are outside it. Install and check it once per workstation,
from the workspace root:

```sh
bash ./project-manager/scripts/publication-gate-setup.sh install
bash ./project-manager/scripts/publication-gate-setup.sh check
```

`install` copies `scripts/publication-gate.py`, the hook dispatcher
`scripts/publication-gate-hook.sh`, the user-level skill
`user-assets/skills/beryllium-publication-gate/SKILL.md`, and the private
denylist from the parent's `.publication-gate/denylist` (mode 0600) under
`~/.config/beryllium/publication-gate/` and `~/.copilot/skills/`, then adds
global Git `includeIf` entries (one `gitdir:` per workspace root and
`hasconfig:remote.*.url:` for the `beryllium-project` and
`agentic-os-research` organisations) that point `core.hooksPath` at the
dispatcher. The dispatcher runs the gate at `pre-push` and chains every
listed hook to the repository's own hook. A public remote is scanned for
every denylist entry in plain, separator-tolerant, reversed, ROT13, escaped,
character-code, hex-byte, and base64 forms across contents, file names,
commit messages, identities, tag text, and ref names; a finding,
undeterminable visibility, or a missing denylist refuses the push. Output
never prints matched text. Each component adopts the trigger phrase
`check publication gate` through its own request (`PMR-141`..`PMR-150`).
`git push --no-verify` and other hook bypasses are prohibited for public
remotes. A visibility change to public or a new public repository needs
`audit --all-refs` after a full fetch, because `check` covers only the
pushed refs and passes a private remote that is not recorded public
unscanned; `audit --remote <remote>` shows what a public
remote serves now and fails closed when a live tip is absent locally. A
recorded public repository made private for containment is still scanned
as public, and `audit --remote` refuses it (`PMD-20261108-002`).
Every setup run logs under the ignored `scratch/publication-gate-setup/`.
Passing the gate is not publication approval. The Project Manager never runs
`install` or `uninstall` against real user configuration; the maintained
tests use a sandbox copy.
