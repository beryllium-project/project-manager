# Workbook queue identity divergence: record, request, and keep coordinating

- **Record ID:** `PMD-20261125-003`
- **Created:** 2026-11-25
- **Status:** recorded
- **Supersedes:** None
- **Superseded by:** None

## Scope

How the Project Manager handles the failing live queue check
(`bash ./scripts/pull-queues.sh check`) caused by the state of the
analysis-workbook checkout, and whether that failure stops Project Manager
commits and generated tasking. It touches `analysis-workbook/` (read-only)
and the Project Manager's ledger, request table, and validation.

Maintained inspection on `l1` between 2026-11-25T08:25Z and 08:33Z showed
analysis-workbook clean on `main` at
`88b4e3adab979877485c9993e6273bea3b96c55a`, 1 ahead of and 0 behind
last-fetched `origin/main` `4cf44d0bfec3b725dbcef1ca5938d619e867d932`.

## Inputs

- `component://analysis-workbook/outbox/pm-queue.md` at `88b4e3a`: 51 rows.
  `PMQ-001`..`PMQ-033` are the rows of the earlier `main`. `PMQ-034`..
  `PMQ-051` were raised on 2026-11-24 by session `AWB-20261124-001`
  (status `unconfirmed`, with `DISC-034`..`DISC-051`).
- `component://analysis-workbook/sessions/AWB-20261124-001-copyfail-page-cache-cheri-vbs/HANDOFF.md`
  at `88b4e3a`: the session is complete, and its package, the root
  discovery log, and the queue each hold those eighteen pointers.
- `scripts/inspect-components.sh refs analysis-workbook`: `88b4e3a`
  ("analysis: assess Copy Fail against CHERI and Linux VBS") is on `main`
  only and on no remote-tracking branch. The research line ends at
  `624ce26cea306b56012a56bd31d4287211297bd7`
  (`research/AWB-20261105-003-venue-landscape`, held by the private
  `origin`); local branches `analysis/supervisor-domains-v09-private` and
  `integration/all-work-private` at
  `2bee8203ddf989d5bde5c119bd96c7c8046e6c06` contain it, have no upstream,
  and do not contain `88b4e3a`. The Project Manager did not read the queue
  on any branch other than the checked-out one.
- `queue/LEDGER.md`: `PML-0035`..`PML-0138` record `PMQ-034`..`PMQ-137`
  as pulled from the research line (raised 2026-10-07 to 2026-11-06;
  ninety routed or marked duplicate between 2026-10-12 and 2026-11-10,
  fourteen still `pending`). `PML-0035`..`PML-0052` therefore name other
  sources than the eighteen rows now carrying `PMQ-034`..`PMQ-051` on
  `main`.
- `bash ./scripts/pull-queues.sh check`: 86 failures, one for each of
  `PML-0053`..`PML-0138`, whose rows `PMQ-052`..`PMQ-137` are absent from
  the checked-out queue. The check matches by identifier only, so it
  reports the eighteen reused identifiers as ledgered; `list` and
  `summary` show them the same way.
- `bash ./scripts/validate-pm.sh`: 0 failed (1032 checks before this
  record existed, 1043 with it).
  `bash ./tests/validate-agent.sh`: 1265 passed, 1 failed, the case
  "pull-queues check passes on the live ledger".
- The component's own rules at `88b4e3a`:
  `component://analysis-workbook/.github/skills/beryllium-analysis/SKILL.md`,
  "Stable identifiers" (numbering increases without reuse, and an
  allocated identifier is never renumbered, reused, or silently deleted;
  its table lists `DISC-NNN` and does not list `PMQ-NNN`), and
  `.github/copilot-instructions.md` "Artifact contract" with
  `SOURCE-DISCOVERY-LOG.md` (discovery records are append-only, and a
  correction adds a superseding record).
- The uncommitted handoff of the preceding session (2026-11-25, about
  04:47Z) treated the failure as blocking the Project Manager commit, so
  two decision records, `PMR-162`, and four verified closures stayed
  uncommitted and generated tasking failed closed for every component.

## Disposition

