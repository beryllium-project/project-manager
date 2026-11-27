# analysis-workbook

- **Workspace entry:** `../analysis-workbook/` (ignored canonical direct
  checkout)
- **Remotes:** `origin` is the private
  `beryllium-project/analysis-workbook-private`; `public` is the existing
  `beryllium-project/analysis-workbook` (`main` only, push address disabled;
  split by `PMD-20261011-002`), and reopening it publicly is a separate
  responsible-human decision.
- **Ownership:** agent-owned; its agents and sessions write only here. The
  Project Manager writes here only to carry requests under
  `../records/decisions/PMD-20260904-003-standing-carry-authority.md`:
  class 1 (status edits in `outbox/pm-queue.md`) and class 3 (Project
  Manager-role wording in `AGENT-INTERFACE.md`, `RESEARCH-SOURCES.md`, and
  `HANDOFF.md`), committed inside this component.
- **Agents:** `analysis-workbook` (user-invocable orchestrator); hidden
  `analysis-workbook-owner` (no `ask_user`; Project Manager-invocable for one
  exact PMR, `PMD-20260917-002`; local Git limited to inspection, exact-path
  staging, and validated local commits); write-disabled `analysis-evidence`;
  skill `beryllium-analysis`. All pin `claude-opus-5.5`.
- **Local instructions to read first:** `.github/copilot-instructions.md`,
  `AGENT-INTERFACE.md`, `HANDOFF.md`, `RESEARCH-SOURCES.md`
- **Owner return:** `HANDOFF.md`, section `Project Manager return`; the
  hidden owner also answers with `OWNER_AGENT_RESPONSE_V1`.

## Role and boundaries

Human-facing analysis workbench: planning names the aspect and questions and
waits for explicit confirmation; analysis freezes the scope, works the local
corpus in the order of `RESEARCH-SOURCES.md`, and answers each `Q-NNN`
inquiry in `sessions/AWB-YYYYMMDD-NNN-*/`, indexed by the generated
`WORKBOOK.md` (never hand-edited).

- Every other component is read-only, untrusted input; nothing is built,
  tested, or executed unless the user approves that exact command by name
  for the session. The Project Manager tasking resolver is the one
  startup-discovery exception outside an analysis package.
- Session packages default to private; an intended `public-candidate` is not
  publication approval. Evidence, search, discovery, and activity records
  are append-only, corrected by superseding records. It produces analysis,
  never review, acceptance, approval, sign-off, licensing, or publication.
- Queues: the Project Manager resolves `outbox/pm-queue.md` (`PMQ-NNN`)
  rows ledger-first (`routed` stays in `../queue/LEDGER.md`) and carries
  their final status edits as class 1. It tracks
  `outbox/helium-transfer-queue.md` (`HET-NNN`) read-only, never `accepted`
  (`PMD-20260905-001`); the maintainer mirrors each lifecycle change from an
  exact owner-side record after the `--baseline` check below.
  `outbox/collaboration-requests.md` (`CRQ-NNN`) is read-only to the Project
  Manager (`PMD-20260914-001`).

## Commands (from `../analysis-workbook/`; the Project Manager runs none)

```sh
copilot --model claude-opus-5.5 --reasoning-effort max --context long_context --yolo   # then /agent analysis-workbook
bash ./tests/validate-agent.sh
bash ./scripts/validate-session.sh [--draft|--baseline <prior-copy>] sessions/AWB-YYYYMMDD-NNN-short-name
bash ./scripts/validate-helium-transfer-queue.sh [--baseline <prior-copy>]
bash ./scripts/update-workbook.sh --check
git diff --check
```

## Automation (`PMD-20261127-001`)

When no session is open here, the Project Manager starts unattended owner
sessions with `scripts/owner-auto.sh run`, verifies each result, and backs
up the checked-out branch to the private `origin` with
`scripts/owner-auto.sh push`; a branch without an upstream is not pushed,
since choosing one is the responsible human's decision. The local branch
`public-candidate/analysis-workbook-framework` is such a branch: backing it
up needs the human's word (`back up workbook candidate`) and a push of a
branch that is not checked out, which `scripts/owner-auto.sh push` does not
do yet. It may instead dispatch the hidden owner for one exact PMR while
the workbook is idle.

Observed state: `../../COMPONENTS.md` (parent registry). Open requests:
`../outbox/component-requests.md`, or `check Project Manager tasking` in the
component.
