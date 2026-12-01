# Agent roster

How every Beryllium project agent is invoked, what it consumes and produces,
where it may write, and how it is validated. This roster and the cards under
`components/` hold stable facts only (`PMD-20261127-001`): observed state
(branch, commit, ahead/behind, dates, past sessions) lives only in the parent
registry `../COMPONENTS.md`, and open requests only in
`outbox/component-requests.md`. Entries are replaced when a fact changes,
never extended with earlier history; Git keeps the history. The Project
Manager runs no component command itself; owner sessions run component
checks under their own rules.

## Startup, tasking, and returns

Each component is an independent Git repository; start Copilot CLI there and
select the agent, or load it with `/add-dir <directory>` from the parent
root. Owner work starts from the component's card and its open rows in
`outbox/component-requests.md`. Every owner entry point must map
`check Project Manager tasking` and obvious case/singular/plural variants to
this command, run from the registered workspace entry:

```sh
bash "${PWD%/*}/project-manager/scripts/project-tasking.sh" resolve .
```

The generated view is discovery only and fails closed when its PM commit or
request-table snapshot is stale; views and dispatch packets also bind
`workspace://SOT.md` by SHA-256 and fail closed if it is absent, symlinked,
or changed (PMR-108). Resolver failure stops; agents never search session
history, task/todo databases, background agents, prior chat, or memory for a
PMR fallback (`PMD-20260915-008`). For an allow-listed orchestrator the
resolver is startup discovery outside any package, not target execution: it
needs no package approval or target command runner and admits no other
command.

Owners return results with `templates/owner-return.md` in a `Project Manager
return` section of the handoff named below, which the Project Manager
verifies before anything closes; neither writes the other's repository
(`PMD-20260914-002`). Before substantively using sibling research or
analysis, an owner loads `cross-repo-collaboration`, reads the source's
`COLLAB.md` when present, and writes the source only within an explicit
guest budget, otherwise reporting the use through the source owner and the
Project Manager (`PMD-20260917-001`). Agents check worktree and
active-session signals before writing; user statements and handoffs can
establish an active session even when Git is clean.

## Publication gate

Before any push to a public remote, public repository creation, visibility
change, or public release, pull-request, issue, or wiki text, agents follow
the user-level `beryllium-publication-gate` skill (`PMD-20261108-001`),
which each component maps to `check publication gate`. With the installed
`<gate>` at `~/.config/beryllium/publication-gate/bin/publication-gate`,
`python3 -I -B <gate> check --repo . --remote <remote>` precedes a push, and
`python3 -I -B <gate> audit --repo . --all-refs`, after fetching every ref
that will become visible, tags included, precedes public creation or a
visibility change. Agents run it where their allowlist admits it and
otherwise give the commands to the human. Every command stops on exit 1 or
2; agents never bypass hooks and call a non-public model `unlisted` with
nothing else said about it. On a workstation where the human ran
`scripts/publication-gate-setup.sh install`, a global pre-push hook gates
every public push; elsewhere only `owner-actions.sh` and
`owner-auto.sh push` do.

## Models

Project-wide model and review practice follows the multi-model SOP
`PMD-20261201-001`, recorded from the responsible human's 2026-12-01
statement; it supersedes the one-model rule of `PMD-20261006-001`. The
default for every orchestrator, agent, sub-agent, and task is
`claude-opus-5.5` with reasoning effort `max` and context tier
`long_context`. When the responsible human or a repository's own settings
request it, harness, coding, review, security review, architecture,
planning, and design work may use `claude-fable-5.2`, `claude-fable-5.1`,
`gpt-6.2-sol`, `gpt-5.6-sol`, `gpt-6.2-astra`, or `gemini-4-neon`.
Mechanical tasks may use `mai-code-2`, `gpt-6-luna`, or `gpt-5.6-luna`;
`gpt-6-luna` is their default, used as appropriate. The SOP also admits
`unlisted` models, and only the private parent note
`../.publication-gate/model-sop-20261201.md` records which work an
`unlisted` model may do. Every model runs at its maximum reasoning effort and
context tier, with no silent fallback: an unavailable model or maximum
stops work for a report. A code or security review defaults, as
appropriate, to a different model family from the work it reviews, and
complex coding and planning get one review round, with no iteration loop.
Separate scope reviews stay retired, and a deep security review runs only
on explicit responsible-human request. The model, review, and effort rules
of `PMD-20260915-007`, `PMD-20260916-001`, `PMD-20260930-001`,
`PMD-20260930-002`, and `PMD-20260930-005` stay superseded. Every Copilot
CLI launch given here names the default's three settings
(`PMD-20261108-003`); the tables below show each component's model pin.

