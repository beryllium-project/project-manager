# cheri-hypervisor-research

- **Workspace entry:** `../cheri-hypervisor-research` (tracked symlink to
  `../agentic-os-research/cheri-hypervisor-research`)
- **Ownership:** private research survey; agent-owned; the Project Manager
  maintains the parent symlink object and writes here only to carry requests
  under the standing carry authority `../records/decisions/PMD-20260904-003-standing-carry-authority.md`. XRV source intake remains
  request-only because its `review-log.md` contract requires owner-created
  review records and inbox notes; class 3 is limited to Project Manager-role
  wording
- **Agent:** none
- **Local instructions to read first:** `.github/copilot-instructions.md`,
  `HANDOFF.md`, `COLLAB.md`, `review-log.md`
- **Observed state:** the renamed tracked symlink resolves to local `main`
  (re-observed 2026-10-10 on `l1`, 2026-10-23 on `lx2`, and 2026-10-25 on
  `l1`) at PMR-115 owner work/return
  `7361de4138ad733be46e8a72608a779d24ae488a`, 0 behind / 1 ahead of
  last-fetched private active `origin/main` `5e7387a`. On `l1` at
  2026-10-25T22:49Z (`PMD-20261025-001`) it is dirty with 13 entries: the
  owner's uncommitted 2026-10-23 publication-preparation change set (four
  modified tracked files, including `HANDOFF.md`, and untracked licenses, a
  MkDocs wiki and its build configuration, tests, scripts, and a
  build-only workflow). The uncommitted handoff records the owner's
  2026-10-23 selection of CC BY 4.0 for original research and MIT for site
  tooling and authorization of commit, push, public visibility, and wiki
  publication "once ready", while withholding approval to disclose the
  existing content and history; publication is blocked on that disclosure
  decision, and no commit, push, or publication occurred. The two
  `review-inbox/*.pdf` files are now ignored by Git. The dirty tree is an
  owner coordination lock, blocks `owner-session.sh`, and, with the one
  local commit `7361de4`, is XRV work with no backup (`PMD-20261025-002`). Open P4 `PMR-131` (2026-10-12)
  and `PMR-135` (2026-10-25) ask the owner to triage workbook pointers
  PMQ-034..036 and PMQ-044, PMQ-050, PMQ-055, PMQ-061, and PMQ-069 under
  its review-log rules; P4 `PMR-152` (2026-11-10) adds twenty-three more. All three were blocked on `PMR-163` from 2026-11-25 until it closed on 2026-11-26. PMR-115 changes only
  `.github/copilot-instructions.md` and `HANDOFF.md`, binds startup path
  resolution to current SOT/registry state, and records dated path facts. The
  owner reports fingerprint/path review and `git diff --check` passed; this
  repository has no configured build, test, or lint toolchain. No fetch,
  push, remote, research, review-ID, source, collaboration, or publication
  state changed, and the owner reservation is released.
  The owner handoff also records a separate responsible-human
  authorization and push for the complete Bao-CHERI survey, reference,
  review-record, README, and handoff change set. The package pins public
  experimental code and an open-access thesis, labels it unreproduced,
  non-upstream, unreleased, and not a complete decomposed hypervisor, and
  changes no Project Manager queue or gate. Prior backup-only
  `PMR-075`, `PMR-092`, and `PMR-094` remain closed; `legacy-backup/main`
  remains `706e708`, `msft-inactive/main` remains `ca41490`, and
  `PMR-040`, `PMR-045`, `PMR-058`, and `PMR-072` remain closed.

## Role

Private CHERI-first hypervisor survey. It separates incoming material,
reviewed material, and durable provenance through `review-inbox/`,
`review-done/`, and `review-log.md`. Root `COLLAB.md` separately records
completed downstream consumption; it is not source intake. Reviewed
non-CHERI comparisons include Supervisor Domain Isolation / SmMTT.

## Boundaries and conventions

- Keep the focus CHERI-first and label non-CHERI systems as comparisons.
- Established results, architectural inference, and proposed future work must
  remain visibly distinct.
- Preserve the stable review IDs, status values, provenance history, and
  deletion rules in `review-log.md`.
- Historical IDs `REV-20260904-001..009` remain reserved. Their pointers are
  currently materialized as `REV-20260914-001..009` at `706e708`; this is a
  reconciliation, not identifier reuse or a reversal of historical ledger
  dispositions.
- `PMQ-017..020` entered as pointer-only `arrived` records
  `REV-20260914-010..013` at `d618935`. The owner handoff at `60d5ceb`
  reports all current review-log records incorporated; that later research
  state is not a Project Manager queue or source-admission decision.
