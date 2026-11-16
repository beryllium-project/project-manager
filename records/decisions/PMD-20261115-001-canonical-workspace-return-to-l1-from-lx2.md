# canonical workspace return to l1 from lx2 after rsync

- **Record ID:** `PMD-20261115-001`
- **Created:** 2026-11-15
- **Status:** recorded
- **Supersedes:** `PMD-20261110-001` (workstation status and its
  disposition 2 only)
- **Superseded by:** None

## Scope

Record the responsible human's return of the Beryllium workspace from the
Fedora laptop `lx2` to the `l1` workstation by rsync, re-resolve the
canonical workspace root, and state how later turns treat the `lx2` copy,
the running Beryllium session, and machine-local Copilot and
publication-gate state on `l1`. This touches only Project Manager artifacts
and the Project Manager-owned parent-root `SOT.md`, `COMPONENTS.md`, and
`README.md`; no component is written.

Observed when recorded (maintained read-only `scripts/inspect-components.sh`
`status`, `registry-check`, `symlinks`, `state`, `refs`, and `quiescence`,
plus read-only listings, 2026-11-15T23:40:56Z to 23:42:10Z, root
`/home/jmorris/src/beryllium-project`):

- `/etc/hostname` reads `l1.local`. The workspace root is the same
  absolute path recorded for `lx2`.
- The parent is on `main` at `cd5a9caaf03b79756e3844cc57c73a7b3ab0bcb7`
  and the Project Manager clean on `main` at
  `83a3a58ee67a4c5ef08200a47ca95089e501cdcd`, each 0 behind / 0 ahead of
  its upstream as last fetched, so the 146th-turn commits and their pushes
  travelled with the rsync. The parent's only untracked entry is still the
  unregistered `beryllium-cheri/`.
- Both tracked symlinks are relative and resolve.
- Eleven of the twelve registry rows match their live HEAD. Beryllium
  moved from `23542f32` (lock-free, 2026-11-10T23:45Z) to
  `51179011310cb23e1331a6c4fab72782e4889700` on checked-out
  `beryllium/mvp-s3d-plan` (no upstream) and is dirty with two modified
  tracked files, `.github/copilot-instructions.md` and
  `.github/skills/project-snapshot/SKILL.md`. It was observed only by
  lock-free maintained inspection (`state`, `status`, `registry-check`,
  and `quiescence`); no commit or file content there was read. By
  2026-11-16T00:03:01Z the running session had moved it again, to clean
  `41e99b4202d43cab9aab44aba9fac843cd026fb9`.
- Threat-modeler is clean `main` at `aba3350`, now 0 behind / 0 ahead of
  `origin/main` (0 / 6 against `c4126b6` when last recorded); see the
  backup run below. Formal verification (untracked `inbox.txt`),
  OS-security (five entries), and XRV (thirteen entries, 0 / 1) carry the
  same recorded dirt; every other component is clean with its recorded
  counts.
- Beryllium's linked worktrees (maintained `quiescence`): the five
  repaired `worktrees/be-*` placements and the two build-directory
  worktrees are present and clean; `worktrees/beryllium-hypervisor/`
  holds `cheri-integration` and `release-step-6`, newly listed and clean,
  and `m10` and `m10-plan`, each dirty with one entry; the five
  session-state registrations are not listed, as on `lx2`.
- The publication gate installed on `l1` on 2026-11-08T08:38:02Z is in
  place: the installed gate, hook dispatcher, denylist copy (mode 0600),
  and `beryllium-publication-gate` skill match their current sources by
  SHA-256, and none of those sources changed after that install; the
  scoped `includeIf` entries are present, no global `core.hooksPath` is
  set, and this repository and the parent resolve `core.hooksPath` to the
  gate. The private parent `.publication-gate/` denylist is valid. The
  Project Manager did not run the human-run setup `check`.
- The governance hook script on `l1` matches
  `scripts/beryllium-governance-hook.sh` by SHA-256 (file time
  2026-10-19T00:26:23Z), the hook configuration names the current root and
  both tracked targets, and the `cross-repo-collaboration` skill has its
  expected SHA-256. The read-only `check` has not run on `l1` since the
  2026-10-25 return; the Project Manager did not run it.
- The parent's ignored `files` link resolves on `l1` again.
- An earlier human-run backup on `lx2` that no Project Manager record
  named: the `scratch/l1-backup-and-checks.sh` run started
  2026-11-10T08:57:46Z, between the 140th and 141st turns (logs
  `scratch/l1-backup-and-checks-20261110T085746Z.log`,
  `scratch/cheri-notes-remote-check-20261110T085746Z.log`, and
  `scratch/owner-actions/owner-actions-20261110T085759Z.log`). The
  governance `check` passed every line on `lx2`. The CHERI notes remote
  listed only `refs/heads/main` at `888f658` and no tag; GitHub reported
  the repository private, default branch `main`, not archived, last pushed
  2026-10-21T08:06:10Z. `owner-actions.sh` reviewed threat-modeler's six
  commits, the publication gate passed the push (45 items), the
  responsible human answered y, and `c4126b6..aba3350` was pushed to the
  public `origin/main` and verified with `ls-remote`, which published
  them; every reachable remote was then fetched.