The human-installed user-level hook matches `task|run_dynamic_workflow`
inside the Beryllium workspace. It fills an absent, null, or empty `model`
with `claude-opus-5.5`, and an absent, null, or empty `reasoning_effort` or
`context_tier` with the selected model's maximum, through `modifiedArgs`;
it denies a model the SOP does not name and any effort or context tier
other than the model's maximum, and still denies in-scope
`run_dynamic_workflow`. `unlisted` models reach it only through the
installer's private parent table. Because it fills an omitted `model` with
the default, an in-scope launch uses another model only when the launch
itself names it; a model chosen only by an agent profile or a `/subagents`
preference is replaced. Under `PMD-20260930-003`, new sessions
load its configuration, matcher, and environment; a running session may
execute a replaced hook script body at its next originally matched call but
gains no new matcher from replacement alone, and agent/skill reread
behavior is unknown. Hook state is per workstation (`PMD-20261011-001`):
the human-run `check` reports it, `install` renders it from this
repository, and `HANDOFF.md` records the current status; until `check`
passes on the current workstation, pass explicit `claude-opus-5.5` / `max`
/ `long_context` on task launches. Direct custom-agent sessions,
SDK-started workflows, out-of-scope worktrees, disabled hooks, hook
timeout, and non-Copilot tooling remain outside or beyond this enforcement.

## Agent components

| Component | Agents | Skill | Output; owner return | Outbound queue | Write boundary | SOT / tasking startup |
| --- | --- | --- | --- | --- | --- | --- |
| `project-manager/` | `project-manager` (user-invocable orchestrator); hidden `pm-auditor` (read, search; one consistency pass); both pin `claude-opus-5.5`; the former scope-review specialist is retired | `beryllium-project-management`; the former scope-management skill is retired | `HANDOFF.md`, `components/`, `records/`, `queue/LEDGER.md` | `outbox/component-requests.md` (to component owners) | Own repository, Project Manager-owned parent-root artifacts, carried requests in the three classes of `PMD-20260904-003` (never `helium-te-poc/` or `beryllium-hypervisor/`), and component pushes only through `scripts/owner-auto.sh push` | Active in Project Manager and parent-root instructions |
| `analysis-workbook/` | `analysis-workbook` (user-invocable); hidden `analysis-workbook-owner` (PM-invocable, no `ask_user`); write-disabled `analysis-evidence` (read, search); all pin `claude-opus-5.5` | `beryllium-analysis` (direct-human and PM-mediated owner modes) | `sessions/AWB-YYYYMMDD-NNN-*/`; generated `WORKBOOK.md`; returns in `HANDOFF.md`, plus `OWNER_AGENT_RESPONSE_V1` from the hidden owner | `outbox/pm-queue.md` (`PMQ-NNN`); read-only-tracked `outbox/helium-transfer-queue.md` (`HET-NNN`); maintainer-mirrored `outbox/collaboration-requests.md` (`CRQ-NNN`) | Own repository only; the hidden owner's local Git is limited to inspection, exact-path staging, and validated local work and return commits | Active; hidden-owner packets also bind the anchor |
| `threat-modeler/` | `threat-modeler` (user-invocable); `threat-model-maintainer` (maintenance, validation, explicitly authorized Git delivery, gate commands); hidden `threat-modeler-owner` (adopted, no `ask_user`; not native-handshaken or PM-invocable); write-disabled `threat-evidence` (read, search), `threat-research` (read, search, web), `threat-model-review` (read, search); all six pin `claude-opus-5.5` | `beryllium-threat-modeling` | `models/TM-YYYYMMDD-NNN-*/`; generated `THREAT-MODELS.md`; returns in `HANDOFF.md` | `outbox/pm-queue.md` (`DISC-NNN`) | Own repository only; `origin` is public, so every push publishes | Active; adopted-owner packets also bind the anchor |
| `security-reviewer/` | `security-reviewer` (user-invocable; direct sessions stay outside the task hook); write-disabled `security-evidence`, `security-research`, `security-finding-review`; all four pin `claude-opus-5.5` | `beryllium-security-review` | `reviews/SR-YYYYMMDD-NNN-*/` (each with `review-manifest.json`), `syntheses/SRS-YYYYMMDD-NNN-*/`; generated `SECURITY-REVIEWS.md`; returns in `HANDOFF.md` | `outbox/pm-queue.md` (`SRQ-NNN`, kinds `source` and `owner-action`) | Own repository only; target execution is approval-gated; gate commands are the human's; `origin` is public, so every push publishes | Active |
| `provenance-review/` | `provenance-review` (user-invocable); write-disabled `provenance-code-lineage` (read, search) and `provenance-research` (read, search, web); no hidden owner; all three pin `claude-opus-5.5` | `provenance-analysis` | `reviews/PRV-YYYYMMDD-NNN-*/` with generated `html/`; returns in `HANDOFF.md` | none | Own repository only; ordinary sessions may run the gate commands, while the orchestrator gives them to the human and no agent pushes; `origin` is public, so every push publishes | Active |

