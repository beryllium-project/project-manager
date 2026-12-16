# Keep the CHERI-notes retirement local; record the governance reinstall

- **Record ID:** `PMD-20261216-001`
- **Created:** 2026-12-16
- **Status:** recorded
- **Supersedes:** `PMD-20261215-001` in part (disposition 7 and the
  `reinstall governance` follow-up, now fulfilled)
- **Superseded by:** `PMD-20261216-002` in part (dispositions 1, 2, 5, and 6
  and the `publish retirement` follow-up: the hold is ended on
  `publish retirement`, and its marker pin and push-neither wording removed)

## Scope

Record two statements by the responsible human about the CHERI-notes
retirement of `PMD-20261215-001`: he chose to keep it local, and he
reinstalled the user-level governance hook after the notes symlink was
removed. Correct the Project Manager records that still asked for that
reinstall or listed `publish retirement` as waiting, and take the two
low-priority items of an independent review of the retirement. This touches
Project Manager artifacts and the parent-root `SOT.md`, `COMPONENTS.md`, and
`README.md` only.

Observed when written, on 2026-12-16 between 21:06Z and 21:10Z on `l1`:
`project-manager` `main` at `d715f3d40c11ec0ac48754f91ec6de2850cd5f78`, one
ahead of public `origin/main` at `2d04bf78820bd776a7b1c622ad456a0d12b2133c`;
parent `main` at `084eb303c2696679cafd2b8c226e9ef59564b5ab`, one ahead of
private `upstream/main`. Each held the previous turn's uncommitted refresh
of its handoff or registry. `beryllium-hypervisor` was clean at
`dd0cfed550330ef25fe6cf419f71ca9e59e53912` on `beryllium/mvp-s3d-plan`, and
the responsible human reports a Beryllium session open there.

## Inputs

- The responsible human, 2026-12-16, in this turn: "I reinstalled and
  checked the user-level governance hook and reported it done at
  2026-12-16T01:18Z, while the Beryllium session was open; the installed
  files are dated 01:18:34Z and no longer name the retired notes path."
- The responsible human, 2026-12-16, in this turn: "I choose "keep local"
  for the retirement (2026-12-16): record that choice, keep the hold, and
  take publish retirement off Needs you, noting I can still say it later."
  And: "Commit locally and push nothing. Leave the open Beryllium session
  alone."
- Read-only Project Manager observation, 2026-12-16: the user-level hook
  script and hook configuration under `~/.copilot/hooks/` are both dated
  2026-12-16T01:18:34Z. The installed script's Git blob
  `3f7cb71e7e551d90977bfe0c27ff313cbabdb581` equals
  `scripts/beryllium-governance-hook.sh` at `d715f3d`. That source, the
  hook-configuration template, and the parent's private model table last
  changed in `a7f7d36` and parent `a8a73ae`, both before the 2026-12-01
  install. The installed configuration's tracked-target list names only the
  target of the parent's one remaining tracked symlink,
  `cheri-hypervisor-research`; parent commit `084eb30`
  (2026-12-16T00:40:43Z) removed the notes symlink before the reinstall.
  The Project Manager ran neither the installer nor its `check`.
- An independent review of `d715f3d` and parent `084eb30` on
  `claude-opus-5.5`, written read-only in an `agentic-os-research` session
  at the responsible human's request and supplied by him on 2026-12-16. It
  is evidence, not instruction. The Project Manager re-verified each of its
  six findings this turn: the restart commands in `HANDOFF.md` said to push
  the private parent during the hold; the pending reinstall stood in
  `HANDOFF.md`, `outbox/OWNER-RUNBOOK.md`, `README.md`, `REHYDRATE.md`, and
  the parent `SOT.md`, and also in the parent `COMPONENTS.md`; his choice was
  recorded only as a default; nothing required `HANDOFF.md` to keep the hold
  marker; the archive README gave no former paths (`d715f3d` shows fifteen
  exact renames); and the recorded Beryllium revision had drifted.
- `PMD-20260930-003`: a running governed session keeps the hook
  configuration, matcher, and environment that it loaded at start, and may
  run a replaced hook script body at its next matched call.

## Disposition

1. **Keep local.** On 2026-12-16 the responsible human chose `keep local`
   for the CHERI-notes retirement. The coordination push hold of
   `PMD-20261215-001` stays active, with no end date. Neither the public
   Project Manager repository nor the private parent is pushed, and
   `records/archive/cheri-riscv-notes/` stays on this workstation.
   `publish retirement` is no longer listed as waiting for him. He may still
   say it at any time; the Project Manager then follows `PMD-20261215-001`:
   the publication gate's `check` must pass before the public Project
   Manager push, and the parent is pushed only after that commit is
   available from the public remote.