## Inputs

- Responsible-human statement on 2026-11-15 at about 23:40Z (15:40 at
  UTC-8), exactly: `"we have rsyncd back to l1 from lx2, record the
  move"`.
- Responsible-human structured answer `beryllium_running_l1` (about
  23:55Z): Beryllium planning has already resumed on `l1`; keep it
  locked.
- `PMD-20261110-001` (move to `lx2`), `PMD-20261025-001` (earlier return to
  `l1`), `PMD-20261023-001` (earlier move to `lx2`; its disposition 3 keeps
  the CHERI notes checkout unresolved), `PMD-20261011-001` (rehydration contract and `REHYDRATE.md`),
  `PMD-20261025-002` (GitHub is the backup), `PMD-20261108-001`
  (publication gate, per-workstation install), `PMD-20261012-002`
  (threat-modeler stays public), and `PMD-20260930-003` (reinstall
  safety).
- `../SOT.md` agent rules: former workspace paths become noncanonical after
  relocation and are never recreated, copied, or recovered by an agent.

## Disposition

1. The canonical Beryllium workspace is `~/src/beryllium-project` on the
   `l1` workstation again, with exact root
   `/home/jmorris/src/beryllium-project` recorded in `../COMPONENTS.md`.
   `../SOT.md` records the status.
2. The `lx2` copy is a former workspace location and is noncanonical.
   Later turns never start sessions, resolve tasking, compare, reconcile,
   sync, or recover work from it without a new named decision.
3. The transfer was a human-run rsync from `lx2`, outside the Git-only
   rehydration contract (`PMD-20261011-001`); its scope and options are
   unstated, and no action follows. The resolving `files` link is
   consistent with its target in `~/.copilot` on `l1` having stayed in
   place.
4. By the human's answer, a Beryllium planning session is running on
   `l1`. It is a coordination lock: the Project Manager reads nothing more
   in Beryllium while it runs beyond lock-free maintained inspection, writes
   nothing there (it never does), and reconciles its new commits (clean
   HEAD `41e99b42` at 00:03Z) and the new worktrees after the session
   ends.
5. The publication gate is in force on `l1` for its scope: repositories
   under the workspace roots and repositories with remotes in the two
   organisations, through the scoped `includeIf` entries. The Project
   Manager verified the hook path only in this repository and the parent;
   the human-run read-only `scripts/publication-gate-setup.sh check`
   confirms the rest. No reinstall is needed.
6. The `l1` governance hook matches the repository source. Until the
   human-run read-only `check` passes on `l1`, task launches pass
   `claude-opus-5.5` / `max` / `long_context` explicitly. A session started
   before any reinstall keeps its loaded configuration
   (`PMD-20260930-003`).
7. The 2026-11-10 backup run is the responsible human's action and
   completes the P1 backup-and-checks item; it is not re-run because of
   the move. Threat-modeler's six commits are on its public `origin`, which
   published them by the human's y answer; passing the gate is not
   publication approval, and the Project Manager grants none. The CHERI
   notes remote then held only `main` at `888f658`, which answers the
   remote question left open by `PMD-20261025-001` disposition 4: no
   remote branch or tag holds `docs/reconcile-project-status`
   (`34a8b50`) or `archive/gim-wiki` (`cd7dc81`); whether GitHub keeps those objects
   unreferenced is unknown. The checkout stays unresolved under
   `PMD-20261023-001` disposition 3 until the human's named decision; the
   Project Manager infers no cause.
8. The 146th-turn Project Manager and parent pushes travelled with the
   rsync. This turn's commits are unpushed; each push needs a new
   same-turn confirmation, and the Project Manager's public push also
   passes the installed gate.
9. `SOT.md` changes its SHA-256, so generated tasking is regenerated after
   the Project Manager commit.

## What this record does not decide

This record is coordination evidence. It does not grant acceptance, approval,
sign-off, licensing, publication, release, formal verification, or hardware
validation. It does not push, change a remote or visibility, delete,
archive, or sync the `lx2` copy, clone or recover anything, repair, move,
or prune a worktree, retarget a symlink, install or reinstall the hook or
the publication gate, or edit user settings. It does not approve the
threat-modeler publication it records, decide the CHERI notes history,
reconcile Beryllium's new commits, uncommitted edits, or worktrees, or
register `beryllium-cheri/`. Every responsible-human gate remains as
recorded.

## Follow-up

- The responsible human runs the read-only `l1` checks in one line, which
  writes a log the Project Manager reads, then says `done`:
  `cd /home/jmorris/src/beryllium-project && { bash ./project-manager/scripts/beryllium-governance.sh check; bash ./project-manager/scripts/publication-gate-setup.sh check; } 2>&1 | tee project-manager/scratch/l1-checks-$(date -u +%Y%m%dT%H%M%SZ).log`

## Provenance

- Written by the `project-manager` agent from the responsible-human
  statement and answer and the maintained read-only inspection above.