## Components without a user-invocable agent

None of these has an outbound queue; owner sessions follow the component's
own instructions and return in the handoff named here.

| Component | Agent material; owner return | Maintained check surface | Who runs it; write boundary | SOT / tasking startup |
| --- | --- | --- | --- | --- |
| `beryllium-hypervisor/` | Skills `helium-documentation`, `human-review-summary`, `project-snapshot`, `reviewable-turn-summary`; `.github/copilot-instructions.md`, which states its own session, sub-agent, and review model rules; no owner profile; returns in `planning/HANDOFF.md` | `./be status`, `./be model-check`, `./be check`, `./be docs-check`, `./be evaluate`, `./tests/r8/run-make.sh r8-check`; milestone lines document their own checks | The responsible human's own sessions; the Project Manager starts none, never writes there, and observes it by lock-free status only. Beryllium is accepted through R7. Beryllium R8-H0 is a committed candidate and is not accepted; H1-H4 are not authorized; K3 hardware is `NOT RUN`. Reconciling component-side acceptance records is deferred or open (`PMD-20260925-001`) | Active (SOT-first startup, fail-closed tasking contract) |
| `helium-te-poc/` | Skill `helium-documentation`; `.github/copilot-instructions.md`; no model pin; returns in `HANDOFF.md` | `./he check`, `./he test`, `./he docs-check`, `./he evaluate` | Owner sessions on the private `for-review` line, never the `public` remote; never written by the Project Manager, which backs `for-review` up to the private `origin` (`PMD-20261127-004`). Helium is a review-and-test proof of concept and is not formally verified or hardware validated | Active |
| `formal-verification-research/` | `.github/copilot-instructions.md`; `COLLAB.md` guest protocol; no model pin; returns in `HANDOFF.md` | `git diff --check`; `bash tests/check-publication-gate.sh` | Owner sessions; the Project Manager carries classes 2 and 3 | Active |
| `osr-claude/` | Copilot skill `.github/skills/os-security-research/`; `.github/copilot-instructions.md`; no model pin; returns in `HANDOFF.md` | `tools/md-to-html.sh --check`; `bash tools/check-agent-contract.sh`; `git diff --check` | Owner sessions under the responsible human's yes of 2026-11-27 for this repository (`PMD-20261127-003`); carries only after asking first; nothing opens `sources/restricted-microsoft/` | Active |
| `cheri-riscv-notes` | `.github/copilot-instructions.md`; `CONTRIBUTING.md`; `meta/decisions.md`; no model pin; returns in `meta/handoff.md` | `node --check` on each `automation/*.mjs`; `node automation/validate-project-tasking.mjs`; `node automation/validate-corpus.mjs`; `node automation/build-wiki.mjs` into a temporary directory; `git diff HEAD --check` | Owner sessions; class-3 carries only; a reference enters the bibliography only with the responsible human's D4 approval, and D5 (licensing, redistribution, publication) is the human's | Active |
| `cheri-hypervisor-research` | `.github/copilot-instructions.md`; `COLLAB.md`; `review-log.md`; no model pin; returns in `HANDOFF.md` | `python -m mkdocs build --strict`; `python -m unittest discover -s tests`; `git diff --check` | Owner sessions; class-3 carries only, source intake request-only; publication is blocked on the responsible human's disclosure decision | Active |
| `communications/` | `.github/copilot-instructions.md`, with its own session configuration; `README.md`; no custom agent or skill; returns in `HANDOFF.md` | The workstation phrasing checker its README names, on public-safe copy before each commit (outside every repository); `bash tests/validate-agent.sh` | Owner sessions, which also take class-3 wording because its phrasing check precedes every commit; the Project Manager backs up `main` to the private `origin` (`PMD-20261127-004`); every other push, submission, and publication is the human's, with consent at the time | Active |

## Invocation and validation

Each card under `components/` gives its component's launch and validation
commands. From `project-manager/`:

```sh
# Copilot CLI: copilot --model claude-opus-5.5 --reasoning-effort max --context long_context --yolo, then /agent project-manager
# Human-only user-level read-only check, then install only while governed
# sessions are idle (per workstation; see REHYDRATE.md, PMD-20261011-001):
# bash ./scripts/beryllium-governance.sh check
# bash ./scripts/beryllium-governance.sh install && bash ./scripts/beryllium-governance.sh check
bash ./scripts/inspect-components.sh status
bash ./scripts/pull-queues.sh check
bash ./scripts/owner-auto.sh sessions   # standing automation (PMD-20261127-001)
bash ./scripts/validate-pm.sh
bash ./tests/validate-agent.sh
git diff --check
# Read-only gate with the private parent denylist: this tree, then a component's public view.
python3 -I -B ./scripts/publication-gate.py scan-worktree --repo . --denylist ../.publication-gate/denylist
python3 -I -B ./scripts/publication-gate.py audit --repo ../<component> --remote origin --denylist ../.publication-gate/denylist
```

