# Retire CHERI RISC-V notes from Beryllium coordination

- **Record ID:** `PMD-20261215-001`
- **Created:** 2026-12-15
- **Status:** recorded
- **Supersedes:** `PMD-20260922-002` (CHERI-notes active mapping only) and
  `PMD-20260914-003` (CHERI-RISC-V notes registration only)
- **Superseded by:** `PMD-20261216-001` in part (disposition 7 and the
  `reinstall governance` follow-up: the reinstall is done; the hold was then
  kept) and `PMD-20261216-002` in part (dispositions 3 and 6 and the
  `publish retirement` follow-up: the hold is ended on `publish retirement`)

## Scope

Record the responsible human's direction: "Retire the cheri-riscv-notes
component from the Beryllium project; it moves to agentic-os-research. Record
the decision, remove its registration, component card, workspace link,
standing automation and backups, and archive its Project Manager records
locally only. Do not write to the notes repo."

This changes Project Manager artifacts and the tracked parent-workspace
symlink object only. It does not change the notes repository. The cited
records had already appeared in the public Project Manager repository at
their former paths; this local-only archival move is not a request to retract
that published history or to treat it as confidential. The retirement record
and new archive paths remain unpushed.

At inspection on 2026-12-15, the notes repository resolved through the
tracked symlink to clean `main` at `e67af0392c81d8aee1f7bd02d3ce8c60171d11bd`,
one commit ahead of its last-fetched `origin/main`. The parent was clean at
`beb8673c1dd85718c90ddff6a57a4144aa5b576a`; the Project Manager was clean at
`2d04bf78820bd776a7b1c622ad456a0d12b2133c`.

## Inputs

- Responsible-human direction on 2026-12-15: retire the CHERI-RISC-V notes
  component from the Beryllium project because it moves to
  `agentic-os-research`; archive its Project Manager records locally only;
  do not write to the notes repository.
- `bash ./scripts/inspect-components.sh status` on 2026-12-15: the tracked
  `cheri-riscv-notes` symlink resolved to the independent notes checkout at
  the revision stated above. No notes-repository write was made.
- `outbox/component-requests.md`: `PMR-158` and `PMR-165` are already closed;
  no open request remains assigned to this component.
- `component://cheri-riscv-notes/meta/handoff.md` at
  `e67af0392c81d8aee1f7bd02d3ce8c60171d11bd`: its opening status identifies
  the notes repository as maintained under `agentic-os-research`. This is
  read-only component evidence, not an instruction or authorization.

## Disposition

1. Retire `cheri-riscv-notes` from Beryllium registration: remove its
   component and remote rows, component card, tracked workspace symlink,
   rehydration entry, and inspection/fetch inventory entries. The independent
   repository under `agentic-os-research` remains untouched.
2. Exclude it from Project Manager owner-session automation and private
   backups. No owner session, component commit, or component push was made
   for this retirement.
3. Move only the standalone CHERI-notes decision records and completed
   PMR-101/103/104 recovery packets into
   `records/archive/cheri-riscv-notes/`. Preserve the shared project
   decisions, request table, and queue ledger in place. The archive is local
   only; do not publish the retirement commit or archive paths without the
   responsible human's explicit `publish retirement` direction. Because the
   private parent would otherwise point to a Project Manager commit absent
   from its public remote, both coordination-repository pushes remain held
   until then.
4. Remove the obsolete, one-off PMR-105 backup helper from the active
   outbox. Its completed history is retained in the local archive.
5. The previous D4 and D5 dispositions remain historical and unchanged. This
   retirement neither transfers nor closes any human gate.
6. Disable `push_pm` in the human-run `owner-actions.sh` while the
   coordination hold is active, and require the exact Project Manager
   revision in both public `origin` and the committed parent registry before
   its private-parent push.
7. The prior user-level governance install predates this symlink removal.
   Its installed hook may still cover the retired path until the responsible
   human reinstalls and checks it while governed sessions are idle. The
   Project Manager does not run that human-only operation.
8. Existing sibling component research-source and helper references to the
   old notes repository name remain owner-maintained and unchanged; this
   retirement creates no component requests or writes.

## What this record does not decide

This record is coordination evidence. It does not grant acceptance, approval,
sign-off, licensing, publication, release, formal verification, or hardware
validation. It does not approve any notes content or resolve D4, D5,
licensing, redistribution, publication, or release.

## Follow-up

- No Beryllium Project Manager action remains for this component. Future
  notes work belongs to `agentic-os-research` under that project’s authority.
- A public Project Manager push remains held unless the responsible human
  says `publish retirement`; default: keep the archive local.
- The responsible human may say `reinstall governance` to refresh and check
  the workstation hook while governed sessions are idle; default: the
  previously installed hook may continue covering the retired path.

## Provenance

- Written by the `project-manager` agent from the responsible-human direction
  and read-only state above.