1. **Record the divergence.** Two lines of the workbook queue have
   diverged, and eighteen identifiers name two different sets of sources.
   Ledger rows `PML-0035`..`PML-0052` keep their recorded meaning (the
   research-line sources, with the titles and dates in the ledger). The
   eighteen `AWB-20261124-001` pointers are not ledgered, triaged, routed,
   or mirrored under their current identifiers.
2. **Request the owner's correction.** `PMR-163` (P1) asks the
   analysis-workbook owner to resolve the collision under the component's
   own identifier and append-only rules and to bring the queue onto one
   line that carries every earlier row. The Project Manager carries
   nothing: identifier allocation and session records are outside the
   three classes of `PMD-20260904-003`.
3. **Hold workbook queue work until the check passes.** Until
   `bash ./scripts/pull-queues.sh check` exits 0, the Project Manager
   makes no class-1 status edit in the workbook queue, appends no ledger
   row for a reused identifier, and treats the pointer requests that cite
   `PMQ-034` or higher (`PMR-131`, `PMR-135`, `PMR-136`, `PMR-137`,
   `PMR-152`, `PMR-153`, `PMR-154`) as blocked on `PMR-163`, because an
   owner reading the checked-out queue would find other sources or no row
   under those identifiers. `PMR-107` (`PMQ-031`..`PMQ-033`) is
   unaffected; those rows are the same on both lines. The Project Manager
   also dispatches no hidden workbook owner until `PMR-163` closes,
   including for `PMR-147`, so that no further commit lands on a line that
   is about to be reconciled.
4. **Keep coordinating.** The failure is a property of the workbook's
   checked-out line, not of a Project Manager artifact. Following the
   skill's rule that a failing check is fixed or recorded in `HANDOFF.md`
   and never weakened, the Project Manager records the failure and still
   commits coordination records and regenerates tasking. An uncommitted
   request table makes generated tasking fail closed for every component,
   including the workbook session that must carry `PMR-163`. No script,
   test, or ledger row is changed to make the check pass.
5. **Keep the exception narrow.** It covers only this recorded cause, and
   only the live queue check and the one `tests/validate-agent.sh` case
   that runs it. Any other failure of the queue check, any failure of
   `scripts/validate-pm.sh`, or any other failing test still stops a
   Project Manager commit. The exception ends when the queue check passes;
   that turn closes `PMR-163` from the owner return, appends ledger rows
   for the reissued identifiers, and lifts the hold in item 3.
6. **Supersede the earlier deferral.** The preceding session's uncommitted
   position that the failure blocks the Project Manager commit is replaced
   by items 4 and 5. The responsible human may overrule this record.

## What this record does not decide

This record is coordination evidence. It does not decide which line the
workbook treats as carrying its queue, how the owner reissues identifiers,
or whether any workbook branch is merged, pushed, or published; those are
the owner's and the responsible human's. It triages none of the eighteen
pointers and admits no source. It grants no acceptance, approval,
sign-off, licensing, redistribution, publication, release, formal
verification, or hardware validation, and it confirms no push of the
Project Manager or parent repository. The `PMR-108` quiescence check keeps
failing while the queue check fails; no global maintenance is implied.

## Follow-up

- The responsible human starts one analysis-workbook owner session for
  `PMR-163` with the command in `../../outbox/OWNER-RUNBOOK.md`,
  "P1 PMR-163: reconcile the analysis-workbook queue", then tells the
  Project Manager `done`; the Project Manager verifies with
  `bash ./scripts/pull-queues.sh check`.
- **Completed 2026-11-26 (152nd turn):** the owner session returned at
  `2a44ecb` on `integration/all-work-private`, to which local `main` was
  fast-forwarded on the responsible human's direction. The reissued
  pointers are `PMQ-140`..`PMQ-157`. `bash ./scripts/pull-queues.sh check`
  passes after `PML-0139`..`PML-0158` were appended. `PMR-163` is closed,
  the hold in disposition 3 is lifted, and the exception in dispositions
  4 and 5 has ended.

## Provenance

- Written by the `project-manager` agent from maintained read-only
  inspection, the checked-out workbook files, the ledger, and this
  repository's validation output on 2026-11-25.