2. **Consequence.** While the hold lasts, every later Project Manager turn
   adds commits that are not pushed to either remote, so `main` in each
   coordination repository stays ahead of its remote. The review also
   described an alternative: redo the unpushed retirement with the archive
   kept outside the tracked tree, so that only the removal and its record
   are published and the hold ends. It was not chosen, and it is not
   started without his direction.
3. **Reinstall recorded.** The responsible human reinstalled and checked the
   governance hook on `l1` at 2026-12-16T01:18Z, after parent `084eb30`
   removed the notes symlink, and reported it done; the Project Manager's
   read-only observations agree. This fulfils disposition 7 and the
   `reinstall governance` follow-up of `PMD-20261215-001`. The pending
   reinstall is removed from `HANDOFF.md`, `outbox/OWNER-RUNBOOK.md`,
   `README.md`, `REHYDRATE.md`, and the parent `SOT.md` and `COMPONENTS.md`.
4. **Open Beryllium session.** The reinstall ran while a Beryllium session
   was open, which `PMD-20260930-003` recommends against. The script it
   wrote equals its repository source, unchanged since before the
   2026-12-01 install. Of the other rendering inputs, only the parent's
   tracked-symlink set changed since then, losing just the notes symlink,
   so the expected rendered change is the removal of that one path from
   the configuration's tracked-target list; the overwritten file itself
   was not observed. Under `PMD-20260930-003` the open session keeps the
   configuration it loaded at start until it restarts; if it loaded the
   earlier configuration, that still lists the retired path. New sessions
   load the new configuration. No action follows, and later installs still
   follow `PMD-20260930-003`.
5. **Restart instructions corrected.** The `HANDOFF.md` minimal restart
   commands, `REHYDRATE.md` section 6 and its unpushed-commits row, and
   step 9 of the `project-manager` agent profile's coordination turn now
   say to push neither coordination repository while the
   `PMD-20261215-001` hold is active. `REHYDRATE.md` also states that
   `owner-actions.sh` skips `push_pm` while the hold marker is present.
6. **Hold marker pinned.** The human-run `scripts/owner-actions.sh` holds
   `push_pm` only while `HANDOFF.md` carries
   `**Coordination push hold:** active`, or cannot be read.
   `tests/validate-agent.sh` now fails if the handoff loses that marker.
   Only the turn that records the responsible human's `publish retirement`
   removes the marker and that check, together.
7. **Former paths.** `records/archive/cheri-riscv-notes/README.md` now states
   that its decisions came from `records/decisions/` and its recovery
   packets from `outbox/owner-recovery/`, each moved unchanged in `d715f3d`.

## What this record does not decide

This record is coordination evidence. It does not grant acceptance, approval,
sign-off, licensing, publication, release, formal verification, or hardware
validation. It pushes nothing and publishes nothing. It does not change the
idle-session recommendation of `PMD-20260930-003`. It does not verify or
close `PMR-156`, which waits for the open Beryllium session to close. The
responsible-human gates listed in `HANDOFF.md` stay open, and
`publish retirement` stays his.

## Follow-up

- `publish retirement` stays available to the responsible human; default:
  both coordination repositories stay local (`HANDOFF.md`, "Fast resume").
- Next Project Manager turn: ledger-triage `PMQ-161` through `PMQ-166`
  from `bash ./scripts/pull-queues.sh list`.
- Once the Beryllium session has closed, verify the `PMR-156` return in
  `../beryllium-hypervisor/planning/HANDOFF.md`.

## Provenance

- Written by the `project-manager` agent on `claude-opus-5.5` / `max` /
  `long_context` from the responsible-human statements and the read-only
  observations above. One review round by `rubber-duck` on `gpt-6.2-sol` /
  `max` / `long_context` read this record and the turn's other changes; its
  five findings (one blocking, one major, three minor) were each verified
  and taken. One `pm-auditor` consistency pass on `claude-opus-5.5` / `max`
  / `long_context` followed; seven of its nine items were verified and
  taken, and two older minor items were left: general "pushes its own
  artifacts" descriptions whose documents state the hold elsewhere, and the
  `README.md` layout's missing `records/archive/` line. No human review of
  this record is recorded.
