# Release the CHERI-notes coordination push hold on publish retirement

- **Record ID:** `PMD-20261216-002`
- **Created:** 2026-12-16
- **Status:** recorded
- **Supersedes:** `PMD-20261215-001` in part (disposition 3's local-only
  archive and both-push hold, disposition 6's `push_pm` hold, and the
  `publish retirement` follow-up) and `PMD-20261216-001` in part
  (dispositions 1, 2, 5, and 6 and the `publish retirement` follow-up: the
  kept hold, its push-neither wording, and its marker pin)
- **Superseded by:** None

## Scope

Record the responsible human's `publish retirement`, which ends the
CHERI-notes coordination push hold of `PMD-20261215-001` that
`PMD-20261216-001` kept. Remove the hold from the Project Manager's
artifacts and instructions, and push both coordination repositories in the
recorded order. This touches Project Manager artifacts and the parent-root
`SOT.md`, `COMPONENTS.md`, and `README.md` only; no component is written.

Observed when written, at 2026-12-16T23:14:49Z on `l1`: `project-manager`
clean `main` at `11730ff4da2c99d1e142862260017de2c05c9b9e`, two ahead of
public `origin/main` at `2d04bf78820bd776a7b1c622ad456a0d12b2133c`; parent
clean `main` at `e671d094c1c4833559106b181b0f56b794ef1eb2`, two ahead of
private `upstream/main`. `beryllium-hypervisor` was clean at
`dd0cfed550330ef25fe6cf419f71ca9e59e53912` on `beryllium/mvp-s3d-plan`,
with a live Copilot session in its directory, which is left alone.

## Inputs

- The responsible human, 2026-12-16T23:13Z, in this turn, exactly:
  "publish retirement".
- `PMD-20261215-001`, disposition 3: the retirement commit and archive paths
  are not published without that phrase, and both coordination pushes stay
  held until then.
- `PMD-20261216-001`, dispositions 1 and 6: he may say it at any time; the
  turn that records it removes the `HANDOFF.md` hold marker and its
  `tests/validate-agent.sh` check together.
- `PMD-20261127-001` and `PMD-20261108-001`: the Project Manager pushes both
  coordination repositories at the end of a turn, and its public push needs
  `python3 -I -B scripts/publication-gate.py check --remote origin` to pass
  first.

## Disposition

1. **Hold ended.** The responsible human's `publish retirement` of
   2026-12-16 ends the coordination push hold. It is his explicit same-turn
   confirmation for publishing the retirement commit `d715f3d` and the
   archive paths under `records/archive/cheri-riscv-notes/`. The other
   commits in this turn's fast-forward, `11730ff` and this record's commit,
   are ordinary Project Manager commits pushed under `PMD-20261127-001`. The
   archived records were already public at their former paths; they move
   unchanged.
2. **Push order.** After this record's Project Manager commit and the parent
   registry commit that names it, the Project Manager runs the publication
   gate's `check` against `origin` and, only if it passes, pushes `main` to
   the public `origin` as a plain fast-forward. Only once that push has
   succeeded, and only when the gate's `check` against the parent's
   `upstream` reports it private, does it push the parent's `main` there as
   a plain fast-forward. A finding or any non-zero exit stops both pushes.
   The skill's Phase 8 and the agent profile's step 9 keep this order for
   later turns, so the committed parent registry never names a Project
   Manager commit that public `origin` lacks.
3. **Marker and pin.** The hold-marker line leaves `HANDOFF.md`, and the
   `tests/validate-agent.sh` check that pinned it goes with it.
   `scripts/owner-actions.sh` keeps its marker check, inert without that
   line, and its parent push still requires public `origin/main` to equal
   the local Project Manager `main` exactly and the committed parent
   registry to name that revision.
4. **Wording.** The hold clauses that `d715f3d` and `11730ff` added to the
   agent profile, `.github/copilot-instructions.md`, the
   `beryllium-project-management` skill, and `AGENT-INTERFACE.md` are
   removed, restoring their `2d04bf7` text apart from the push-order clause
   of disposition 2 in the skill's Phase 8 and the agent profile's step 9.
   The hold wording also leaves `HANDOFF.md`, `outbox/OWNER-RUNBOOK.md`,
   `README.md`, `REHYDRATE.md`, `records/README.md`, the archive README, and
   the parent `SOT.md`, `README.md`, and `COMPONENTS.md`.

## What this record does not decide

This record is coordination evidence. It does not grant acceptance, approval,
sign-off, licensing, publication, release, formal verification, or hardware
validation beyond the responsible human's own `publish retirement` for the
retirement commit and its archive paths. A passing gate `check` is not
approval. It publishes no component and approves no notes content. The
historical D4 and D5 dispositions keep their recorded states, and licensing,
redistribution, and release stay undecided. Every other responsible-human
gate in `HANDOFF.md` stays open.

## Follow-up

- Next Project Manager turn: ledger-triage `PMQ-161` through `PMQ-166` from
  `bash ./scripts/pull-queues.sh list`.
- Once the Beryllium session has closed, verify the `PMR-156` return in
  `../beryllium-hypervisor/planning/HANDOFF.md`.

## Provenance

- Written by the `project-manager` agent on `claude-opus-5.5` / `max` /
  `long_context` from the responsible human's statement and the read-only
  observations above. One review round by `rubber-duck` on `gpt-6.2-sol` /
  `max` / `long_context` read this record and the turn's other changes; its
  four findings (two major, two minor) were verified and taken. One
  `pm-auditor` consistency pass on `claude-opus-5.5` / `max` /
  `long_context` followed; nine of its thirteen items were taken. Two
  unrelated stale card and roster items are left for the next turn in
  `HANDOFF.md`, and two older minor items are left as they are: missing
  back-references in two records that `PMD-20261215-001` supersedes, and
  missing `README.md` layout lines. No human review of this record is
  recorded.
