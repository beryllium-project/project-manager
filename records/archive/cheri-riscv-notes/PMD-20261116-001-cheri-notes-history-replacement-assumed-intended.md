# CHERI notes history replacement assumed intended

- **Record ID:** `PMD-20261116-001`
- **Created:** 2026-11-16
- **Status:** recorded
- **Supersedes:** `PMD-20261023-001` disposition 3 and `PMD-20261025-001`
  dispositions 4 and 5 (the unresolved status of the CHERI-RISC-V notes
  checkout only)
- **Superseded by:** None

## Scope

Resolve the CHERI-RISC-V notes checkout that `PMD-20261023-001` and
`PMD-20261025-001` left unresolved: whether the 2026-10-21 replacement of
its history was intended, which history the Project Manager treats as
canonical, and what follows for the lost commits, its requests, and its
pending pointers. This touches only Project Manager artifacts and the
Project Manager-owned parent-root `SOT.md`, `COMPONENTS.md`, and
`README.md`; no component is written.

Observed when recorded: maintained `scripts/inspect-components.sh status`
at 2026-11-16T05:37:20Z on `l1` shows the tracked symlink
`cheri-riscv-notes` resolving to `../agentic-os-research/cheri-riscv-notes`,
clean `main` at `888f658a9d3c428543d3306ce3eae9de0742562b`, 0 behind /
0 ahead of `origin/main`. The human-run read-only remote check of
2026-11-10T08:57:46Z (`scratch/cheri-notes-remote-check-20261110T085746Z.log`,
recorded by `PMD-20261115-001`) lists only `refs/heads/main` at `888f658`
and no tag; GitHub reported `agentic-os-research/cheri-riscv-notes`
private, default branch `main`, not archived, last pushed
2026-10-21T08:06:10Z.

## Inputs

- Responsible-human statement on 2026-11-16 at about 05:40Z (21:40 on
  2026-11-15 at UTC-8), exactly: `"cheri notes history, can't remember,
  assume yes"`, answering the open question whether the 2026-10-21
  history replacement was intended.
- `PMD-20261023-001` (disposition 3: no carry, dependent request, or
  reliance while unresolved), `PMD-20261025-001` (dispositions 4 and 5: the
  three never-pushed commits presumed lost; checkout unresolved), and
  `PMD-20261115-001` (the remote check recorded).
- `outbox/OWNER-RUNBOOK.md` "P1 CHERI-RISC-V notes history check", which
  said that if the replacement was intended and the new history is
  canonical, the Project Manager can re-raise the lost startup adoption as
  a new request.

## Disposition

1. By the responsible human's direction, the Project Manager treats the
   2026-10-21 replacement as intended. The human does not remember it, so
   this is a directed assumption, not an established fact; the Project
   Manager still infers no cause.
2. The canonical CHERI-RISC-V notes history is the current `main` at
   `888f658` on the private `agentic-os-research/cheri-riscv-notes`. The
   checkout is resolved, ending the unresolved status that the
   dispositions named under "Supersedes" set.
3. The earlier history is superseded and treated as lost: `main`
   `6553092`, `docs/reconcile-project-status` (`7f67154`, remote
   `34a8b50`), PMR-114 work `8d1bc9d` and return `7fb49f4`, PMR-104 work
   `41e4125` and return `4deec95`, and `archive/gim-wiki` `cd7dc81`. No
   recovery is pursued; the Project Manager never fetches, clones, or
   recovers. Closed `PMR-104`, `PMR-105`, `PMR-106`, `PMR-114`, and
   `PMR-119` stay closed as historical acknowledgements whose content is
   not in the canonical history.
4. The lost startup adoption (`PMR-114`) and handoff wording (`PMR-119`)
   are re-raised as one new owner request, `PMR-158` (P3), on the
   canonical `main`. The checkout has no Project Manager tasking startup,
   so the request uses the direct human-started session route of
   `outbox/OWNER-RUNBOOK.md`.
5. The fourteen ledger rows routed by their source to `cheri-riscv-notes`
   (`PML-0038`..`PML-0044`, `PML-0046`..`PML-0049`, `PML-0057`,
   `PML-0061`, and `PML-0111`) become triageable against the owner's index
   on the canonical `main` in a later coordination turn; they stay
   `pending` until then.
6. The checkout is carry-eligible again under `PMD-20260904-003`, subject
   to the usual same-turn checks; this record makes no carry.
7. Publication-gate adoption for this private repository, which has no
   public remote, is not requested now.
8. `SOT.md` changes its SHA-256, so generated tasking is regenerated after
   the Project Manager commit.

## What this record does not decide

This record is coordination evidence. It does not grant acceptance, approval,
sign-off, licensing, publication, release, formal verification, or hardware
validation. It does not establish who replaced the history or why. It does
not recover, fetch, clone, or copy anything, change a remote or
visibility, or write the component. The component-side D5 licensing record
stays component-side; D4/D5, licensing, redistribution, publication,
Pages, and merge decisions remain open. Every responsible-human gate
remains as recorded.

## Follow-up

- When the responsible human chooses, a human-started CHERI notes owner
  session carries `PMR-158` with the pinned command in
  `outbox/OWNER-RUNBOOK.md` "P3 PMR-158: CHERI notes startup re-adoption".

## Provenance

- Written by the `project-manager` agent from the responsible-human
  statement and the maintained read-only inspection above.