## Orchestration rules

- Work is a `PMR-NNN` request in `outbox/component-requests.md`. The
  Project Manager carries the three classes of `PMD-20260904-003` itself
  (queue status edits, metadata-only source-index entries, Project
  Manager-role wording), committing inside the eligible component with the
  request identifier; every other request goes to an owner session it starts
  under `PMD-20261127-001`, or to an adopted hidden owner, and only
  otherwise to the human. It never writes a component's `inbox/`,
  `helium-te-poc/`, or `beryllium-hypervisor/`.
- It starts an ordinary owner session itself, unattended, with
  `scripts/owner-auto.sh run` when admission holds (never Beryllium;
  OS-security only after the responsible human's yes; no open session or
  writer lock; a clean worktree or only earlier changes; one writer per
  repository, at most four sessions) and closes nothing before
  `scripts/owner-auto.sh verify` and the handoff confirm the result. Only
  for Beryllium, OS-security without that yes, or the human's own work does
  it give the human one exact `bash ./project-manager/scripts/owner-session.sh
  launch <component> <PMR-NNN>...` command, never prompt text. That
  human-run helper checks tasking and component state, writes the packet
  under ignored PM scratch, and launches interactive
  `copilot --no-auto-update --yolo --model claude-opus-5.5 --reasoning-effort max --context long_context`
  (`PMD-20261108-003`); the Project Manager never uses it for live owner
  work, and maintained tests use only sandbox state and a Copilot stub.
  Several PMRs share such a session only when the responsible human selected
  them, each keeping its own scope and evidence.
- For a dirty component whose session liveness may be unknown, it posts one
  exact PMR, removes competing rows, and regenerates the resolver view, so
  the owner retrieves the sole row through `check Project Manager tasking`;
  it never asks the human to copy, translate, select, or relay a prompt, and
  never launches a second writer. If the responsible human confirms the
  previous session closed, `PMD-20260926-004` permits a separate human-run
  `owner-recovery.sh` launch from a committed exact-state specification
  (shared writer lock, sole PMR preloaded, transcript and state log under
  ignored PM scratch, no retroactive content authority); the Project
  Manager never executes it.
- After verifying a result, it backs up the checked-out branch with
  `scripts/owner-auto.sh push`: fast-forward only, only to a remote the
  gate's anonymous probe finds private, never for Beryllium or a branch
  without an upstream, and, where a component's own rules bar an automated
  push, only with the responsible human's words for that push
  (`PMD-20261127-002`); none does now, since communications and Helium
  changed their rules on the human's standing word (`PMD-20261127-004`),
  each for one branch (`main`; `for-review`), which the script pins.
  A public push, force push, tag, new remote or
  repository, visibility change, or publication is the human's, each
  confirmed on its own; given one public-push confirmation, it runs
  `scripts/owner-auto.sh push --public-confirmation` with the human's words
  after the gate's check passes. Fetches and the recorded owner-side edits
  (`outbox/owner-edits/`) are the human's, through
  `bash ./scripts/owner-actions.sh` (`README.md` "Owner actions";
  `outbox/OWNER-RUNBOOK.md` lists only what the human alone can do); the
  Project Manager never runs it and records its result in the next turn.
  The parent repository pushes to `upstream`, not the retired `backup` name.
- Every sibling orchestrator is declared `disable-model-invocation: true`, so
  no agent can invoke another agent's orchestrator; the human, or the
  Project Manager through `scripts/owner-auto.sh run`, starts each direct
  engagement. The narrow `<component>-owner` exceptions are hidden
  `analysis-workbook-owner` (PM-invocable, `PMD-20260918-002`) and
  `threat-modeler-owner` (adopted with `disable-model-invocation: false`,
  but not native-handshaken or PM-invocable, `PMD-20261003-003`), each
  separately named, tested, and `user-invocable: false`. No component agent
  may infer a generic Git-service authority (`PMD-20260918-003`).
- Under `PMD-20260917-002`, dispatch is limited to one exact PMR packet,
  four concurrent repositories, and one writer or reservation per
  repository; owner workers return human questions to the Project Manager
  and keep durable results in their handoff. The standing carry authority
  stays the fallback until a later human retain, narrow, or supersede
  decision.
- Agent outputs are evidence for coordination, never approval, acceptance,
  sign-off, publication, or release. When a sibling's agents, scripts, or
  interface documents change, replace the affected entries here and in its
  `components/<component>.md` card in the same coordination turn.