- Guest agents follow the exact append-only budget in `COLLAB.md`; only the
  XRV owner integrates a `collab/*` branch.
- Update `HANDOFF.md` before every push from that repository and include the
  update in the pushed change set.

## Commands

No configured build, test, or lint toolchain at committed `7361de4`; the
owner's uncommitted 2026-10-23 change set adds a MkDocs wiki build and
focused tests, recorded in its uncommitted handoff.

## What the Project Manager may request

`PMR-146` (P2, `PMD-20261108-001`): adopt the project-wide publication gate:
a `Publication gate` instruction section, the trigger phrase `check
publication gate`, the gate command among the allowed commands, and a
contract test, returned without pushing. It lands before any visibility
change, which also needs the gate's `audit` of every ref; the uncommitted
publication-preparation change set is an owner lock.

`PMR-025` and `PMR-034` are closed by owner commits `706e708` and `d618935`.
The Project Manager may request owner review and disposition of
`REV-20260914-001..013` or report completed-use feedback through the
owner-controlled collaboration protocol. Nothing authorizes the Project
Manager to allocate or change review IDs, integrate guest branches, edit
research, or push. `PMR-039` is superseded because active private
`origin/main` preserves `d618935`. The later responsible-human-authorized
private fast-forward through synchronized `60d5ceb` also backs up owner
documentation commits `22095a1` and `456c70b`, PMR-040 commits `38a69bd` and
`d5d33a2`, and the PMR-058/072 range through `07e86ab`; backup-only
`PMR-075`, `PMR-092`, and `PMR-094` are closed on that observed state.
`PMR-040` is closed by qualified selective incorporation work `38a69bd` and
HANDOFF-only return `d5d33a2`: source-aware record `REV-20260922-001`
incorporates immutable mutation-record and cross-layer assurance obligations
as proposed architecture, corrects rollback wording, and defers the Helium
parity plan without selecting a target or comparator baseline. `PMR-092`
tracks those two local commits after PMR-075.
PMR-058 is closed by work `81ba24e`, provenance correction `40e076f`, and
return `07e86ab`: unique pointer-only `REV-20260922-002..004` are `arrived`
and awaiting review, with no source adoption, support claim, or Beryllium
implication. PML-0028/0029/0031 source statuses were mirrored at
analysis-workbook carry `5a646df`. PMR-072 is closed by work `4c567fa` and
the same final return: exact tasking startup and current path wording are
active without research or review-ID changes.
The later owner research review at synchronized `60d5ceb` reports those and
the repository's other current review records incorporated. It does not
retroactively change PMR-058's bounded pointer-arrival return, the queue
ledger, or any Project Manager support, adoption, or publication gate.
After `PMR-052`, `PMR-053` separately asks the owner to review only materially
relevant returned cap-talk threads.

The active private identity is
`agentic-os-research/cheri-hypervisor-research`
(`PMD-20260914-003`, `PMR-045`, closed at owner return `456c70b`). The former experimental/unknown name is
a historical name. It is not an alias unless the owner later chooses a
GitHub rename or transfer rather than the default new-active-repository
mechanism. The bounded local D0 inventory is `PMD-20260914-004`;
the guided owner inventory is closed by `PMD-20260915-001` / `PMR-049`, and
the successor starts private. The organization rename is complete
(`PMD-20260915-003`). The verified successor is `origin`; the
existing private backup and old Microsoft-origin home remain explicit
inactive-reference remotes. History through `d618935`, including `REV-*` and
`COLLAB.md`, is reachable. Owner documentation commits `22095a1` and
`456c70b`, PMR-040 commits `38a69bd` and `d5d33a2`, and the PMR-058/072 range
`d5d33a2..07e86ab` are now contained by synchronized private
`origin/main` at `60d5ceb`; their three backup requests are closed.
Microsoft-origin repository state remains an inactive historical
reference. The responsible human later renamed and retargeted the workspace
symlink to the verified active successor. PMR-072 is closed: the owner context
maps `check Project Manager tasking` to the exact fail-closed resolver without
session-history fallback and the handoff records current paths. No research,
review-ID, collaboration, component push, or publication change was included.
PMR-115 records the newly observed remaining gap: the active owner
instructions and handoff hard-coded former workstation paths rather than
reading current `workspace://SOT.md`. It is closed as acknowledgement of
owner work/return `7361de4`, which changes only startup instructions and
dated path facts. The commit remains local and unpushed; no research, review
ID, source, collaboration, ref, publication, or gate changed.
