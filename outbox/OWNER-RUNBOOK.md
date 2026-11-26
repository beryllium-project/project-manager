# Owner runbook: current open items

**Maintained by:** `project-manager`
**Last refreshed:** 2026-11-26
**Workspace root:** parent of `project-manager/`; exact current root is
recorded in `../COMPONENTS.md`

The Project Manager does not execute this file's commands, run component
validation, or modify carry-ineligible components. It pushes only the
Project Manager and parent coordination repositories, and only on an exact
same-turn responsible-human confirmation; it pushes no component.
In addition to open `PMR-NNN` rows, this runbook may list Project
Manager-owned non-request coordination items explicitly marked `no PMR`.
Review each component's own handoff and diff before acting.
Before any repository write, confirm the worktree and active-session state;
a clean tree alone is not permission. If another agent is active, coordinate
through its handoff and wait for an explicit return.

From any registered component's workspace entry, current generated tasking can
be resolved without pasting request rows:

```sh
bash "${PWD%/*}/project-manager/scripts/project-tasking.sh" resolve .
```

The command fails rather than showing stale or unreachable tasking.

## Owner batch of 2026-11-26: done (`PMD-20261126-003`)

You said exactly `"run the batch"` (2026-11-26T09:24:53Z). The Project
Manager started six owner sessions itself, checked each result, and
closed what verified. Nothing was pushed, and that one-time permission
is used up: the Project Manager starts no further owner session unless
you say so again.

| Component | Request | Result | Commits (local, unpushed) |
| --- | --- | --- | --- |
| provenance-review | `PMR-162` publication rules | closed | work `7e95bdf`, return `ee6caa8` |
| provenance-review | `PMR-066` tasking startup | closed | work `16ab7c6`, return `f45f114` |
| threat-modeler | `PMR-161` skill-loading probe | closed; both profiles load the skill | none; repository unchanged |
| cheri-riscv-notes | `PMR-158` tasking startup | closed | work `394678d`, return `313c71a` |
| cheri-riscv-notes | `PMR-165` pointer triage | open: your D4 answer is needed | proposal only, in return `313c71a` |
| communications | `PMR-148` publication gate | closed | work `e484a0d`, return `40538bb` |

To discard a result, the starting commits were provenance-review
`b249346`, the CHERI notes `888f658`, and communications `1f66802`. The
session logs and transcripts are in `scratch/owner-unattended/`. Three
things are left for you: "P2 Back up the batch results" and "P4 PMR-165:
your D4 answer", each in its place below, and `push both`.

## P0 publication-safety hold and remediation (`PMD-20261108-001`) — closed

**2026-11-10: closed, and the hold is lifted** (`PMD-20261110-003`). The
Beryllium release is published at tag `mvp-1.0` and the review snapshot is
deleted, by the owner record at `d56fa1a` (your own actions; no Project
Manager release or publication approval), and the gate's live audit of the public repository passes;
security-reviewer is public again and passes too. `PMR-139` and `PMR-140`
are closed. Every public push still passes the installed gate and needs
its own decision. Remaining: P2 `PMR-157` below. Earlier text follows.

**Hold (you confirmed it on 2026-11-08):** no further security-reviewer
push, and, outside the Beryllium release, no public Beryllium
review-snapshot refresh or merge of the internal release branch into
`main`, until `PMR-139` closes and the Project Manager lifts the hold
(`PMR-140`). By your decision on 2026-11-08 (`"Be release can bypass the
P0 hold as it is part of the P0 solution"`, `PMD-20261108-004`), the
Beryllium release itself proceeds outside the hold. The hold's Project
Manager clause ended on 2026-11-08 (135th turn), when the
security-reviewer rewrite landed (`PMD-20261108-001` disposition 9).
Making security-reviewer public again is a visibility change under
`PMD-20261108-002`, not a push. Every public push runs the publication
gate, installed on `l1`, the canonical workstation again since 2026-11-15
(`PMD-20261115-001`), since 2026-11-08T07:25:02Z (again at 08:38:02Z; it
matches its current sources), and on `lx2` since 2026-11-10T05:24:16Z. Every public push still needs its own decision.
Exact commits, paths, lines, and commands are only in the private
`../.publication-gate/P0-20261108-001.md` (parent repository, private).

### P0 PMR-139: Beryllium public snapshot path (closed 2026-11-10)

Why: the internal release branch carries the identifier in pages, one file
name, the planning-site configuration, and `release/release.py`, all of
which `mvp/tools/snapshot.sh` would copy into the public review snapshot,
and the snapshot tool has no term check.

**2026-11-08 (136th turn):** you said the snapshot will be deleted soon and
that the Beryllium release is part of the P0 solution and proceeds outside
the hold (`PMD-20261108-004`). Finishing and publishing the release are
your own actions, with no Project Manager approval. Its public pushes still
pass the installed gate: a refusal means removing the finding from the
content, never `--no-verify` or a denylist edit. Before you create a public
repository for it, or push to an empty public remote, fetch everything and
run the gate's full audit in the repository you publish from:

```sh
python3 -I -B ~/.config/beryllium/publication-gate/bin/publication-gate audit --repo . --all-refs
```

Files you publish outside Git are not seen by the hook, and `scan-tree`
reads a compressed archive only as raw bytes, so extract each archive first
and scan the unpacked release files from the directory that holds them:

```sh
python3 -I -B ~/.config/beryllium/publication-gate/bin/publication-gate scan-tree .
```

Outside the release, do not refresh the public review snapshot or merge
that branch into `main`. When the release is finished and the snapshot is
deleted, tell the Project Manager `done`: it observes both and asks you how
to narrow or close `PMR-139` (the snapshot-tool part may become moot, as
you decide; the embedded entry in `release/release.py`, the planning pages,
the planning-site configuration, the page whose file name carries the
entry, and the two gate-run clones remain to be decided). A Beryllium session then takes what
remains, with `PMR-143` if it wishes.

### P0 PMR-140: install the publication gate (closed 2026-11-10)

**2026-11-10T05:24:16Z: installed on `lx2`; its closing `check` passed
every line** (log
`scratch/publication-gate-setup/publication-gate-setup-install-20261110T052416Z.log`),
and you reported the governance `check` done (`"done above"`). Nothing
more for you here; `PMR-140` closes when `PMR-139` closes. Earlier
(before the install): Why: the install is per
workstation and did not travel with the rsync; on `lx2` there is no
installed gate, no scoped pre-push hook, and no `beryllium-publication-gate`
skill, so a direct `git push` from `lx2` (your Beryllium release, the
threat-modeler fast-forward, or the Project Manager push) would not be
gated; `owner-actions.sh` refuses public pushes meanwhile. No global `core.hooksPath` is set on `lx2`, and the parent's private
denylist arrived intact. Run the `install` command below, then tell the
Project Manager `gate installed on lx2`; it reads the log. Then run the
read-only governance check:

```sh
bash /home/jmorris/src/beryllium-project/project-manager/scripts/beryllium-governance.sh check
```

Earlier: **Installed on `l1` at 2026-11-08T07:25:02Z, and again at 08:38:02Z:** both
closing `check` runs passed every line (logs
`scratch/publication-gate-setup/publication-gate-setup-install-20261108T072502Z.log`
and `scratch/publication-gate-setup/publication-gate-setup-install-20261108T083802Z.log`),
and the installed files match their sources. Nothing more for you here;
`PMR-138` is closed, and `PMR-140` closes when `PMR-139` closes. Kept for
later reinstalls:

Why: the gate is what refuses a public push carrying a denylisted entry. One
command from any directory; it
copies the gate, its hook dispatcher, the `beryllium-publication-gate`
skill, and the private denylist (mode 0600), adds scoped Git `includeIf`
entries, and ends with its own `check`. It refuses while a global
`core.hooksPath` is set (none is set on `l1` today). No Copilot session
restart is needed for the Git hook; new sessions pick up the skill:

```sh
bash /home/jmorris/src/beryllium-project/project-manager/scripts/publication-gate-setup.sh install
```

It prints its log path last (under the ignored
`scratch/publication-gate-setup/`); tell the Project Manager `done`, and it
reads the log. To remove it later: `publication-gate-setup.sh uninstall`.
If you installed it before the 133rd turn, run the same `install` again:
`check` then fails by SHA-256 until the corrected gate
(`PMD-20261108-002`) is copied.

## P1 security-reviewer repository replacement (no PMR)

**Done 2026-11-10T11:33Z:** the security-reviewer GitHub repository replacement is complete and public
again (`PMD-20261110-002`). Your resume run at 11:32:48Z (log
`scratch/security-reviewer-replace/resume-20261110T113248Z.log`) pushed
`main` at `8055bec` into the new repository (the gate passed, 266 items),
fetched, passed the gate's `audit --all-refs` (268 items), and on your
`public` answer made it public; its live audit passed (267 items). A
second run at 11:34:13Z found nothing to push and re-confirmed. You said
`"done"` (11:34Z). The Project Manager's own live audit at 11:35Z passes
and the gate's probe reads the repository as public. The replaced
commits left GitHub with the deleted repository; copies taken elsewhere
while it was public are beyond reach. The P0 hold, including its
security-reviewer clause, was lifted on 2026-11-10 (`PMD-20261110-003`). Nothing more for you here.

**2026-11-10: you chose to delete and recreate the GitHub repository
instead of the Support request** (`PMD-20261110-002`; no issues, pull
requests, or releases, and stars and watchers don't matter).

**2026-11-10T09:16Z: half done.** Your run of the script (log
`scratch/security-reviewer-replace/replace-20261110T091355Z.log`) found 0
issues, pull requests, and releases, deleted the old GitHub repository
(09:15:44Z), so the replaced commits are gone from GitHub, and created
the new private, empty repository; all five pushes of `main` then failed
with GitHub HTTP 408 (the gate passed each, 266 items). The clone is
intact, clean at `8055bec`. You said exactly `"puh failed with 408
errors, will retry in a couple of hours from hotel. what can we continue
with?"` (about 09:22Z). Resume on a better network with
`bash ~/scripts/security-reviewer-replace-resume.sh`, which tries HTTPS,
then SSH to the same repository (no remote change), re-audits, and asks
before going public.

**One command does all of it, with a log** (your direction, 2026-11-10:
`"if you need me to do a bunch of things and paste things back, make a
script for me to run with logs you can review"`):

```sh
bash ~/scripts/security-reviewer-replace.sh
```

It checks the clone (clean, `8055bec`, gate audit passing) and that the
repository has no issues, pull requests, or releases; refreshes `gh`'s
`delete_repo` permission if needed; asks you to type
`delete security-reviewer` before deleting; creates the private
repository; pushes `main` through the gate (retrying GitHub timeouts);
fetches and re-audits; then asks you to type `public` to return it to
public, running the live audit afterwards. It logs to
`project-manager/scratch/security-reviewer-replace/`. Then say `done`.

The individual steps, for reference. Run each line from any directory, in order. Why: deleting the GitHub
repository removes the replaced commits that anyone holding their IDs can
still open; recreating it from the clean clone gives back only the
repaired `main`, so no Support request is needed (`PMD-20261110-002`).
The local clone is clean at `8055bec` and passes the gate's full audit
(2026-11-10T09:02Z).

1. Give `gh` permission to delete repositories (skip if already granted;
   it may open a browser):

   ```sh
   gh auth refresh -h github.com -s delete_repo
   ```

2. Delete the GitHub repository (irreversible for you; stars, watchers,
   and settings go with it):

   ```sh
   gh repo delete beryllium-project/security-reviewer --yes
   ```

3. Create it again, private:

   ```sh
   gh repo create beryllium-project/security-reviewer --private
   ```

4. Push only `main` from the existing clone (the installed gate scans it
   as public first; stop on any refusal):

   ```sh
   git -C /home/jmorris/src/beryllium-project/security-reviewer push origin main
   ```

5. Refresh the clone's view of GitHub:

   ```sh
   git -C /home/jmorris/src/beryllium-project/security-reviewer fetch --prune --tags origin
   ```

Then tell the Project Manager `done`. It runs the gate's
`audit --all-refs` of the clone; when that passes, it gives you the one
`gh repo edit ... --visibility public` line, and after you run it,
confirms the live public view with `audit --remote origin`.

Earlier plan, superseded for its Support request and timing:

## P1 security-reviewer purge and return to public (no PMR, superseded)

`PMR-138` closed on 2026-11-08 (135th turn). Done: private
(between 07:23:36Z and 07:27:14Z); the gate install (07:25:02Z, again at
08:38:02Z); the owner session (07:25:13Z until it exited before 08:39Z);
your rewrite as the single commit `8055becd9b785ffa8bf389b15eb5adbafaf86036`;
the gate audit (the Project Manager's passed at 08:40:28Z); your force
push with lease and fetch; and the Project Manager's `audit --all-refs` of
the local clone (passed: 3 refs, 268 items, 09:31:25Z). `PMR-118` and
`PMR-123` are verified against that commit and closed.

Why the rest matters: GitHub keeps the replaced commits reachable by their
IDs until its Support runs a garbage collection, and those IDs were public
while the repository was, so making it public again first would reopen
them. Both steps are yours, because the Project Manager sends no external
request and changes no visibility. The exact text is only in the private
`../.publication-gate/P0-20261108-001.md`.

1. Send the GitHub Support request drafted in the private note's step 6;
   it names no denylisted entry. Fill in the new `main` above and confirm the
   pull-request count first. GitHub may decline non-credential data.
2. Make the repository public again (private note, step 7): recommended
   only after Support confirms the garbage collection and cached-view
   removal, and only after the gate's `audit --all-refs` passes following
   a full fetch. If Support declines, tell the Project Manager whether to
   stay private, go public anyway, or replace the GitHub repository.
3. Tell the Project Manager `done` after the return to public; it confirms
   the live view with `audit --remote origin`.

## P1 Backup and checks on `l1` (no PMR) — done 2026-11-10

**Done on `lx2`, recorded 2026-11-15 (`PMD-20261115-001`).** Your run at
2026-11-10T08:57:46Z completed all three steps: the governance `check`
passed every line on `lx2`; the CHERI notes remote check ran (next
section); and `owner-actions.sh` pushed threat-modeler `c4126b6..aba3350`
to the public `origin` after the gate passed (45 items) and your y answer,
which published those commits, then fetched every reachable remote. Logs:
`scratch/l1-backup-and-checks-20261110T085746Z.log`,
`scratch/cheri-notes-remote-check-20261110T085746Z.log`, and
`scratch/owner-actions/owner-actions-20261110T085759Z.log`. Do not re-run
it for the move: threat-modeler has nothing to push, and its final fetch
would touch the running Beryllium session's checkout. Earlier text:

**2026-11-10 update:** the workspace is on `lx2` since the rsync
(`PMD-20261110-001`). Run this script on `lx2` only, and only after the
`PMR-140` install there (done 2026-11-10T05:24:16Z); never on `l1`. Its name is historical; its root is
the same path, and its governance `check` then checks `lx2`.

**2026-11-08 update (on `l1`):** the publication gate is installed (`PMR-140`
above). Since `PMD-20261108-001`, step 3's `owner-actions.sh` runs the gate
before each push step. Security-reviewer has nothing to push (its P0 repair push
under `PMR-138` is done), and threat-modeler's
six commits pass the gate. The workbook's November branch is already on its
private `origin`. The older text below is otherwise unchanged.

**Run it while the Beryllium, analysis-workbook, and security-reviewer
sessions are idle** (you reported the first two active on 2026-11-05; the
security-reviewer owner session ran from 2026-11-08T07:25:13Z and exited
before 08:39Z): its
last step fetches every
registered repository, which updates remote-tracking refs inside those
checkouts. Not run yet: no `scratch/l1-backup-and-checks-*.log` existed on
2026-11-08.

Why: you returned the workspace to `l1` by rsync on 2026-10-25
(`PMD-20261025-001`) and said exactly `"everything important should be
committed and pushed, gh is a backup"` (`PMD-20261025-002`). Maintained
inspection found committed work on no remote: Beryllium's active
`beryllium/mvp-m0` after its 2026-10-24 backup (plan revision M0-C's
implementation, a harness fix, the lock refresh, and the campaign-2
records), threat-modeler's six commits, and security-reviewer's two
(`PMR-111`). The `l1` governance install has not been checked since the
return, and the CHERI notes remote check (next section) has not run. The
Project Manager pushed its own and the parent's 129th-turn commits (live
`ls-remote` verified them on 2026-11-05); it never pushes a component.

Run this in a terminal on `lx2` (after the gate install) while the
Beryllium, workbook, and security-reviewer sessions are idle. It changes no Copilot
configuration, so no other governed session needs to stop for its hook
check:

```sh
bash /home/jmorris/src/beryllium-project/project-manager/scratch/l1-backup-and-checks.sh
```

It runs three steps in order (revised 2026-11-08: the former Beryllium
`beryllium/mvp-m0` step and the security-reviewer push are removed):

1. the read-only governance `check`;
2. the read-only CHERI notes remote check, which also writes its own log;
3. `owner-actions.sh --only review,push_tm,fetch_snapshot`, which reviews
   the commits, runs the publication gate, then asks y/N before
   threat-modeler `main` to `origin`. The repository is public, so y
   publishes its six commits (agent-configuration and handoff changes; the
   threat model itself is unchanged; they pass the gate); answer n to skip.
   It then fetches every reachable remote and prints the restart snapshot.

The logs are `scratch/l1-backup-and-checks-<UTC>.log`,
`scratch/cheri-notes-remote-check-<UTC>.log`, and the newest file under
`scratch/owner-actions/`. Then tell the Project Manager `done`; it reads
the logs and verifies each push from the fetched refs. If `check` fails,
follow `../REHYDRATE.md` section 4 with no other governed Copilot session
running, then start new sessions.

## P1 CHERI-RISC-V notes history check (no PMR) — resolved 2026-11-16

**Resolved (`PMD-20261116-001`):** you said exactly `"cheri notes history,
can't remember, assume yes"`, so the Project Manager treats the 2026-10-21
replacement as intended (your directed assumption, not an established
fact). `main` at `888f658` is canonical and the earlier history,
including the three never-pushed commits, is treated as lost with no
recovery. The startup re-adoption is P3 `PMR-158` below, and the
fourteen pending pointers for this owner are triaged in a later
coordination turn. Nothing more for you here. Earlier text:

**2026-11-15 update: step 1 is done; your answer (step 2) is next.** Your
backup run on `lx2` at 2026-11-10T08:57:46Z (log
`scratch/cheri-notes-remote-check-20261110T085746Z.log`) found the remote
holding only `refs/heads/main` at `888f658` and no tag; GitHub reported
the repository private, default branch `main`, not archived, last pushed
2026-10-21T08:06:10Z, three seconds before the checkout's `packed-refs`
write. So no remote branch or tag holds `34a8b50` or `cd7dc81`; whether GitHub keeps
those objects unreferenced is unknown. The `l1` checkout is unchanged.
Earlier text:

Why: the CHERI notes checkout (`../agentic-os-research/cheri-riscv-notes`)
is `main`-only at `888f658` and contains none of the recorded commits, on
`l1` (2026-10-25) exactly as on `lx2` (2026-10-23). The 128th-turn audit
found, from its Git metadata, that it is the same registered repository:
`origin` is `agentic-os-research/cheri-riscv-notes`, `ORIG_HEAD` is the
recorded `main` `6553092`, `FETCH_HEAD` is the recorded backup tip
`34a8b50` of that remote's `docs/reconcile-project-status`, and
`packed-refs` holds only `main` and `origin/main` at `888f658`; on `l1`
the reflogs are also empty. Its earlier history was replaced and pruned,
and when it last fetched or pushed, the remote's `main` was `888f658`. File
and Git-metadata times place the replacement on 2026-10-21 between
06:25:09Z, when your DASICS workbook session recorded CHERI notes still at
`7f67154`, and 08:06:13Z, when `packed-refs` was written; that is 23:25 on
2026-10-20 to 01:06 on 2026-10-21 at UTC-7. The Project Manager infers no
cause. The three never-pushed commits (`PMR-114` work `8d1bc9d` and return
`7fb49f4`, and Project Manager carry `7f67154`) were last known in the
`l1` copy, which now holds none of them, so no local copy is known on any
workstation; they are presumed lost unless you hold another copy. Their
content (startup adoption and handoff wording) can be re-requested once
the checkout is resolved. If the remote was rewritten, its backups of the
earlier history (`34a8b50` and `archive/gim-wiki` at `cd7dc81`) may be gone
too.

1. Step 2 of the P1 script above lists the remote's branches and tags, the
   repository's GitHub visibility and last push time, and the `gh` account
   used, and runs no write, fetch, or push. To run it alone:

   ```sh
   bash /home/jmorris/src/beryllium-project/project-manager/scratch/cheri-notes-remote-check.sh
   ```

2. Tell the Project Manager whether you, or a session at your direction,
   replaced that history on purpose, so that it can record a named
   decision. If it was intended and the new history is canonical, the
   Project Manager can re-raise the lost startup adoption as a new
   request; if it was not, recovery is your action under the component's
   own rules.

Default until then: start no CHERI notes owner session and expect no
Project Manager carry there. The P1 script's final fetch only updates
remote-tracking refs; if the remote still holds the earlier branches, they
then appear as remote-tracking refs. The Project Manager never fetches,
clones, copies, or recovers a repository.

## P1 Back up the analysis-workbook (no PMR) — done 2026-11-26

**Done (153rd turn).** Your helper run, started at 2026-11-26T04:12:35Z,
pushed `main` (57 commits, `4cf44d0..2a44ecb`) to the private `origin`
and verified it; `main` is 0/0 with `origin/main`. The log is
`scratch/owner-actions/owner-actions-20261126T041235Z.log`.

To back up the coordination repositories, say `push both` to the Project
Manager; no command is needed. The optional checkout step is in "P3
Workbook checkout branch" below.

Earlier text:

Why: the workbook's `main` is 57 commits ahead of its private `origin`.
The Supervisor Domains v0.9 review (`2bee820`), the CopyFail session
(`88b4e3a`), and the queue reconciliation (`0f8dab7`, `61bb7c1`,
`c8162ff`, `2a44ecb`) exist only on this workstation, and you directed
that GitHub is the backup (`PMD-20261025-002`).

Why you: the Project Manager pushes no component.

Because `main` now equals `integration/all-work-private`, one helper run
backs all of it up to the private `origin`
(`beryllium-project/analysis-workbook-private`). The helper shows the
commits and asks before pushing. The remote is private, so the gate
passes it without scanning and nothing is published. Run it when no
workbook session is writing:

```sh
cd /home/jmorris/src/beryllium-project/project-manager && bash ./scripts/owner-actions.sh --only review,push_awb
```

The `public` remote stays push-disabled. The local branch
`public-candidate/analysis-workbook-framework` (`2bf4899`, a
clean-history candidate) is not contained in `main` and has no upstream;
backing it up is a separate choice in a workbook session.

Two queue status edits also remain due in the workbook (`PMQ-053` and
`PMQ-054`, both `duplicate`). The Project Manager carries them itself in
a later turn, when the workbook is clean and idle. A carry made with
`integration/all-work-private` checked out reaches the backup only after
`main` is fast-forwarded again, because `push_awb` pushes `main`.

## P1 PMR-163: reconcile the analysis-workbook queue — closed 2026-11-26

**Closed (152nd turn).** Your launcher session, started at
2026-11-26T01:58:03Z, merged `main` into `integration/all-work-private`
and reissued the CopyFail session's eighteen pointers as
`PMQ-140`..`PMQ-157` (old number plus 106). On your direction "fast fwd
main to this line" it then fast-forwarded `main`, so both branches carry
the same queue at `2a44ecb`. The Project Manager checked the queue
against its ledger, the live queue check passes, and the seven pointer
requests are unblocked. Nothing was pushed, so the section above is the
backup. Nothing here needs rerunning; the text below is historical.

Earlier text for `PMR-163`:

Why: two lines of the workbook have handed out the same eighteen queue
identifiers. Your 2026-11-24 CopyFail session (`AWB-20261124-001`) ran on
`main`, whose queue ended at `PMQ-033`, and numbered its eighteen
pointers `PMQ-034`..`PMQ-051` (with `DISC-034`..`DISC-051`). The research
line (through `624ce26`, now contained in local
`integration/all-work-private`) had already used `PMQ-034`..`PMQ-137`
for other sources, and the Project Manager's ledger and seven open
pointer requests cite those. With `main` (`88b4e3a`) checked out, the
live queue check fails (86 ledgered rows are absent), and anyone reading
`PMQ-034`..`PMQ-051` from the checked-out queue gets the wrong sources
(`PMD-20261125-003`).

Why you: identifier allocation and session records belong to the
workbook owner, outside what the Project Manager may carry, and choosing
the line that carries the queue, with any branch switch, merge, or
cherry-pick, is yours.

What the session does: it reissues the CopyFail session's eighteen
pointers under identifiers no workbook branch has used, under the
workbook's own append-only rules; brings them onto one line that also
carries every earlier row `PMQ-001`..`PMQ-137` unchanged; leaves that
line checked out; validates; commits locally; and records the old-to-new
mapping in its return. Recommended default, which you may change in the
session: use `integration/all-work-private` as that line, only because it
contains `624ce26`; the Project Manager has not read that branch. Nothing
is pushed.

Confirm the workbook is clean and no other session is working there
(it was clean, with no Copilot session running, at 2026-11-25T08:33Z),
then start the owner session:

```sh
bash /home/jmorris/src/beryllium-project/project-manager/scripts/owner-session.sh launch analysis-workbook PMR-163
```

Then tell the Project Manager `done`. It verifies with
`bash ./scripts/pull-queues.sh check`, ledgers the reissued rows,
unblocks the pointer requests, and closes `PMR-163`.

Until then the Project Manager triages and edits nothing in the workbook
queue, and `PMR-131`, `PMR-135`, `PMR-136`, `PMR-137`, `PMR-152`,
`PMR-153`, and `PMR-154` wait. `PMR-107` (`PMQ-031`..`PMQ-033`) is
unaffected.

Backup, separately and by your push: the CopyFail session commit
`88b4e3a`, the Supervisor Domains v0.9 review `2bee820`, and the
clean-history framework candidate `2bf4899` are on no remote as last
fetched. Under your direction that GitHub is the backup
(`PMD-20261025-002`), push the lines you want kept to the private
`origin` after the session; `owner-actions.sh --only review,push_awb`
pushes `main` only. The `public` remote stays push-disabled.

## P2 Back up the batch results (no PMR)

Why: the batch's commits exist only on this workstation, and you directed
that GitHub is the backup (`PMD-20261025-002`). The Project Manager
pushes no component, so these are yours.

**Communications and the CHERI notes (private remotes as you created
them, so a backup only; the Project Manager has not checked the
communications visibility itself).** One line pushes both:

```sh
git -C /home/jmorris/src/beryllium-project/communications push origin main && git -C /home/jmorris/src/beryllium-project/cheri-riscv-notes push origin main
```

The CHERI notes push starts that repository's validation workflow, which
now also runs the new tasking check; the owner could not run the workflow
locally, so look at its result once.

**Provenance-review (public remote; pushing publishes).** It is seven
commits ahead: the three inventory commits (`535a591`, `5b2ef38`,
`b249346`) and the batch's four. Under `PMD-20261125-002` each public
push is your own decision. The gate's read-only check of the seven passes
(44 items), which is not approval. If you want them public:

```sh
git -C /home/jmorris/src/beryllium-project/provenance-review push origin main
```

The installed gate hook runs first and refuses the push on any finding.
Afterwards tell the Project Manager `done`; it verifies with fetched refs
and the gate's live audit.

## P2 PMR-162: Align provenance publication rules — closed 2026-11-26

**Closed (154th turn).** The owner aligned the rules in the batch (work `7e95bdf`, return `ee6caa8`; local and
unpushed). Do not rerun it. The push decision is in "P2 Back up the batch results". Earlier text follows.

You decided that `PRV-20260828-001` and `PRV-20260901-001` stay public
as they are. Future packages may be published, with each public push
passing the gate and separately confirmed by you (`PMD-20261125-002`).
The inventory under `PMD-20261125-001` is complete at `535a591`, with
addenda `5b2ef38` and `b249346`; all three are local and unpushed. None
is included in the decision to leave already-public packages as is.

The alignment is owner-only. Keep existing packages and historical
checklists unchanged. Retain private-by-default intake and the existing
promotion, licensing, redistribution, and evidence-clearance checks;
actual visibility and push confirmation are separate. Do not copy
inventory details into policy or tests. `PMR-066` stays separate.

The request is committed and generated tasking is current (committed in
the 151st turn). Provenance `main` was observed clean at
`b249346` on 2026-11-25T08:29Z, with no Copilot session running there at
08:33Z. That is point-in-time evidence: confirm that it is still clean
and that the earlier owner session has exited. Then use a direct owner
session, since provenance-review has not adopted the tasking resolver:

```sh
cd /home/jmorris/src/beryllium-project/provenance-review && copilot --no-auto-update --yolo --model claude-opus-5.5 --reasoning-effort max --context long_context -i "Carry only PMR-162 from ../project-manager/outbox/component-requests.md and ../project-manager/records/decisions/PMD-20261125-002-provenance-package-publication.md using file tools only. Run no parent or sibling commands. Leave existing packages unchanged, validate with this repository's tests, commit locally, and append a non-sensitive return to HANDOFF.md using ../project-manager/templates/owner-return.md. Do not push."
```

Report the owner return commit to the Project Manager. No push, licensing
or evidence clearance, promotion, or visibility change follows.

## P1-P4 publication-gate adoption (`PMR-141`..`PMR-150`)

Its P1 requests are closed; the open ones are P2 to P4.

**2026-11-26 (154th turn):** communications adopted the gate (`PMR-148`,
work `e484a0d`, return `40538bb`; local and unpushed), and both
threat-modeler profiles load the gate skill at runtime (`PMR-161`). Both
are closed. Open: `PMR-143`, `PMR-145`, `PMR-146`, `PMR-147`, `PMR-149`,
and `PMR-150`.

**2026-11-25 (151st turn):** provenance-review's gate adoption
(`PMR-144`, work `03bf55e`) and profile pins (`PMR-122`, work `22ba536`)
are verified at the shared return `5238a90`, already public, and closed.
The live publication audit passes (189 items). Nothing to rerun or push.
The separate policy alignment (`PMR-162`) is above.

**2026-11-16 (149th turn):** threat-modeler's `PMR-142` (work `e59051f`,
return `d51833d`, both pushed by you) is verified and closed; its
follow-ups are `PMR-159` (decided by `PMD-20261116-002`, now P2),
`PMR-160` (unblocked), and `PMR-161` (sections below).
**148th turn:** security-reviewer's `PMR-141` (owner commit `68f4379`) and
`PMR-151` (`015c561`) are verified and closed.

Each component adds a short `Publication gate` instruction section, the
trigger phrase `check publication gate`, the gate command among its allowed
commands, and a contract test, then returns without pushing. Order: P1
security-reviewer (`PMR-141` with `PMR-151`) and threat-modeler (`PMR-142`,
which also corrected its handoff's description of the public `origin`),
all closed 2026-11-16; P2 Beryllium (`PMR-143`, with `PMR-157`), Helium
(`PMR-145`; otherwise parked, but its `public` remote
makes it public-bound), and XRV (`PMR-146`, after its change set is
committed); P3 analysis-workbook (`PMR-147`; its prerequisite `PMR-163`
closed on 2026-11-26) and communications (`PMR-148`, closed 2026-11-26); P4 formal verification (`PMR-149`) and OS-security
(`PMR-150`, ask first). The CHERI notes checkout, resolved on 2026-11-16
(`PMD-20261116-001`), is private with no public remote, so no gate-adoption
request is raised for it now; its startup re-adoption `PMR-158` closed on 2026-11-26. Until a component adopts, `owner-actions.sh` and the global
pre-push hook, installed since 2026-11-08T07:25:02Z, gate its public pushes.

Provenance-review adopted the tasking resolver on 2026-11-26 (`PMR-066`,
closed); the earlier inventory used direct carry, not that resolver.

## P2 PMR-159 and P3 PMR-160: threat-modeler public-content alignment — closed 2026-11-25

**Closed (151st turn):** both owner returns are verified at `21d8cc2`
(`PMR-159` work `c9c5761`, return `51764ef`; `PMR-160` work `d33d5d1`,
return `21d8cc2`). You pushed the five commits `d51833d..21d8cc2`,
including addendum `819f351`, with `owner-actions.sh --only
review,push_tm` at 2026-11-25T00:23:52Z after the gate passed, which
published them. The package remains paused, and the live publication
audit passes (349 items). Nothing to rerun or push; the launch and push
steps below are historical.

**Decided 2026-11-16 (`PMD-20261116-002`):** you said exactly `"ok to make
all threat model stuff public. push all"`. Threat-modeler's published
packages and run comparison stay public as they are, and future packages
may be pushed to its public `origin`, each push gated and confirmed by
you, so a package's `Distribution: private` and the comparison's
`Handling: private` record approval state rather than confidentiality;
evidence `Sensitivity` and `Redistribution` labels keep their meaning. The
decision covers no redistribution of any cited evidence: the ledger
entries marked not approved are the project's own component,
coordination, and intake evidence, governed by their owners' decisions.

Why a session: threat-modeler's own rules still treat `private` packages
as not publishable, and the paused `TM-20260911-001` package still calls
`origin` private. One direct session aligns the rules (`PMR-159`) and then
appends superseding delivery records to the paused package without
resuming it (`PMR-160`). Threat-modeler has no tasking resolver, so use
the direct-carry route; confirm it is clean and that the earlier session
has exited, then run:

```sh
cd /home/jmorris/src/beryllium-project/threat-modeler && copilot --no-auto-update --yolo --model claude-opus-5.5 --reasoning-effort max --context long_context -i "Carry Project Manager requests PMR-159 and PMR-160 under this repository's own rules, in that order. Read their rows in /home/jmorris/src/beryllium-project/project-manager/outbox/component-requests.md and the decision /home/jmorris/src/beryllium-project/project-manager/records/decisions/PMD-20261116-002-threat-model-content-public.md with read-only file tools, and run no parent or sibling command. Do only those requests, keeping their scopes distinct, validate with this repository's own tests, commit locally, append the owner return to HANDOFF.md using /home/jmorris/src/beryllium-project/project-manager/templates/owner-return.md, and do not push."
```

The session commits locally and does not push. Tell the Project Manager
`done`; it verifies the return. Pushing threat-modeler (the unpushed
addendum `819f351` and the new commits) is yours; the repository is
public, so it publishes, which your decision allows:

```sh
cd /home/jmorris/src/beryllium-project/project-manager && bash ./scripts/owner-actions.sh --only review,push_tm
```

Earlier text (the question as asked):

Why: threat-modeler's three threat-model packages
(`models/TM-20260901-001-helium-te-poc/`,
`models/TM-20260904-001-helium-te-poc-fable51/`, and
`models/TM-20260911-001-helium-te-poc-astra/`) record `Distribution:
private`, and its `THREAT-MODEL-RUN-COMPARISON-20260906.md` records
`Handling: private`, yet all four are in the public `origin` history. Your
2026-10-12 keep-public decision (`PMD-20261012-002`) left open whether such
content should stay. The owner raised this in its `PMR-142` addendum
(`819f351`). The labels are the component's own conservative
classification; actual sensitivity is not established.

Tell the Project Manager one choice for each part:

1. Already published: keep public as is; stop carrying it in the public
   tree from now on (history still serves it); or contain it (private
   visibility, history rewrite, or cache purge, each your own action,
   which the Project Manager records and checks with the gate).
2. Future engagements: keep pushing packages to the public repository
   (then `private` records approval state, not confidentiality); keep
   packages off the public remote, for example in a separate private
   repository; or make this repository private.

Say so if any labelled item is a real disclosure; it then becomes P0.
Until you decide, the owner notes that you may hold new threat-model
engagements and package pushes (the run is already paused); the Project
Manager sets no hold. After your decision, a
threat-modeler owner session aligns its rules under `PMR-159`, then
`PMR-160` corrects the paused package's delivery records.

## P2 Push security-reviewer's PMR-141 and PMR-151 commits (no PMR) — done 2026-11-16

**Done:** you pushed owner commits `68f4379` (publication-gate adoption)
and `015c561` (pinned launch command) yourself at 2026-11-16T08:11:34Z,
outside the helper (your answer `mine`), which published them. `main` is
0/0 with `origin/main` at `015c561`, the session's writer lock is
released, and the gate's live read-only audit of the public repository
passes (2 refs, 285 items, 08:28Z). Passing the gate is not publication
approval. Nothing more for you.

## P2 Read-only checks on `l1` after the return (no PMR) — done 2026-11-16

**Done 2026-11-16T05:36:55Z:** both checks passed every line (logs
`scratch/l1-checks-20261116T053655Z.log` and
`scratch/publication-gate-setup/publication-gate-setup-check-20261116T053655Z.log`):
the governance `check`, and the gate setup `check` (installed files and
modes, all 23 chained hook links, every `includeIf` entry, the gate's
hooks in every repository under both workspace roots, the installed
denylist, and the gate's self-test). Task launches on `l1` no longer need
the model triple passed explicitly. Nothing more for you. Earlier text:

Why: on 2026-11-15 you returned the workspace to `l1` by rsync
(`PMD-20261115-001`), and machine-local state does not travel. A
read-only listing shows the publication gate you installed here on
2026-11-08 and the governance hook script matching their current
sources, but only your checks confirm the rest: the governance `check`
(session and plan defaults; not run on `l1` since 2026-10-25; until it
passes, task launches pass `claude-opus-5.5` / `max` / `long_context`
explicitly) and the gate's setup `check` (its hooks in every repository
under the workspace roots). Both are read-only, change nothing, and are
safe while your Beryllium session runs. Run this one line on `l1`; it
saves two logs under `scratch/` (the combined output and the gate setup's
own log) that the Project Manager reads:

```sh
cd /home/jmorris/src/beryllium-project && { bash ./project-manager/scripts/beryllium-governance.sh check; bash ./project-manager/scripts/publication-gate-setup.sh check; } 2>&1 | tee project-manager/scratch/l1-checks-$(date -u +%Y%m%dT%H%M%SZ).log
```

Then tell the Project Manager `done`. If either check fails, follow
`../REHYDRATE.md` section 4 on `l1` once no other governed Copilot
session is running; never install while your Beryllium session runs.

## P2 PMR-157 and PMR-143: Beryllium internal clean-up and gate adoption

Why: the private internal Beryllium checkout and the push-disabled
release clone still carry denylisted entries (gate audit 2026-11-10:
499 and 463 findings). They are private, and the gate refuses any public
push that carries one, but removing them before that content is merged
into a published branch prevents a refused push later. Exact paths are in
the private `../.publication-gate/P0-20261108-001.md`, which also names
two push-disabled gate-run clones whose disposal this request decides.
The Beryllium planning session that reported `done` on 2026-11-10
continues, on `l1` since the 2026-11-15 return (your answer
`beryllium_running_l1`): give it both requests with `check Project Manager tasking`, or, after it ends,
start one Beryllium owner session for both:

```sh
bash /home/jmorris/src/beryllium-project/project-manager/scripts/owner-session.sh launch beryllium-hypervisor PMR-143 PMR-157
```

Then tell the Project Manager `done`; it re-runs the gate's audits.

## P2 XRV uncommitted publication-preparation change set (no PMR)

Why: XRV holds your 2026-10-23 publication-preparation change set
uncommitted: four modified tracked files, including `HANDOFF.md`, and new
licenses, MkDocs wiki and build files, tests, scripts, and a build-only
workflow. With its one local commit `7361de4`, none of it has a backup. Its
own handoff keeps publication blocked until you decide whether the existing
content and history may be disclosed, and the dirty tree blocks
`owner-session.sh` for `PMR-131`, `PMR-135`, and `PMR-152`.

Recommended, a backup only with no publication: start an XRV session from
its workspace entry; the command pins `claude-opus-5.5` / `max` /
`long_context` (`PMD-20261108-003`):

```sh
cd /home/jmorris/src/beryllium-project/cheri-hypervisor-research && copilot --model claude-opus-5.5 --reasoning-effort max --context long_context --yolo
```

Then tell it: `commit the publication-preparation change set with explicit
paths and push main to the private origin as a backup only; no visibility
change, Pages deployment, history rewrite, or force push`. Alternatively,
make the disclosure decision its handoff asks for first. The Project
Manager records no disclosure, licensing, or publication decision.

## P2 Beryllium local-only branches (no PMR)

**Stale since 2026-11-05:** maintained inspection then found Beryllium on
`beryllium/single-hart-runtime-r0` at `d776f324`, contained in
last-fetched `origin`, with local `beryllium/mvp-m10*` branches, during a
session you reported active. This section reflects the 2026-10-25 state
and is refreshed in the first turn after that session ends.

Why: as of 2026-10-25, fifteen Beryllium branch tips were on no remote
(the P1 script's former `beryllium/mvp-m0` step was removed on
2026-11-08, and the script completed on 2026-11-10):
`beryllium/doc-repro-option-a-20260929` (`c6fa7a7c`, "docs: record
reproducibility acceptance"), `beryllium/k3-b4-r6-wip`,
`beryllium/k3-b4-r7-wip`, `beryllium/k3-b5-core-wip`,
`beryllium/k3-b5-tools-wip`, the five `beryllium/kvm0-*` branches,
`beryllium/r8-c-h0-pmr-081` and `beryllium/r8-c-h0-pmr-081-v2`,
`beryllium/tool-fix-r5-wip`, `beryllium/tool-fix-r7-wip`, and retired
candidate `beryllium/r8-h0-pmr-080` (`6e93461f`), which `PMR-090` left
unpushed by your decision. Beryllium records, component-side, your
acceptance of the S3 MVP plan and the M0 plan, with M0 implementation in
progress and its second board campaign waiting on your board resets.

When you next work in Beryllium, start a session; the command pins
`claude-opus-5.5` / `max` / `long_context` (`PMD-20261108-003`):

```sh
cd /home/jmorris/src/beryllium-project/beryllium-hypervisor && copilot --model claude-opus-5.5 --reasoning-effort max --context long_context --yolo
```

Tell it which local-only branches to back up to the private `origin`
(default: all except `6e93461f`, unless you revisit that decision), with no
force push, tag, or merge into the development branch. The Project Manager
writes nothing in Beryllium, and no Project Manager gate follows.

## P3 Workbook checkout branch (no PMR): optional

Your choice: switch the workbook's checkout to `main`. Why: the checkout
is on `integration/all-work-private`, which has no upstream, while the
backup helper pushes `main`. Both name the same commit today, so the
switch changes no file. Afterwards a later backup is the one helper
command again, and the Project Manager can apply the two pending queue
status edits (`PMQ-053` and `PMQ-054`, both `duplicate`). Without the
switch, each later backup needs `main` fast-forwarded first. Run it only
when no workbook session is open:

```sh
git -C /home/jmorris/src/beryllium-project/analysis-workbook switch main
```

## P3 PMR-161: threat-modeler skill-loading probe — closed 2026-11-26

**Closed (154th turn).** In the batch, each profile loaded the gate skill through the skill tool; the
maintainer then ran the gate's `check`, and the orchestrator only gave the command. Nothing changed in the
repository. Two limits: the probes were non-interactive, and the probe prompt named the skill. If you ever
see an interactive session fail to load the skill on the phrase alone, tell the Project Manager; the
commands below still work for your own check. Earlier text follows.

Why: the new `Publication gate` sections assume both threat-modeler
profiles can load the user-level `beryllium-publication-gate` skill, but
neither declares a skill tool, and static tests cannot show runtime tool
access. In two fresh sessions, say `check publication gate` and note
whether each loads the skill (the maintainer then runs the gate's
read-only `check`; the orchestrator only gives you the command):

```sh
cd /home/jmorris/src/beryllium-project/threat-modeler && copilot --model claude-opus-5.5 --reasoning-effort max --context long_context --agent threat-model-maintainer
cd /home/jmorris/src/beryllium-project/threat-modeler && copilot --model claude-opus-5.5 --reasoning-effort max --context long_context --agent threat-modeler
```

Tell the Project Manager what each did. If either cannot load the skill, a
threat-modeler owner session chooses under `PMR-161` between declaring the
needed tool and reading the installed skill file directly.

## P3 PMR-158 and P4 PMR-165: CHERI notes startup re-adoption and pointer triage — PMR-158 closed 2026-11-26

**154th turn.** `PMR-158` is closed (work `394678d`, return `313c71a`; local and unpushed); do not rerun it.
`PMR-165` waits for your answer in "P4 PMR-165: your D4 answer" below. Earlier text follows.

Why: your 2026-11-16 direction made the CHERI notes `main` at `888f658`
canonical (`PMD-20261116-001`), but that history lacks the Project
Manager tasking startup and handoff wording that the lost `PMR-114` and
`PMR-119` commits carried. `PMR-158` restores them in one owner session.
The checkout has no tasking resolver yet, so use the direct-carry route.

P4 `PMR-165` (2026-11-26) asks the same owner to decide nineteen workbook
pointers: fourteen that waited for this checkout to be resolved and five
from your CopyFail session. It is research intake, and the owner's D4
gate needs your explicit approval before any reference enters its
inventory. The command below carries both requests in order; to do
`PMR-158` alone, tell the session to stop after it.

Confirm the checkout is clean and no other session is active there, then
start:

```sh
cd /home/jmorris/src/beryllium-project/cheri-riscv-notes
copilot --no-auto-update --yolo --model claude-opus-5.5 --reasoning-effort max --context long_context -i "Carry Project Manager requests PMR-158 and then PMR-165 under this repository's own rules, keeping their scopes distinct. Read their rows in /home/jmorris/src/beryllium-project/project-manager/outbox/component-requests.md with read-only file tools and run no parent or sibling command. For PMR-165, read only the named rows of /home/jmorris/src/beryllium-project/analysis-workbook/outbox/pm-queue.md, and ask me before any reference enters the canonical inventory (gate D4). Validate with this repository's own checks, commit locally only if this repository's rules allow agent commits (otherwise leave the change for the responsible human to commit), append the owner return to meta/handoff.md using /home/jmorris/src/beryllium-project/project-manager/templates/owner-return.md, and do not push."
```

Then tell the Project Manager `done`; it verifies the return. Private
repository with no public remote; no publication, licensing, or gate
follows.

## P3 Beryllium stage reconciliation (no PMR)

Beryllium's committed instructions (at `977dd4ee`) record, component-side:
responsible-human acceptance of B0-B7; the 2026-10-08 drop of the KVM0
workstream and R8 stages H1-H4 (owner-recorded `r8=drop`; a new accepted
plan may recreate either); S1 authorized on 2026-10-16 and accepted at
`fd670dcd` on 2026-10-18; the project review `480dab72` and its revision
plan `07541c59` accepted; the S2 plan `5ce7827f` (2026-10-19) and security
model v1 `0e3eec8b` (2026-10-22) accepted; S3 directed on 2026-10-22; the
S3 MVP plan accepted at `93967fba` and the M0 plan at `4d129808` (both
2026-10-23); M0 plan revisions M0-A to M0-C presented for acceptance with
M0's result packet; and M0-5 RAM-only kexec board runs on the COM260.
They also record sessions run on `claude-fable-5.1` by your choice,
including the S3 revision, acceptance, and M0-plan sessions, outside the
single-model SOP `PMD-20261006-001`, and that on
2026-10-18 you directed `override pinning and use fable 5.1 for everything,
re-run the research agents, apply changes if any` for that session only,
with the governance hook's required model edited for that run and restored
afterwards. Project Manager records keep K3 hardware
`NOT RUN`, K0-X/K0-R blocked, H1-H4 not authorized, and R8-H0 a committed
candidate, not accepted, and they record none of these component-side
acceptances. The communications handoff at `1f66802` adds unverified
component-side claim that Beryllium release candidate 3 board evidence
has overtaken the K3 `NOT RUN` wording (its other claim, a public review
snapshot `beryllium-project/beryllium-hypervisor`, is confirmed on
2026-11-08 by the Beryllium owner record and the gate's probe); Beryllium
has also moved well past the state above (see the P2 note). These join this
question, and the Project Manager re-reads Beryllium's records when your
Beryllium session is idle.
This question is reconciled only from a named
responsible-human record: tell the Project Manager which component-side
acceptances, authorizations, drops, and SOP exceptions its records should
carry. No gate follows from this runbook.

## P3 Beryllium session-state worktrees (no PMR)

**2026-11-15 on `l1` (`PMD-20261115-001`):** still not listed by
`git worktree list`.

**2026-11-10 on `lx2` (`PMD-20261110-001`):** `git worktree list` no
longer lists these five registrations. Whether they were pruned, and
whether `66eaa7f7` still exists, are unknown until a Beryllium session
reports it; the options below apply only if they still exist. Earlier
text:

`PMR-127` repaired seven Beryllium linked-worktree registrations, which are
clean on `l1`. The owner retained five more, unrepaired, unpruned, and
unlocked, registered under a former Copilot session-state directory under
`~/.copilot/session-state/`; the exact directory and the five admin ids are
in the Beryllium `planning/HANDOFF.md` section "PMR-127 owner-session
checkpoint". On `l1` (2026-10-25 `quiescence`) their directories are
absent and Git reports them prunable; on `lx2` the directories existed,
with links naming the former `lx2` root, so anything left uncommitted in
them is only on `lx2`. The owner's worktree list
puts one of them, `source-first-corrected-validation`, at `66eaa7f7`,
which no branch contains. `quiescence` keeps failing on them.

Default: do nothing now. When you choose, have a Beryllium owner session
do one of these:

1. keep `66eaa7f7` on a branch and back it up, then let the registrations
   go;
2. lock them with `git worktree lock`; or
3. let them go once nothing in them is needed.

On `l1` the owner reported that default `git gc` could prune them from
about 2026-12-28. Tell the Project Manager your choice; it allocates an
owner request if one is needed. The Project Manager never repairs, locks,
or prunes worktrees.

## P4 PMR-165: your D4 answer (`PMR-165-Q01`)

Why it is yours: the CHERI notes repository lets no reference into its
bibliography without your explicit approval (its gate D4). The owner
session reviewed the nineteen workbook pointers and recorded nothing. Its
proposal is in `cheri-riscv-notes/meta/handoff.md` under "Project Manager
return".

It proposes eight metadata-only entries:

| Pointer | What it is |
| --- | --- |
| `PMQ-038` | DASICS, peer-reviewed in-process compartmentalization on RISC-V |
| `PMQ-041` | Survey of hardware-assisted intra-address-space protections |
| `PMQ-048` | Survey on thwarting memory corruption in RISC-V |
| `PMQ-056` | CHERI-TrEE enclaves on capability machines |
| `PMQ-060` | CHERI-Alliance purecap OpenSBI branch |
| `PMQ-149` | Morello Linux PCuABI kernel mode |
| `PMQ-150` | CHERI Alliance Linux adaptation roadmap |
| `PMQ-151` | MMU-less Linux CHERI purecap case study |

It treats `PMQ-152` as already covered by an existing entry and declines
the other ten (`PMQ-037`, `PMQ-039`, `PMQ-040`, `PMQ-042`, `PMQ-043`,
`PMQ-045`, `PMQ-046`, `PMQ-047`, `PMQ-110`, `PMQ-148`).

Tell the Project Manager one of: `record nothing` (the safe default),
`approve the eight`, or the pointers you approve. Approval lets a later
owner session add metadata-only entries and commit locally. It allows no
copying of source content, no push, and no publication. Then start that
owner session:

```sh
bash /home/jmorris/src/beryllium-project/project-manager/scripts/owner-session.sh launch cheri-riscv-notes PMR-165
```

## CRQ-004 single-model SOP alignment (`PMD-20261006-001`) — complete 2026-11-25

The responsible human's `CRQ-004` instruction
(`component://analysis-workbook/outbox/requests/CRQ-004-single-model-low-overhead-sop.md`
at `4cf44d0`) is recorded by `PMD-20261006-001`: every agent, sub-agent, and
task uses `claude-opus-5.5` with reasoning effort `max` and context tier
`long_context`; different-model iterative evaluation reviews, separate scope
reviews, and deep security reviews are not standard practice; and a security
review runs only on explicit responsible-human request, on the same model.
Component agent profiles lie outside the Project Manager's carry classes, so
each alignment below is an owner request performed in an owner session.
The analysis-workbook profiles and the Beryllium instructions are already
aligned, so no Beryllium SOP request is allocated; Beryllium's closed
`PMR-133` was separate tasking-contract housekeeping. Threat-modeler is
aligned too: `PMR-121` closed on 2026-10-13 (work `c156c0a0`, return
`aba33507`, both pushed to the public `origin` by your 2026-11-10 backup
run).

For any launcher-based owner session below, wait until the Project Manager
commits and regenerates tasking; the launcher refuses a dirty Project
Manager worktree or stale tasking. `owner-session.sh` accepts an optional
`--agent <component-agent>` and, since `PMD-20261108-003`, always passes
`--model claude-opus-5.5 --reasoning-effort max --context long_context`
(no override). The ordinary default context performs owner maintenance.

**Model check for every session below.** The session must run on
`claude-opus-5.5` / `max` / `long_context`; every command here pins all
three, so this check only confirms them. As soon as Copilot opens (press
`esc esc` if the first turn has already started), run `/model`. If it shows
another model, effort, or context tier, switch to `claude-opus-5.5` with
`max` effort and the `long_context` tier, check `/subagents` if sub-agent
defaults were customized, and then let the owner continue. Do not let the
owner edit on any other model.

**Direct carry precedent.** The `PMR-122` session used the same direct
human-carry path as closed `PMR-121`; it read the request with file tools
and ran no parent or sibling command. Neither session adopted tasking
startup; `PMR-066` stays separate and threat-modeler's `PMR-064` stays
parked. This direct ordinary session is a recorded exception, under
`PMD-20261006-001`, to the rule that the human receives one exact launcher
command instead of prompt text. It takes neither the per-component writer
lock nor the PMR-108 global reservation, and it writes no preflight log.
Before starting it, confirm that the component is clean and that
no other Copilot session, `owner-session.sh`, `owner-recovery.sh`, or
`maintenance-reservation.sh` run is active for that component. If the owner
reports any mismatch, it stops.

### P3 PMR-122: provenance-review repin — closed 2026-11-25

**Closed (151st turn):** the owner repinned all three profiles in
`22ba536`; verified with return `5238a90` on public `main`. The owner
reported passing validation, and no `reviews/PRV-*` package changed.
Nothing to rerun or push. `PMR-066` closed on 2026-11-26 (work `16ab7c6`).

### P3 PMR-151: security-reviewer launch commands (`PMD-20261108-003`) — closed 2026-11-16

**Closed (148th turn):** owner commit `015c561` pins `README.md` line 158
and `AGENT-INTERFACE.md` line 40 to this launch, with a contract check;
verified against the files. Nothing to rerun; the component's own launch
is now:

```sh
cd /home/jmorris/src/beryllium-project/security-reviewer && copilot --model claude-opus-5.5 --reasoning-effort max --context long_context --agent security-reviewer
```

Earlier text:

Every Copilot CLI launch the Project Manager gives now names
`--model claude-opus-5.5 --reasoning-effort max --context long_context`. Security-reviewer's own
`README.md` and `AGENT-INTERFACE.md` still give its launch command without
a model. The `PMR-138` owner session did not select it and has exited.
Select it with P1 `PMR-141` (gate adoption) in the next security-reviewer
owner session; agents may not run Git there, so you commit its edits,
and, with the hold lifted on 2026-11-10, pushing them is your decision
(the gate checks the push):

```sh
cd /home/jmorris/src/beryllium-project/project-manager
bash ./scripts/owner-session.sh launch security-reviewer PMR-141 PMR-151
```

### Closed: PMR-123 and PMR-118

Verified against replacement commit `8055bec` and closed on 2026-11-08
(135th turn), after `PMR-138` closed. Nothing for you to do.

## Human-run script output

Responsible-human preference, stated exactly on 2026-09-21: `"next time,
script should log the output and you retrieve it"`. Future human-run scripts
must write timestamped output under a Project Manager-owned ignored
`scratch/` path, print the exact log path, and leave retrieval to the Project
Manager instead of asking the human to paste command output. If logging cannot
be made reliable, stop and explain that exception before asking for output.
The current recovery launcher writes its state log and private terminal
transcript under ignored `scratch/owner-recoveries/` and prints both paths.
The transcript may contain sensitive interactive output and is never copied
wholesale into a durable record.
The ordinary owner-session preflight log is the narrow exception to the
print-path convention: its path is intentionally not printed, which keeps
launcher stdout/stderr unchanged (the Copilot arguments gained only the
model pin of `PMD-20261108-003`). The Project Manager
retrieves the newest component/PMR-matched file directly from fixed ignored
`scratch/owner-sessions/preflight/`; it contains only the documented
fixed-field state, never command output or a transcript.
`scripts/beryllium-governance.sh` does not yet follow this preference: it
writes no log, so its `check` and `install` results reach the Project
Manager only through your report, which the Project Manager records as
unverified responsible-human evidence, unless a logging wrapper runs it.
On 2026-10-23 you ran it through the ignored wrapper
`scratch/lx2-setup.sh`, whose log the Project Manager read. The ignored
wrapper `scratch/l1-backup-and-checks.sh` (P1 above, run on `lx2` on
2026-11-10) ran `check` and logged it; on `l1` your P2 read-only line
logged both checks on 2026-11-16.

## Completed: private communications repository (no PMR)

On 2026-11-05 you asked the Project Manager to register `communications/`
as a private repository in the `beryllium-project` organization
(`PMD-20261105-001`), ran the one-line `gh repo create
beryllium-project/communications --private --source ... --remote origin
--push`, and said `done` (08:54Z). Maintained inspection at 08:55Z shows
`main` at `1f66802` tracking `origin/main` 0/0 with remote `origin` at
`beryllium-project/communications`; the Project Manager did not check the
repository's visibility independently. The component's ignored `scratch/`
folder (three prompt files) stays local by its own `.gitignore`. Do not
re-run the command.

Done in part on 2026-11-26: the handoff at `40538bb` records the
registered state and no longer plans a registration request. The README
paragraph that still calls the repository not yet registered is P4
`PMR-166`.

## Completed user-level governance installs (no PMR)

On `l1` again since 2026-11-15 (`PMD-20261115-001`): the hook script
matches the repository source by SHA-256, and its configuration names the
current root and both tracked targets; your read-only `check` passed every
line at 2026-11-16T05:36:55Z (log `scratch/l1-checks-20261116T053655Z.log`).
On `lx2`, your backup run's step 1 logged `check` passing every
line at 2026-11-10T08:57:46Z.

Earlier: On `lx2` again since 2026-11-10 (`PMD-20261110-001`): the hook installed
here on 2026-10-23 matches the repository source by SHA-256, and you
reported the read-only `check` done on 2026-11-10 (`"done above"`; it
writes no log, so not independently verified). If a later `check` fails,
follow `REHYDRATE.md` section 4 on `lx2`.

Earlier: Back on `l1` since 2026-10-25 (`PMD-20261025-001`): the install you
reported done there on 2026-10-13 has not been re-checked, and the
installed hook script was modified on 2026-10-19 (00:26Z), consistent with
Beryllium's record of a temporary model edit and its restoration. The P1
script's step 1 runs the read-only `check`; if it fails, follow
`REHYDRATE.md` section 4 on `l1`.

On `lx2`, after the relocation (`PMD-20261023-001`), you ran the ignored
human-run wrapper `scratch/lx2-setup.sh`, which follows `REHYDRATE.md`
section 4. Its log, `scratch/lx2-setup-20261023T053854Z.log`, which the
Project Manager read, records host `lx2` at 2026-10-23T05:38:54Z, the
`cross-repo-collaboration` skill at the expected SHA-256
`da583f99b0685afce6fdd641f26aca79839bf15ee6a94e138b87e8d701dc79f9`,
`install` post-install checks passing, the retired scope agent and skill
already absent, and `check` passing every line, with exit 0. The retired
assets were present at the 127th turn's read-only listing and were removed
before the logged run by a step the Project Manager did not observe. A
read-only listing shows the hook configuration naming the current root.
`check` does not inspect `/subagents`, and whether another Copilot session
was running during the install is unrecorded. This replaces the stale
2026-10-01 `lx2` install described below. The Project Manager ran neither
mode against real user configuration. Nothing here changes a component,
PMR, acceptance, review approval, risk acceptance, publication, release, or
assurance gate.

On `l1`, the 116th turn recommended this sequence: run
`/config model claude-opus-5.5`, confirm the `/subagents` defaults are
`claude-opus-5.5`, then, with no other Copilot session working, run:

```sh
cd /home/jmorris/src/beryllium-project
bash ./project-manager/scripts/beryllium-governance.sh check
bash ./project-manager/scripts/beryllium-governance.sh install && bash ./project-manager/scripts/beryllium-governance.sh check
```

At 2026-10-13T00:30Z (2026-10-12 local) the responsible human replied
exactly `"done above"`. This is responsible-human evidence only. The
Project Manager did not run these commands against real user
configuration, see their output, or independently verify the installed
files. The Project Manager session that recommended them was idle, awaiting
that reply, and had started before the install, so it has no hook loaded;
its task launches keep passing `claude-opus-5.5` / `max` / `long_context`
explicitly. New Copilot sessions started after the install load the hook
configuration, matcher, and environment (`PMD-20260930-003`). Agent and
skill reread behavior in already-running sessions remains unknown. If the
final `check` did not pass every line, tell the Project Manager; rerunning
the read-only `check` above is always safe. `REHYDRATE.md` section 4 stays
the full per-workstation procedure. The report changes no component, PMR,
acceptance, review approval, risk acceptance, publication, release, or
assurance gate.

Earlier, on 2026-10-01, the responsible human stated exactly `"there is no other
running session"` and later reported the exact command below completed with
the reply `"done above"`:

```sh
bash ./project-manager/scripts/beryllium-governance.sh install &&
bash ./project-manager/scripts/beryllium-governance.sh check
```

This is responsible-human evidence only. The Project Manager did not run the
command against real user configuration, inspect its output, establish
install-time session state, or independently verify the resulting files.
That report concerns the user configuration on `lx2` and does not carry to
`l1` (`PMD-20261010-001`); after the 2026-10-23 relocation that install
was stale, and the logged install above replaced it.
The report changes no component, PMR, acceptance, review approval, risk
acceptance, publication, release, or assurance gate. Agent/skill reread
behavior in already-running sessions remains unknown.

## No-PMR workspace housekeeping

### Completed workspace worktree container

The responsible human directed that the growing set of linked worktrees stop
accumulating at the workspace top level. Workspace-root `worktrees/` now
exists as the ignored shared container for linked worktrees across project
repositories, using:

```text
worktrees/<repository>/<purpose-or-branch>
```

The responsible human manually moved six Beryllium linked worktrees into
temporary flat paths under the container and then ran `git worktree repair`.
Human-supplied `git worktree list --porcelain` output records the repaired
paths and tips; the exact root-relative inventory is in `../../COMPONENTS.md`.
The Project Manager did not move or repair a worktree and infers no owner
coordination, cleanliness, idleness, validation, acceptance, or publication
gate from the relocation.
Before repair, the move was accidentally staged in the parent as six
mode-`160000` gitlinks. The responsible human ran `git reset --hard`; the
parent remained at `7584292`, the staged entries were removed, and no gitlink
is tracked. This records a boundary near-miss, not authority to repeat the
operation.

### P3 worktree inventory and namespacing follow-up

On 2026-10-12 `PMR-127` repaired, at the current root path, the five registered flat
`worktrees/be-*` placements and the two registrations under the checkout's
`build/restore-pinned-validation-environment/scratch-diagnosis/`;
`be-doc-repro-review-7cf4-20260930` is absent. The flat placements do not
yet follow `worktrees/<repository>/<purpose-or-branch>`. The owner also
observed, untouched, six unregistered `worktrees/beryllium-hypervisor-*`
directories whose `.git` files name Git admin directories that no longer
exist, so `git worktree repair` cannot reattach them, and a then-empty
`worktrees/beryllium-hypervisor/`, which on 2026-11-15 on `l1` holds the
registered `cheri-integration`, `m10`, `m10-plan`, and `release-step-6`
worktrees. A later Beryllium owner inventory
decides any `git worktree move` and the unregistered directories'
disposition, after fresh tasking, worktree, and one-writer checks; nothing
is deleted before the owner confirms that no unique content remains. The
Project Manager never moves, removes, repairs, prunes, or judges these
worktrees obsolete. The five retained session-state registrations are the
separate choice in "P3 Beryllium session-state worktrees (no PMR)" above.

## Completed PMR-108: global startup status and quiescence gate

`../SOT.md` is the existing global topology/status anchor. It now records the
2026-11-15 return to `l1` by rsync from `lx2`, the canonical root
`~/src/beryllium-project`, the noncanonical former `lx2` copy, and the
CHERI-RISC-V notes checkout, resolved on 2026-11-16 (`PMD-20261115-001`,
`PMD-20261116-001`).

Do not rerun the rollout. The responsible human stated exactly `"I confirm
no other session is running."` inside the held reservation. Both the initial
and immediate pre-write quiescence checks passed every automated row; manual
handoff/runtime review found no current owner session. The tasking generator
now binds `workspace://SOT.md` by SHA-256 and fails closed if the anchor is
absent, symlinked, or changed.

No child repository changed in the Project Manager rollout. Beryllium
PMR-112 has since completed locally at work `2313cbe0`, return `55b568b4`,
and checkpoint `93819fd9`. Remaining owner adoption is separate: `PMR-113`
Helium, `PMR-116` OS-security, and `PMR-117` threat-modeler remain
owner-owned; security-reviewer `PMR-118` closed on 2026-11-08 (verified at
`8055bec`). CHERI notes PMR-114 and XRV PMR-115
have also completed locally. Project Manager, analysis-workbook,
formal-verification-research, and provenance-review already read the SOT
anchor. PMR-108 is closed; PMR-098/100 returns are now acknowledged, while
the remaining child requests and every human gate remain independent.

## Superseded PMR-111: security-reviewer backup

Superseded on 2026-11-08: the public `main` already moved past this
request's target through a push the Project Manager did not observe, and
that push was remediated under P0 `PMR-138` (closed 2026-11-08 after your
force push with lease). Do not run `owner-actions.sh --only push_sr` for
this request.

## Owner-worker closure results

`PMR-087` is closed by
`records/decisions/PMD-20260918-002-analysis-workbook-read-only-handshake-verified.md`.
The single native `analysis-workbook-owner` probe was bound to Project
Manager commit `0229525ee4af25f6016bd97e37c244e3ace45ba3`, request blob
`3c2115e9d491f7d76a8d6b0c7d67749228e434a2`, and analysis-workbook
`ea72522a7d6448dfa2f3af841c2511522d5bc228` / tree
`e157f199636944977fb613b89efce4b559d03404`. Its only tool call used
`GIT_OPTIONAL_LOCKS=0` read-only local Git identity/status queries against the
one analysis-workbook repository. Root, branch, HEAD, tree, clean status,
upstream, and ahead/behind state were unchanged; no path, handoff, Git
metadata, sibling repository, specialist, subagent, user question, other PMR,
or gate was touched.

The synchronous probe ended. Its returned `active_session: self` is released
and leaves no writer reservation. The `PMD-20260918-001` exception is consumed
and proves only this exact read-only handshake.

The responsible human then directed the distinct PMR-086 turn. After fresh
fingerprint, clean/idle, and one-writer checks, the Project Manager dispatched
only `PMR-086` from exact PM commit `9c81f57` / request blob `18a5343d`
against analysis-workbook `ea72522`. Verified work `efbfdb8` changes only
`tests/validate-agent.sh`; durable return `858a73b` changes only `HANDOFF.md`.
The component reports 357 passed / 0 failed, and Project Manager diff checks
confirm the transfer queue and every analysis/session artifact are unchanged.
The synchronous owner session ended with no reservation. `PMR-086` is closed;
no other PMR, specialist, push, or gate was combined. `PMR-063` remains
separate.

After a fresh preflight, exact PMR-038 was dispatched from Project Manager
`6da2b8f` / request blob `4d9661d` against clean analysis-workbook `858a73b`.
Historical correction commit `2374115` was not reapplied. Return `f7079fb`
and boundary checkpoint `5e037b1` change only root `HANDOFF.md`, report
357 / 0 and maintained queue/workbook checks passing, and leave clean
`main` twelve ahead. The owner returned `partial` only because the external
fleet todo table is outside its repository boundary; the Project Manager
verified the complete repository result and performed that bookkeeping.
`PMR-038` is closed. No analysis, source admission, sibling write, push,
other PMR, or gate was combined.

## Operational housekeeping closure

`PMD-20260918-003` stops further process expansion before development resumes.
Repository reorganization and the analysis owner-worker pilot are complete.
No project-wide owner rollout or Git-maintainer specialist is required.
`PMD-20261002-002` now makes one threat-modeler-only exception after repeated
human owner lifecycle cost and the responsible human's
`"resume_hidden_owner_rollout"` selection. Every other component remains
deferred.

The ordinary Beryllium PMR-067/083 owner session completed and released its
historical lock at `416b2e9`; both requests remain closed. The later
thirteen-commit owner series and distinct fourteen-commit KVM0 series now
have canonical PMR-098/100 return `1f38e699` and released-session checkpoint
`4c6acbed`; this does not reopen the completed process-expansion workstream.
All six exact analysis-workbook
housekeeping requests are complete through PMR-063 return `8b5a301`. The
repository/PM housekeeping workstream is operationally complete. Stop process
expansion. Research, source admission, external dependencies, backup/push
gates, and opportunistic configuration remain visible but do not block
development.

## Repository reorganization complete

Do not rerun the former P1 migration lanes. The Project Manager verified and
closed all three requests:

| Request | Active private successor | Verified owner return | Remaining non-blocking item |
| --- | --- | --- | --- |
| `PMR-044` | `agentic-os-research/os-security-research` | `49fbfd6` | Personal quarantine exists empty; any restricted-file review/copy remains human-only |
| `PMR-045` | `agentic-os-research/cheri-hypervisor-research` | `456c70b` | Backup follow-ups `PMR-075`, `PMR-092`, and `PMR-094` are closed from synchronized private `60d5ceb` |
| `PMR-046` | `agentic-os-research/cheri-riscv-notes` | `9a4c5ef` | Private hosted Wiki unavailable; complete history is preserved at `archive/gim-wiki` |

All three successors are private and active as `origin`; old homes remain
inactive references. At that closure checkpoint no tracked workspace symlink
had moved; on 2026-09-22 the responsible human renamed and retargeted the
CHERI notes and XRV links to the verified successors. Publication, licensing,
redistribution, release, and assurance gates are unchanged.

## CRQ-002 successor-first sequence

`PMD-20260915-004` records the responsible human's `successor-first`
selection. It is sequencing only and authorizes no repository or source
operation.

| Order | Priority | Request | Required result |
| --- | --- | --- | --- |
| Done | - | `PMR-027` | OS-security is clean and synchronized at `e275544`. |
| Done | - | `PMR-044`, `PMR-045` | Private OS-security and XRV successors are verified; old homes remain inactive references. |
| Blocked | P4 | `PMR-052` | Wait for the cap-talk archive owners' response; only then may OS-security identify and inspect, or precisely bound as inaccessible, the public continuation from the `2016-04-01` start bound. Independent synchronized backlog integration `86645d4` does not execute this request. |
| 2 | P3 | `PMR-053` | XRV reviews only materially relevant returned threads through its owner intake lifecycle. |
| 3 | P3 | `PMR-054` | Analysis-workbook adds the revision-bound follow-up inquiry and states whether Q-001 through Q-004 change. |

Independent workbook housekeeping `PMR-055` is complete at work `70bea16` /
return `6d5d03d`: CRQ-002 is `routed`, the packet names current `OPEN-003`,
and superseded `OPEN-001` is marked consistently.

`PMR-046` is also complete and was not a prerequisite for `CRQ-002`.

Under `PMD-20260917-001`, the generated owner-session packet automatically
carries the `cross-repo-collaboration` trigger, source-ledger budget rule, and
completed-use return path for PMR-052/053/054. Do not ask the human to paste a
second prompt.

## Beryllium drift reconciliation and new planning

On 2026-10-06T16:03Z maintained inspection observed clean
`beryllium/k3-b3-bringup` at `afa4336`, behind 0 / ahead 1 of last-fetched
`origin/beryllium/k3-b3-bringup` `6358ed2`, with a human session the
responsible human reports active; the Project Manager infers nothing from
the branch name. The last recorded (104th-turn) state was clean
active/default `beryllium/single-hart-runtime-r0` at documentation-only
PMR-077 return `a8e137e`, behind 0 / ahead 6 of last-fetched private
`origin` `4141cf6`. Maintained refs inspection at 2026-10-06T18:16Z shows
that local branch now at `f213555`, behind 0 / ahead 22 of
`origin/beryllium/single-hart-runtime-r0` `4141cf6`. As of the last fetch,
which is not a live remote check, `f213555`, PMR-077 return `a8e137e`,
PMR-112 work `2313cbe0`, return `55b568b4`, and checkpoint `93819fd9`, and
PMR-098/100 return `1f38e699` and checkpoint `4c6acbed` are all contained
in remote-tracking `origin/beryllium/k3-b0-bringup`, `k3-b1-bringup`,
`k3-b2-bringup`, and `k3-b3-bringup`; `afa4336` is on no remote-tracking
branch. That containment grants no push, publication, or gate.
PMR-077 is closed as acknowledgement by `PMD-20261004-001`; the return
selects no H0 input and grants no successor or hardware authority. PMR-112
work `2313cbe0`, return `55b568b4`, and checkpoint `93819fd9` adopt
SOT-first startup. Canonical
return `1f38e699` covers the distinct thirteen-commit PMR-098 range
`416b2e9..80345e1` and fourteen-commit PMR-100 KVM0 range
`80345e1..2b404ca`; checkpoint `4c6acbed` releases the owner session. Both
commits change owner-stated `planning/HANDOFF.md`.
Maintained refs resolve every named commit/subject. The K0-S source target
`c1c7e254` is absent from Beryllium and remains owner-stated sibling
containment evidence. `PMD-20260926-002` still limits plan-only PMR-099 to
exact K0-A target `5227266` and K0-P. Any later writer requires fresh
tasking, worktree, and one-writer checks. Do not infer current-package
readiness, import, execution, backup approval, publication, or any assurance
gate.

The responsible human selected `defer` when asked whether the Project Manager
should confirm, reject, or defer the component acceptance claim.
`PMD-20260925-001` therefore keeps the Project Manager boundary unchanged:
Beryllium is accepted through R7; R8-H0 is a committed candidate and is not
accepted; H1-H4 are not authorized; K3 hardware is `NOT RUN` in Project
Manager records.

**PMR-098 and PMR-100 are closed as acknowledgements of the canonical
return.** Do not rerun the combined owner session. The closures grant no
implementation, acceptance, execution, push, publication, or other gate.
K0-S source preparation/evidence import, K0-X native execution, K0-R result
acceptance, B0, development-kernel/BSP selection, B1, an H0 successor,
retained R8 progression, publication, and release remain separate blocked
gates in Project Manager records. The component's 2026-10-08 instructions,
read at `69bf8f8a`, record component-side B0-B7 acceptance and the
responsible human's drop of KVM0 and R8 H1-H4; Project Manager records are
not reconciled to them (open responsible-human question).

## Closed PMR-105: private CHERI topic backup

Two human `--plan` attempts at `2026-09-29T01:11:12Z` and
`2026-09-29T01:11:22Z` stopped before tasking, component, GitHub, or remote
access because the prepared script incorrectly required the readable tasking
helper to be executable. The Project Manager corrected and revalidated that
local precondition; all push and confirmation gates remain open.

The corrected human `--plan` completed at `2026-09-29T01:31:02Z`. Ignored log
`scratch/owner-actions/pmr105-push-20260929T013100Z.log` verifies active
account `xjamesmorris`, private target
`agentic-os-research/cheri-riscv-notes`, `ADMIN` permission, shared lock,
clean exact topic, remote `9a4c5ef`, local `34a8b50`, three heads, zero tags,
and no remote write. Independent local inspection agrees. The responsible
human was unavailable for the exact authorize/defer question at that
checkpoint. The responsible human later stated exactly
`"authorize PMR-105 exact private fast-forward"`. This is a single-use
authorization for the exact verified account/repository/ref/tips only.

The human-run execute completed at `2026-09-29T06:30:54Z`. Ignored log
`scratch/owner-actions/pmr105-push-20260929T063042Z.log` records exact
private fast-forward `9a4c5ef -> 34a8b50`,
`other-refs-preserved=yes`, three heads, zero tags, and final
`behind=0 ahead=0 clean=yes`. Independent maintained inspection confirms the
clean local and `origin` topic refs at exact `34a8b50`. `PMD-20260929-002`
closes PMR-105, and the single-use authorization is consumed.

PMR-101 returned durably as `blocked` at handoff-only commit `c6606ff`.
Maintained validation passed; the recovery reservation is released; no remote
operation occurred; and the exact thirteen content paths remain dirty with
tracked-diff SHA-256
`6736270acf9ef1f908718679884d3e5b83699526debdafcbac9c33e48677422d`.
`PMD-20260926-005` closes PMR-101 as acknowledgement without approving D4.

The responsible human selected D4 `defer` for that fingerprint and separately
authorized exactly two `meta/status.md` proposal corrections. PMR-102 is
superseded. PMR-103 completed at handoff-only return `b203181`: both
authorized corrections are present, all thirteen paths remain unstaged,
maintained validation passed, no remote operation occurred, and the
reservation is released. The revised tracked-diff SHA-256 is
`8bfec6744d26ba96e3e6c8e6eb3611c9caa1d38f4d6cdabb2bdaccc2a47010ca`.

`PMD-20260927-003` closes PMR-103 as acknowledgement. The responsible human
later selected `approve_exact`; `PMD-20260927-004` binds that D4 authority
only to the exact revised fingerprint. PMR-104 completed: owner work
`41e4125` integrates exactly the thirteen approved paths, handoff-only return
`4deec95` records maintained validation, and the human-run wrapper exited 0
with clean post-status and released reservation.

`PMD-20260927-005` closes PMR-104 as acknowledgement. Class-3 PMR-106 carry
`34a8b50` refreshes only the handoff date and next action. PMR-105 then
privately backed up that complete topic range. The consumed exact
confirmation was:

```text
agentic-os-research/cheri-riscv-notes
origin/docs/reconcile-project-status: 9a4c5ef -> 34a8b50
```

That single-use PMR-105 fast-forward is complete and no longer authorized for
reuse. Force, tags, remote mutation, merge to `main`, Pages, publication,
visibility change, D5, redistribution, sibling writes, and every other push
remain excluded.

`PMD-20260928-001` selected the dedicated human-run mechanism;
`PMD-20260929-001` recorded authorization; and `PMD-20260929-002` records
verified completion. Do not rerun `outbox/pmr105-push.sh`.

## P3 PMR-107, PMR-137, PMR-154, and PMR-164: OS-security pointer triage

**2026-11-26: unblocked.** `PMR-163` is closed, and the checked-out
workbook queue holds every row again. `PMR-164` adds fifteen pointers:
the Supervisor Domains v0.9 Frozen release, the RISC-V specification
milestone policy, and thirteen Linux kernel vulnerability and integrity
pointers from your CopyFail session. Once you approve the ask-first
session and the checkout is clean, one launch carries all four requests:

```sh
bash /home/jmorris/src/beryllium-project/project-manager/scripts/owner-session.sh launch osr-claude PMR-107 PMR-137 PMR-154 PMR-164
```

The launcher refuses while the checkout has uncommitted files (five owner
entries on 2026-11-10); the owner commits or resolves them first.

The synchronized analysis-workbook added three public-source pointers from
`AWB-20260928-001`, now ledgered as `PML-0032..0034`: Sirius, the *Secure
Programming with Dispersed Compartments* thesis, and Deluminator. Read-only
search found no matching public-index entry in synchronized OS-security
`86645d4`. `PMR-137` (2026-10-25) adds fourteen public pointers from your
MPT session `AWB-20261023-001` (Security HC notes, Jira RVS-4344, Xen
Hyperlaunch, NEMU MPT support, smmpt-act, OpenSBI security records,
sbi-fuzz, RustSBI records, and Yuzuki Neko documentation), none found in
the OS-security index at `a6cd0def`; two more from that session are
already recorded there and ledgered `duplicate`.

This component is ask-first. Before any owner write, the responsible human
must approve starting the OS-security owner session. The exact prepared
request is the launch command above.

2026-11-10: `PMR-154` adds twenty-six more workbook pointers for the same
session; `PMQ-101` and `PMQ-102` are your private conference decks, which
the owner records at most as metadata unless you decide redistribution.

The owner may record public metadata/lawful routes, report an existing
record, or decline each pointer. It must not access
`sources/restricted-microsoft/`, copy full text, run any proof-of-concept
or fuzzer, decide redistribution, publish, or turn pointer triage into an
architecture or assurance gate.

## Project-wide tasking and SOT startup adoption

`PMD-20260915-008` requires every registered owner context to map
`check Project Manager tasking` to:

```sh
bash "${PWD%/*}/project-manager/scripts/project-tasking.sh" resolve .
```

The command must be run from the registered logical workspace entry. If it
cannot be found or fails validation, stop and ask the human to relaunch from
that entry. Never search session history, task/todo databases, background
agents, prior chat, or memory for a fallback PMR.

PMR-108 additionally requires the owner context to read current
`workspace://SOT.md` before resolving component paths or beginning work. The
generated view and dispatch packet carry its SHA-256; missing, symlinked, or
changed status fails closed until Project Manager regeneration.

If a Project Manager turn is still changing `outbox/component-requests.md`,
wait for its commit and regenerated views before starting an owner session.
For tracked symlinks, record `pwd` and `pwd -P`; if logical `PWD` is not
preserved, stop and use the `PM_TASKING_ROOT` / `PM_TASKING_WORKSPACE`
fallback documented by `PMD-20260915-008`.

The selected PMR-009/051/071 and PMR-058/072 batches are complete and
verified; do not rerun them. Future ordinary owner work uses the same
one-command launcher and preloaded packet; never ask the human to paste a
prompt.

The first PMR-064/117 launch exited with threat-modeler clean and unchanged at
`c4126b6`, no durable return, and a released writer lock. No transcript was
persisted. Current policy exposes a deterministic bootstrap conflict: the
ordinary packet requires the parent resolver before editing, while the
pre-PMR-064 maintainer may execute repository-local commands only. The exact
one-time launcher mode below relies on the launcher's already validated,
embedded tasking and does not execute that not-yet-authorized sibling command.
It is not usable for another component or request.

The first bootstrap retry also left threat-modeler unchanged and produced no
new packet, proving another failure occurred before packet finalization but
not identifying its exact check. The launcher now writes one sanitized
fixed-field state log for every syntactically valid attempt under ignored
`scratch/owner-sessions/preflight/`; it records only the current stage,
terminal result, and validated identifiers. It captures no command output or
Copilot transcript. After the next retry, the Project Manager reads that log
directly rather than asking the human to relay terminal output.

The next retry reached Copilot successfully; its preflight log records
`stage=complete`, `result=launching`, and `reason=none`. The owner then
stopped because it could not invoke a scope-review task runner and did not
find `cross-repo-collaboration`. The corrected `-05` packet was prepared but
not launched; do not count it as another failure or run it now.

The responsible human selected a resumed hidden-owner rollout instead.
`PMD-20261002-002` and P2 `PMR-120` stage only a maintenance-only
`threat-modeler-owner`. The former PMR-064/117 bootstrap is retired and fails
closed. Scope steering `resume-threat-owner-rollout-20261002-06` reviewed the
plan against source request blob `9c289ab...`; the Project Manager applied its
required changes and bound exact PMR-120 through applied request blob
`7508420...`, unchanged SOT SHA, and component HEAD `c4126b6`. The binding
was mechanically refreshed after PMR-119 closure and exact P3 blocker notes;
the PMR-120 row and component envelope did not change.

PMR-120 changes only the six paths named in its row. It adds no
`ask_user`, delegation, web, threat-modeling skill, package scaffold,
threat-material discovery, PMR-064/117 work, model/queue/outbox change, push,
or gate. The existing user-facing profiles stay unchanged beyond hidden-owner
registration. Static registration is not native discovery proof. Work `ca8fa3c` and return
`bbbc534` now install the candidate and the responsible human released the
session, but `PMD-20261003-001` records a blocking response-contract gap:
the delivered profile uses `COMPLETE/PARTIAL/BLOCKED` rather than the
established V1 state and field set. PMR-120 remains open.
`PMD-20261003-002` selects standard V1 and re-arms one exact correction
binding. Do not rerun the original packet, allocate the handshake, or
dispatch PMR-064/117 before the corrected return and release.
The re-armed correction binds review
`threat-owner-standard-v1-correction-20261003-09`, reviewed source request
blob `0d7e84201e160c94080055fec121ff2dbf5540a8`, applied request blob
`b6160d3130163ede106141c8cb9494222e16186d`, unchanged SOT SHA-256
`5ccaf1d8a7f4a11a5169595a7744d36b99d6641c6d99cc24f1215aeefe4c1a68`,
and threat-modeler baseline
`bbbc5349943c3a7d64ced24f19f90d6e0c50ea06`.

Corrected work `71bca3f` / return `e6aed9f` now completes PMR-120 and the
responsible human stated exactly `"above done"`. `PMD-20261003-003` records
the profile adopted but not native-handshaken or PM-invocable. Both
tasking-bootstrap bindings are consumed. No handshake is allocated, and
PMR-064/117 are parked P4 under the exact return-to-hypervisor priority.

The one-hundredth-turn fleet triage changed no owner boundary. PMR-066 and
PMR-118 then required human-started owner sessions because those components
have no adopted hidden owner; PMR-118 closed on 2026-11-08, and PMR-066
closed on 2026-11-26 in a session the Project Manager started once on your
`run the batch` (`PMD-20261126-003`). PMR-070/116 additionally retain OS-security's
specific ask-first convention; the broad fleet direction is not that consent.
PMR-107 remains an ask-first owner source decision and is not a class-2
Project Manager carry. Generic fleet agents cannot run any of these writes.

| Request | Priority | One-command owner invocation | Packet boundary |
| --- | --- | --- | --- |
| `PMR-064`, `PMR-117` | P4 | **Parked — do not launch.** | PMR-120 adoption is closed. Resume only after explicit later direction and a separately allocated/closed native no-write handshake. |
| `PMR-066` | - | **Closed 2026-11-26 — do not launch.** | The tasking startup is verified at work `16ab7c6` / return `f45f114`. |
| `PMR-068`, `PMR-113` | P4 | `bash ./project-manager/scripts/owner-session.sh launch helium-te-poc PMR-068 PMR-113` | Parked; preserve frozen refs and gates. |
| `PMR-070`, `PMR-116` | P3 | `bash ./project-manager/scripts/owner-session.sh launch osr-claude PMR-070 PMR-116`; answer the component's ask-first gate before writing | Packet preloaded; never open `restricted-microsoft`. |
| `PMR-107`, `PMR-137`, `PMR-154`, `PMR-164` | P3 | `bash ./project-manager/scripts/owner-session.sh launch osr-claude PMR-107 PMR-137 PMR-154 PMR-164`, only after you approve the ask-first OS-security session (see "P3 PMR-107, PMR-137, PMR-154, and PMR-164: OS-security pointer triage" above) | OS-security owner must decide the fifty-eight pointers (two are private decks) under its own source/redistribution rules. Do not combine with PMR-070/116 or treat this as class-2 carry. Unblocked on 2026-11-26, when `PMR-163` closed. |
| `PMR-148` | - | **Closed 2026-11-26 — do not launch.** | Gate adoption is verified at work `e484a0d` / return `40538bb`. |
| `PMR-165` | P4 | `bash ./project-manager/scripts/owner-session.sh launch cheri-riscv-notes PMR-165`, after you answer `PMR-165-Q01` | The owner makes all nineteen pointer dispositions final under your D4 answer. |
| `PMR-166` | P4 | `bash ./project-manager/scripts/owner-session.sh launch communications PMR-166` | Packet preloaded for the tasking startup and the stale README registration paragraph; every push and submission stays yours. |
| `PMR-141`, `PMR-151` | - | **Closed 2026-11-16 — do not launch.** | Gate adoption (`68f4379`) and the pinned launch lines (`015c561`) are verified and pushed. `PMR-118` and `PMR-123` closed on 2026-11-08 (verified at `8055bec`). |

Do not paste a follow-up phrase. Every ordinary generated packet includes exact
PM/request/SOT fingerprints, selected PMR text, local instruction checklist,
one-writer rule, validation/commit/return contract, and no-gate/no-push
boundary. Ordinary packets require the exact resolver. The consumed PMR-120
bootstrap compared the generated view read-only; request-note drift now makes
that old packet binding fail closed.

## Completed - do not rerun

`PMR-090` is closed (2026-10-16). In a Beryllium owner session you
directed `"for pmr-090, retire those commits"` and answered
`candidate_6e93461=retire-keep`, so candidate `6e93461` was never pushed
and its local branch `beryllium/r8-h0-pmr-080` stays; the request's active
history through `416b2e9` was already in `origin`. The session also, on
your form answers `accepted_r8_branch=backup` and `fast_forward=ff-push`,
which lie outside `PMR-090`, fast-forwarded the development branch to
return `56e36ae1` and pushed it, `beryllium/k3-b7-bringup`, and
`beryllium/r8-c-h0-pmr-081-v3` (tip `0d53120`, which the owner identifies
as the component-side H0/R8-C acceptance record) to the private `origin`.
The Project Manager verified the work `65df753a`, the return, and those
remote-tracking refs with maintained `refs`; no separate live check ran.
Do not rerun it; any later Beryllium push needs new direction.

`PMR-121` is closed (2026-10-13). The direct threat-modeler session
repinned all six profiles to `claude-opus-5.5` in work `c156c0a0` and
returned at `aba33507`. Both commits are on the public `origin` since your
2026-11-10 backup run, which published them. Do not rerun its command.

The Beryllium backup push (no PMR) is complete (2026-10-13). Under your
exact `"push the beryllium backup"`, you pushed `beryllium/k3-b7-bringup`
(`563cca1..f6fc6c7`) and `beryllium/single-hart-runtime-r0`
(`3bc3ef0..80ef261`) to Beryllium's private `origin` as fast-forwards.
Maintained remote-tracking refs reflect both; no separate live check ran.
Candidates `6e93461` / `0d53120` and the B4-B7 worker branches stayed
local, and no tag was pushed (`--no-follow-tags`). Do not rerun it; any later push
needs a new confirmation.

`PMR-134` and `PMR-132` are closed (2026-10-13), run in parallel as fleet
lanes under your exact `"proceed with these in fleet mode. fast-foward."`.
The Beryllium owner session fast-forwarded development branch
`beryllium/single-hart-runtime-r0` from `3bc3ef04` to `80ef261e` with one
guarded compare-and-swap ref update, owner-reported. It made no checkout,
merge, rebase, worktree change, or push. It recorded the move in work
`e42c6c6a` and returned at `f6fc6c7e` on `beryllium/k3-b7-bringup`. The
development branch now holds B6, the step-3 re-baseline, B7, `PMR-127`,
and `PMR-133`; your same-day backup push put it on `origin`. The
workbook branch is backed up: `5db4f2c` is 0/0 with its private `origin`.
The Project Manager verified both with maintained `refs`. Do not rerun
either.

`PMR-133` is closed (2026-10-12). The Beryllium owner session committed
work `f0e24f1f`, which makes `## Project Manager tasking` the first
level-two section of `.github/copilot-instructions.md` again on
`beryllium/k3-b7-bringup` and lets `docs/check-links.mjs` accept one dated
`## Current direction` section after it, and returned at `80ef261e`. The
Project Manager verified both commits with maintained `refs` and read the
changed layout and validator; the owner reports `--tasking-contract`
passing. Both commits are in `origin` since your 2026-10-13 backup push. Do not rerun its launcher.

`PMR-130`, `PMR-124`, and `PMR-126` are closed. The workbook owner session
committed PMR-124 work `a301348` (CRQ-004 `routed`), PMR-126 work `f0b8b35`
(CRQ-003 `routed`), and PMR-130 work `c9d1971`, and returned at `5db4f2c`.
PMR-130 adds the two-repository rule to the workbook's instructions,
interface, README, and handoff; a hosting-only note in `AWB-20261007-001`;
and inventory `publication-readiness/main-4cf44d0.md`. The inventory finds
`main` at `4cf44d0` not publication-ready as-is. The Project Manager
verified the commits with maintained `refs` and read the changed rows. The
owner reports 414 / 0 agent tests and passing session, queue, and workbook
checks. Routing PMQ-034..036 to XRV became `PMR-131`, and backing up the four
local commits became `PMR-132`.

`PMR-129` is closed. `--execute`
(`scratch/owner-actions/pmr129-workbook-split-20261012T074846Z.log`)
created private `beryllium-project/analysis-workbook-private` and pushed
`main` `4cf44d0` and the private branch `353c431` to it. It deleted the
private branch from `beryllium-project/analysis-workbook` and made that
repository remote `public`, with its push URL disabled. Maintained
inspection confirms both branches track `origin` at 0 behind / 0 ahead.
You reported disabling pushes from the noncanonical `lx2` copy first. Do
not rerun it; with `PMR-129` closed, its preflight now fails closed.

`PMR-128` is closed (`PMD-20261012-002`). The audit
(`scratch/owner-actions/pmr128-visibility-audit-20261012T052523Z.log`) found
8 repositories private as expected and 5 public: the Project Manager
(`PMD-20261012-001`), and `threat-modeler`, `security-reviewer`,
`provenance-review`, and Helium's public remote `helium-te-poc`, which you
chose to keep public. One unresolved identity is the unused personal-fork
parent remote. The workbook is private, with two unprotected heads and no
tags, pull requests, or listed forks. It had 17 clones by 12 unique cloners
and no views from 2026-09-27 to 2026-10-10; 2026-10-11 is outside that
window. Re-run the audit at any time; its `MISMATCH` lines for those five
repositories are expected.

The coordination backup is complete through Project Manager `2d04109` and
parent `141d2d4`, verified by live `ls-remote` at 2026-11-05T08:55Z; the
131st-turn commits are pushed after that turn's commits under your second
answer `push_both`, and the next turn verifies them. History: the backup
was complete through Project Manager `faca00f` and parent `0a1571a`
(verified 2026-11-05, before the 130th-turn push), through Project Manager
`e3c8e10` and parent `6639e86`, verified
by live `ls-remote` on 2026-10-23 (`PMD-20261023-001`), before the
129th-turn push (`PMD-20261025-002`), and through Project Manager `e5b18ae`
and parent `1ca8869` before that. Under your exact `"push"` (2026-10-13), the 118th turn
pushed Project Manager `918efe7..3873777` (publishing it) and parent
`b7ba4a4..29dcf66` as fast-forwards; on 2026-10-13 the 119th turn verified
with live `ls-remote` that each remote holds only `main` at those tips,
0 behind / 0 ahead, and that confirmation is consumed. Your 123rd-turn
`"push all"` (2026-10-13) lapsed unused: the parent remote refused the
then-active `gh` account, so nothing was pushed. Under your exact
`"push all"` (2026-10-14), the 124th turn pushed Project Manager
`3873777..e5b18ae` (publishing it) and parent `29dcf66..1ca8869` as
fast-forwards, through the repo-local credential helper you added on `l1`
(`HANDOFF.md`, "Remote access"); on 2026-10-16 the 125th turn verified with
live `ls-remote` that each remote holds only `main` at those tips, with no
tag, 0 behind / 0 ahead, and that confirmation is consumed. Under your
exact `"push all"` (2026-10-16T23:37Z), the 126th turn pushed Project
Manager `main` from `e5b18ae` through its record commit (publishing it)
and parent `main` from `1ca8869` through its registry commit as
fast-forwards; the 127th turn verified them live, and that confirmation is
consumed. Under your exact `push_both`, the
114th turn pushed Project Manager `98a916c..918efe7` and parent
`b4cb8e4..b7ba4a4` as fast-forwards; on 2026-10-12 the 115th turn verified
with live `ls-remote` that each remote holds only `main` at those tips,
0 behind / 0 ahead, and that confirmation is consumed. The 111th turn pushed Project Manager
`43e7e82..98a916c` and parent `ff4f598..b4cb8e4`, and the 112th turn
verified both 0 behind / 0 ahead. The 110th turn found
`beryllium-project/project-manager` publicly readable, held its push
(`PMD-20261011-003`), and pushed the non-public parent `4f96358..ff4f598`,
verified 0 behind / 0 ahead. You then directed exactly `"just finish the
backup publicly"`. `PMD-20261012-001` records that as your decision to
publish the Project Manager commits after `43e7e82` through `2b39df0`, plus
its record commit, and as the push
confirmation for the 111th turn's Project Manager and parent fast-forwards,
which it consumed. The repository stays public; every later push to it publishes
and needs a new confirmation.

`PMR-120` is closed at initial work/return `ca8fa3c` / `bbbc534` and
standard-V1 correction work/return `71bca3f` / `e6aed9f`. The focused owner
suite reports 148/0 and diff check passed; full package-reading suite and
index check are unknown. At closure, clean local `main` was 0 behind / 4
ahead, all four commits were local-only, and no push, model/package action,
or gate occurred; closed `PMR-121` later added two more local commits.
Both human bootstrap bindings are consumed; do not rerun either.

`PMR-119` is closed at Project Manager class-3 carry
`7f671548a18bc426133b5b2102fa83a70cb3f9bc`. It changes only
`meta/handoff.md`'s opening date and `Exact next action`, following PMR-106
precedent. No component command, owner session, push, corpus, D4/D5, merge,
Pages, publication, or gate change occurred. Do not launch the former
PMR-119 owner command.

`PMR-112` is closed from exact owner work `2313cbe0`, owner return
`55b568b4`, and released-session checkpoint `93819fd9`. The owner reports
SOT-first startup, current-path correction, bounded tasking-contract
validation, and no implementation or gate change. All three commits are
untagged; as of the last fetch they are contained in remote-tracking
`origin/beryllium/k3-b0-bringup` through `k3-b3-bringup`, which grants no
push, publication, or gate. Do not rerun its
launcher.

`PMR-098` and `PMR-100` are closed from exact canonical return `1f38e699`
and released-session checkpoint `4c6acbed`. The return keeps the
thirteen-commit H0/current-line range separate from the fourteen-commit KVM0
range, records bounded validation/ref/publication evidence, and performs no
new implementation, fetch, push, tag, remote change, publication, or gate.
As of the last fetch both return commits are contained in the same
remote-tracking k3 branches. Do not rerun their combined launcher.

`PMR-040` is closed at qualified selective incorporation work `38a69bd` and
HANDOFF-only return `d5d33a2`. The owner recorded source-aware
`REV-20260922-001`, incorporated only proposed immutable mutation-record and
cross-layer assurance refinements, corrected rollback wording, and deferred
the Helium parity plan. No target, comparator baseline, implementation,
approval, publication, backup, or formal-verification gate follows.
Backup-only PMR-092 later closes from synchronized private `60d5ceb`.

`PMR-051` and `PMR-071` are closed through final CHERI notes return
`6ac70af`; PMR-009 was untouched. `PMR-058` and `PMR-072` are closed through
corrected XRV return `07e86ab`; analysis-workbook carry `5a646df` mirrors the
three accepted pointer statuses. PMR-094 later closes from synchronized
private `60d5ceb`; PMR-093 is withdrawn and PMR-095 retains the separate
analysis-workbook backup range.

`PMR-114` is closed as acknowledgement of owner work
`8d1bc9db8ea1ab6a832c27dbec882f5a8b1ecefd` and handoff-only return
`7fb49f40a6399000199de96d97b84f98f378eace`. The owner reports changes only
to `.github/copilot-instructions.md`, `automation/validate-project-tasking.mjs`,
and `meta/handoff.md`; maintained tasking and corpus validation, 35/35
negative mutations, non-publishing wiki build, and diff checks passed.
At PMR-114 closure, maintained inspection confirmed the return as clean local
`docs/reconcile-project-status`, 0 behind / 2 ahead of last-fetched private
`origin` `34a8b50`, with no writer reservation. Later class-3 PMR-119 carry
`7f67154` is now the clean tip at 0 behind / 3 ahead. The PMR-114 work/return
and PMR-119 carry are not backed up remotely; no fetch, push, merge, or
publication occurred.
D4/D5, Pages, and all corpus/release gates are unchanged.

`PMR-115` is closed as acknowledgement of the single XRV owner work/return
commit `7361de4138ad733be46e8a72608a779d24ae488a`. The owner reports only
`.github/copilot-instructions.md` and `HANDOFF.md` changed, current SOT and
PM/request fingerprints matched, exact changed paths and startup wording were
reviewed, and `git diff --check` passed; no build, test, or lint toolchain is
configured. Maintained inspection confirms clean local `main`, exact parent
`5e7387a`, and 0 behind / 1 ahead of last-fetched private `origin/main`.
No fetch, push, remote, research, review-ID, source-intake, collaboration,
publication, or gate change occurred, and the owner writer lock is released.
PMR-053 and every other request remain unchanged.

`PMR-009` is now also closed at owner work `e95922f` / return `6cb15e3` after
separate explicit D4 approvals. Analysis-workbook carry `8da398d` mirrors
PML-0008/0011. PMR-096 is withdrawn and PMR-097 keeps the later analysis
carry backup separate; D5 licensing, redistribution, publication, Pages,
merge, and push gates remain open.

`PMR-067` and `PMR-083` are closed at their final owner return correction
`416b2e9`, following tasking implementation `9b726c1`, structured return
`32300c1`, section-boundary/Chromium remediation `b5bd8cc`, and fence-parser
hardening `364552c`. The responsible human's `"all ready"`, given in direct
response to the Project Manager's Beryllium owner-session release request,
releases that historical `active_session: self` lock. Do not treat this
closed range as the return for later `416b2e9..80345e1`; PMR-098 later
closed that distinct reconciliation at return `1f38e699` / checkpoint
`4c6acbed`.

The exact resolver startup mapping, fence-aware validation, and explicit
Chromium documentation gates passed. Full `make check` stops first on
unchanged R3 Node executable digest drift, not a PMR-067 semantic failure.
For Project Manager purposes R8-C remains plan-only and R8-H0 remains
committed but unaccepted under `PMD-20260925-001`; candidate `6e93461`
remains local, H1-H4 remain unauthorized, and K3 remains `NOT RUN`. No push
occurred in the closed PMR-067/083 session.

Analysis PMR-004 and PMR-050 are also complete. Hidden
`analysis-workbook-owner` added only `project-manager` at work `5684317` /
return `635719e`, then only `security-reviewer` at work `231cca4` / return
`692caeb`. It then completed exact PMR-055 coordination housekeeping at work
`70bea16` / return `6d5d03d`, followed by the HANDOFF-only PMR-059 refresh
at work `9d76048` / return `e6c8aad`. Final PMR-063 work `62bd071` / return
`8b5a301` activates the fail-closed startup resolver and expands the suite to
410 / 0. All returns record clean local state, no push, and no combined PMR.

## Deferred and non-blocking work

- **Workbook DASICS branch and PMQ-037..048 (no PMR; resolved in
  substance):** your direct-human DASICS session `AWB-20261021-001`
  (`c0d5fb7`, tip `10c777a`) is now on the private `origin` inside
  `analysis/mpt-core-vs-extension-private`, which your 2026-10-24
  `"commit & push"` backed up, so no push is needed. The local
  `analysis/dasics-cheri-fallback-private` ref has no upstream; keeping or
  deleting it is the workbook owner's choice. PMQ-044 is routed by
  `PMR-135`; the eleven CHERI notes rows are routed by `PMR-165` since
  2026-11-26.

- **Workbook publication decision (no PMR):** both workbook repositories
  are private, so nothing is exposed and nothing is urgent. The `PMR-130`
  inventory (`../analysis-workbook/publication-readiness/main-4cf44d0.md`
  at `c9d1971`) finds `main` at `4cf44d0` not publication-ready as-is: all
  six packages are `private`, three only `public-candidate` without
  promotion, and generated navigation and coordination records expose
  private-session state. When you want to decide, choose one of three:
  keep both repositories private (the recommended default, which needs no
  action); have the owner prepare a clean publication line; or publish an
  exact commit, naming what you accept. The Project Manager then records
  the decision.
- **P4 PMR-131, PMR-135, and PMR-152:** unblocked on 2026-11-26, when
  `PMR-163` closed. In one human-started XRV owner session, the
  owner decides under its review-log rules whether to record PMQ-034..036
  and PMQ-044, PMQ-050, PMQ-055, PMQ-061, and PMQ-069 as pointer-only
  entries, and reports each as recorded, already represented, or declined.
  This is research intake, not needed for development:

  ```sh
  cd /home/jmorris/src/beryllium-project/project-manager
  bash ./scripts/owner-session.sh launch cheri-hypervisor-research PMR-131 PMR-135 PMR-152
  ```

  The launcher refuses while XRV's 2026-10-23 publication-preparation
  change set is uncommitted, because it counts any change as dirty; see
  "P2 XRV uncommitted publication-preparation change set" first.
  `PMR-152` (2026-11-10) adds twenty-three more workbook pointers.
- **P4 PMR-136 and PMR-153:** unblocked on 2026-11-26, when `PMR-163`
  closed. In a human-started formal-verification owner session (`PMR-153`, 2026-11-10, adds fourteen more workbook pointers),
  the owner decides under its bibliography rules whether to record PMQ-049
  (MILS component integration), PMQ-066 (TF-RMM CBMC application note),
  and PMQ-067 (Keystone secure-boot patch and bootrom measurement); TF-RMM
  and Keystone are already indexed at repository level. Research intake
  only:

  ```sh
  cd /home/jmorris/src/beryllium-project/project-manager
  bash ./scripts/owner-session.sh launch formal-verification-research PMR-136 PMR-153
  ```

  The launcher refuses while the untracked `inbox.txt` remains; the owner
  resolves it first.
- **P4 PMR-155 and PMR-156:** the workbook's `CRQ-005` (device-handoff
  checklist) and `CRQ-006` (capability-verification checklist), routed to
  Beryllium as planning input. Nothing to do now: give them to a Beryllium
  owner session only when device-domain work is authorized or the CAP+TE
  trigger is reviewed. They authorize nothing.
- **P3 PMR-085:** analysis-workbook `main` (synchronized at `3c9d2a3`,
  now `2a44ecb` on the private `origin` (since 2026-11-26) and `4cf44d0` on `public`) contains the exact predecessor range through `ea72522`. Reconcile who
  reviewed and authorized the encompassing push before closure. No force,
  publication, analysis disposition, or handshake authority follows.
- **P3 PMR-088:** `main` (`3c9d2a3`, now `2a44ecb` on the private `origin` (since 2026-11-26) and `4cf44d0` on `public`) contains PMR-086 work `efbfdb8` and
  durable return `858a73b`. After `PMR-085`'s push evidence is independently
  reconciled, review the exact range with
  `git -C ../analysis-workbook diff ea72522..858a73b -- tests/validate-agent.sh HANDOFF.md`
  from `project-manager/`.
  This request was not dispatched or combined with PMR-086; no queue change,
  analysis disposition, publication, or gate follows.
- **P4 PMR-089:** `main` (`3c9d2a3`, now `2a44ecb` on the private `origin` (since 2026-11-26) and `4cf44d0` on `public`) contains the frozen twelve-commit
  closure range `858a73b..8b5a301`. Do not close it until `PMR-085` plus
  `PMR-088` push evidence is independently reconciled. The request covers only that
  exact six-request housekeeping range,
  beginning with HANDOFF-only commits `f7079fb` and `5e037b1`, followed by
  PMR-004 work `5684317` / return `635719e` and PMR-050 work `231cca4` /
  return `692caeb`, PMR-055 work `70bea16` / return `6d5d03d`, then PMR-059
  work `9d76048` / return `e6c8aad`, and PMR-063 work `62bd071` / return
  `8b5a301`. The range is frozen; the request remains undispatched and blocked
  by PMR-085/088 plus private access. No force, tag, analysis/source change,
  publication, or gate is included.
- **Closed PMR-091:** human-run maintained `outbox/pmr091-push.sh`
  fast-forwarded only private `for-review` from `1ab289c` to `f928aac`.
  Script evidence reports `other-refs-preserved=yes`, 23 heads / zero tags,
  and restored active account `xjamesmorris`; independent read-only inspection
  confirms clean local `for-review` synchronized 0/0 with
  `origin/for-review` at `f928aac`. No creation, force, remote change, tag, or
  other branch push occurred, and no review, acceptance, approval,
  publication, release, formal-verification, or hardware-validation status
  follows.
- **P4 PMR-076:** parked by `PMD-20260918-003`. If explicitly resumed later,
  locate the responsible human's `kcopilotd` project, then
  design a Project Manager-owned OSS alignment skill/agent that maintains
  revision-bound comparisons with upstream and peer projects across LLM
  policy, development workflow, licensing/redistribution, governance/release,
  automation/CI, and contribution practices. Preserve fact/inference/proposal/
  unknown labels; do not write peer repositories or infer human gates.
- **Closed PMR-075/092/094:** component `HANDOFF.md` at owner tip `60d5ceb`
  records a responsible-human-authorized private `origin/main` fast-forward
  containing all nine predecessor commits after `d618935` plus a separate
  current research-review change set. Maintained inspection confirms clean
  synchronized 0/0 `main`. The three exact backup ranges are therefore
  closed independently; the broader research review remains owner evidence
  and grants no Project Manager source disposition or publication gate.
- **Withdrawn PMR-093/096:** `PMD-20260926-003` removes the two backup rows
  from current CHERI resolution so no human row selection was needed. Their
  exact historical ranges remain evidence. PMR-101 returned blocked and
  PMR-102 is superseded. That later backup allocation is now complete:
  PMR-105 covers clean topic range `9a4c5ef..34a8b50`.
- **P4 PMR-095:** `main` (`3c9d2a3`, now `2a44ecb` on the private `origin` (since 2026-11-26) and `4cf44d0` on `public`) contains analysis-workbook carry
  `5a646df` (`8b5a301..5a646df`); close only after predecessor push
  dispositions are reconciled.
- **P4 PMR-097:** `main` (`3c9d2a3`, now `2a44ecb` on the private `origin` (since 2026-11-26) and `4cf44d0` on `public`) contains analysis-workbook carry
  `8da398d` (`5a646df..8da398d`); close only after PMR-095's disposition is
  reconciled.
- **Withdrawn PMR-073:** `PMD-20260918-003` records that the proven owner-worker path
  supplies the bounded need and no current request requires a separate
  Git-maintainer specialist.

- **Closed PMR-014/037/041/069:** synchronized formal-verification refresh
  `388690d` contains research `62cc207`, owner controls `9109345`, all routed
  pointer dispositions, current topology/remote wording, and the exact
  fail-closed tasking resolver. The owner reports 48 URL checks and no sibling
  write. Pointer removal or admission changes no licensing, verification,
  Beryllium, or publication gate.
- **P3 PMR-107, PMR-137, and PMR-154:** after the responsible human satisfies
  OS-security's ask-first convention, triage only PMQ-031..033, the
  fourteen PMR-137 pointers, and the twenty-six PMR-154 pointers under the public-source rules; never access
  restricted material. `PMR-164` (2026-11-26) adds fifteen more pointers
  for the same session; `PMR-137` and `PMR-154` are unblocked since
  `PMR-163` closed on 2026-11-26.
- **P4 PMR-125:** Project Manager-owned `CRQ-003` todo to investigate RVV
  use in the Beryllium hypervisor. The 2026-10-10 Beryllium hold ended on
  2026-10-11; the todo stays parked until you want the investigation
  scheduled. Then tell the Project Manager, which selects the investigating
  owner and allocates distinct owner requests. Private workbook package
  `AWB-20261007-001` may be relevant input but is not adopted. No human step
  is due now.

## Push the completed coordination carries

The responsible human selected exact scope `"both"` for Project Manager
`165b15b -> origin/main` and parent `72a6c42 -> upstream/main`. Human-run
`scripts/owner-actions.sh --only push_pm` completed both normal
fast-forwards; `scratch/owner-actions/owner-actions-20260922T060342Z.log`
records exact `ls-remote` verification. Independent inspection reports both
clean branches synchronized 0/0. That prior authorization is consumed.

The responsible human's `"update project and push"` direction for the
CHERI/XRV consolidation is complete and consumed. Human-run
`scripts/owner-actions.sh --only push_pm` fast-forwarded Project Manager
`165b15b..74220dc` and parent `72a6c42..560a921`; helper live-tip checks and
independent inspection confirm both synchronized 0/0. It did not include
`cheri-riscv-notes`, `cheri-hypervisor-research`, PMR-075, any tag, force,
remote mutation, publication, or release.

PMR-091 is complete; its one authorized push has been consumed and grants no
later push authority. The opt-in `owner-actions.sh --helium-branches` path
belongs to historical PMR-018 and remains outside PMR-091. PMR-091
authorizes no default or opt-in helper step and no parent, Project Manager,
component, branch, tag, or remote mutation.

**Project Manager and parent pushes need an exact same-turn confirmation;
component pushes are yours.** On 2026-11-16 (147th turn), under your exact
`"done, push both"`, the Project Manager pushes its own `main` to public
`origin` (after a passing gate `check`) and the parent `main` to private
`upstream`, as plain fast-forwards; later pushes need a new same-turn
confirmation. In the 131st turn (2026-11-05) the Project
Manager pushes the parent `main` from `141d2d4` and its own `main` from
`2d04109`, which publishes, under your second answer `push_both`, both
through that turn's commits as plain fast-forwards after committing; the
next turn verifies them with live `ls-remote`, and later commits again need
a same-turn confirmation. The 130th turn's pushes, under your first answer
`push_both`, were verified at 2026-11-05T08:55Z.
`beryllium-project/project-manager` stays public by your decision, so
every `push_pm` publishes the Project Manager commits it pushes.
`threat-modeler` and `security-reviewer` also stay public
(`PMD-20261012-002`; security-reviewer was private only for its P0
repair, `PMD-20261108-002`, and is public again since 2026-11-10), so
`push_tm` and `push_sr` publish too; since
2026-11-08 every push step runs the publication gate first and refuses until
it is installed. The P0 hold was lifted on 2026-11-10 (`PMD-20261110-003`),
so `push_sr` is no longer held; security-reviewer is public, so it
publishes. The P1
backup-and-checks script completed on 2026-11-10 (threat-modeler is
pushed); the remaining component backups are the owner choices in this
runbook (XRV's change set and Beryllium's local-only branches;
threat-modeler is 0/0 at `21d8cc2` since your 2026-11-25 push); the
communications repository was backed up on 2026-11-05 and holds two
unpushed batch commits since 2026-11-26, as do the CHERI notes, while
provenance-review holds seven ("P2 Back up the batch results").

For any other helper run from `project-manager/`, add
`--skip push_pm,push_tm,push_sr` unless you intend to publish new commits
to those public repositories:

```sh
bash ./scripts/owner-actions.sh --plan --skip push_pm,push_tm,push_sr
bash ./scripts/owner-actions.sh --skip push_pm,push_tm,push_sr
```

The relevant local component commits are:

- `analysis-workbook`: on `l1` (2026-10-25) clean
  `analysis/mpt-core-vs-extension-private` at `add4264` was 0 behind / 0
  ahead of the private `origin`, which therefore also holds the DASICS
  commits `c0d5fb7` and `10c777a`. On 2026-11-05, during a session you
  reported active, the session commits after `2fcacc1` on local
  `research/AWB-20261105-001-cjc-scan` (no upstream; `f31d9bd` at 06:44Z)
  are on no remote; back them up from that session once it ends.
  Private branch `analysis/k3-a100-service-design-private` is at
  owner return `5db4f2c`, 0 behind / 0 ahead of private `origin`
  `beryllium-project/analysis-workbook-private` since the human-run
  `PMR-132` backup (closed 2026-10-13). Local `main` at `2a44ecb`, which
  includes `d1f2caf` (CRQ-003) and `4cf44d0` (CRQ-004), is 0/0 with the
  private `origin/main` since your 2026-11-26 push; before that, `main`
  at `4cf44d0` had been synchronized since the 2026-10-12 `PMR-129`
  split. The historical
  range contained by `origin/main` `3c9d2a3` includes Project Manager carry
  `c7cc0fa`, seven PMR-084
  owner commits through `ea72522`, and PMR-086 commits `efbfdb8` and
  `858a73b`, followed by PMR-038 HANDOFF-only commits `f7079fb` and
  `5e037b1`, then PMR-004 work `5684317` / return `635719e`, PMR-050 work
  `231cca4` / return `692caeb`, PMR-055 work `70bea16` / return `6d5d03d`,
  PMR-059 work `9d76048` / return `e6c8aad`, and PMR-063 work `62bd071` /
  return `8b5a301`. The first range remains exact backup request `PMR-085`;
  separate dependent `PMR-088` tracks only the two PMR-086 commits; PMR-089
  freezes the twelve-commit post-`858a73b` closure range at `8b5a301`;
  PMR-095 and PMR-097 separately track carries `5a646df` and `8da398d`;
- `beryllium-hypervisor/` was clean on local branch `beryllium/mvp-m0` at
  `977dd4e` (2026-10-25T22:38Z on `l1`), ahead of last-fetched
  `origin/beryllium/mvp-m0` `1a6898e`; on 2026-11-05 that branch matches
  last-fetched `origin` at `6f7b6e7`, and the checkout is on the
  development branch at `d776f324`, contained in last-fetched `origin`,
  during a session you reported active (not re-inventoried). The development branch and `beryllium/s3-mvp-plan` were at
  `1fb4641`, 0 behind / 0 ahead of last-fetched `origin`, which the owner
  records as pushed on your instructions of 2026-10-23; fifteen other local
  tips are on no remote (see "P2 Beryllium local-only branches"). On
  2026-10-23 on `lx2` it was clean on `beryllium/s3-mvp-plan` at `882868b`
  over S3 proposal `06c35f4`, and the development branch was at
  `0096de3`, pushed on your instructions of 2026-10-18 and 2026-10-22. On 2026-10-16
  it was clean on `beryllium/s1-synthesis` at `2256101` and earlier on
  `beryllium/k3-b7-bringup` at
  `PMR-090` return `56e36ae` over work `65df753` (2026-10-16). The
  `PMR-090` owner session pushed both to private `origin`, with the
  development branch then (2026-10-16) at the same commit and 0 behind / 0
  ahead, on your form answer `fast_forward=ff-push`. Before that, `PMR-134` return
  `f6fc6c7` over work `e42c6c6` (2026-10-13), `PMR-133` return `80ef261` /
  work `f0e24f1`, and `PMR-127` return `69bf8f8` / work `da65b80` reached
  private `origin` under your exact `"push the beryllium backup"`
  (2026-10-13). History: on 2026-10-06T16:03Z it was observed clean on
  `beryllium/k3-b3-bringup` at `afa4336`, behind 0 / ahead 1 of last-fetched
  `origin/beryllium/k3-b3-bringup` `6358ed2`, with a human session the
  responsible human then reported active; `afa4336` was then on no
  remote-tracking branch and is now contained. Its last recorded (104th-turn) primary state was clean at
  documentation-only PMR-077 return `a8e137e`, behind 0 / ahead 6 of
  last-fetched private `origin` `4141cf6`; maintained refs inspection at
  2026-10-06T18:16Z shows local `beryllium/single-hart-runtime-r0` at
  `f213555`, behind 0 / ahead 22 of that upstream. PMR-112 work `2313cbe0`,
  return `55b568b4`, and checkpoint `93819fd9` adopt SOT-first startup.
  PMR-077 is closed as acknowledgement at `a8e137e`, which grants no
  successor or hardware authority. Canonical
  return `1f38e699` and checkpoint `4c6acbed` close PMR-098/100 as
  acknowledgements and change owner-stated `planning/HANDOFF.md`. As of the
  last fetch, which is not a live remote check, those six commits and
  `f213555` are contained in remote-tracking
  `origin/beryllium/k3-b0-bringup` through `k3-b3-bringup`; that grants no
  push, publication, or gate. The Project Manager has no push path for
  Beryllium (the P1 script's former `beryllium/mvp-m0` step was removed on 2026-11-08). Retired candidate
  `beryllium/r8-h0-pmr-080` at `6e93461` stays local and unpushed by your
  decision (closed `PMR-090`), and `beryllium/r8-c-h0-pmr-081-v3` at
  `0d53120` is in private `origin` since the 2026-10-16 backup. The
  component handoff separately
  states local
  doc-repro branch `beryllium/doc-repro-option-a-20260929` is unpushed and
  not integrated, archive ref `archive/generated-docs-2026-09-30` points to
  `d4c5ff0`, and K0-S target `c6570558` is Beryllium-ref-contained. Source
  target `c1c7e254` is absent from Beryllium and remains owner-stated sibling
  containment evidence. PMR-090 is closed (2026-10-16).
  PMR-099 is
  closed at exact K0-A plan acceptance only. Generic helper delivery remains
  excluded; PMR-105's single-use topic fast-forward is complete and consumed;
- `helium-te-poc` clean attached `for-review` at PMR-026 durable return
  `f928aac` is synchronized 0/0 with `origin/for-review`; exact owner-only
  backup request `PMR-091` is closed from script and inspection evidence;
  `main`, `public`, tags, and every other branch were unchanged;
- `cheri-riscv-notes` is resolved since 2026-11-16 (`PMD-20261116-001`;
  canonical `main` `888f658` on its private `origin`). Since 2026-11-26
  clean `main` is at `313c71a`, 2 ahead: `PMR-158` work `394678d` and
  return `313c71a` are local and unpushed, and the push is yours. Last
  recorded before the 2026-10-21 replacement: clean local
  `docs/reconcile-project-status` at PMR-119 class-3 carry `7f67154`, 0
  behind / 3 ahead of last-fetched private `origin` `34a8b50`. PMR-114 work
  `8d1bc9d` / return `7fb49f4` and the PMR-119 carry were never pushed and
  have no known local copy on any workstation after the 2026-10-25 return
  to `l1`. Owner work
  `41e4125` integrates exactly the thirteen D4-approved paths; PMR-104,
  PMR-106, PMR-114, and PMR-119 are closed. PMR-093/096 are withdrawn;
  PMR-105 private topic backup is complete and its single-use authorization
  is consumed;
- `cheri-hypervisor-research` local `main` is at PMR-115 return `7361de4`,
  0 behind / 1 ahead of last-fetched private `origin/main` `5e7387a`; on
  `l1` (2026-10-25) it is dirty with your uncommitted 2026-10-23
  publication-preparation change set (see "P2 XRV uncommitted
  publication-preparation change set"), and the two `review-inbox/*.pdf`
  files are now ignored. Exact PMR-075/092/094 predecessor ranges are
  remotely contained and those backup requests are closed. The later
  startup-path change remains local and unpushed; inactive
  `legacy-backup/main` remains `706e708`;
- `formal-verification-research` `main` is synchronized 0/0 with
  last-fetched `origin/main` at `388690d`, which contains `c55065c` and
  `784be93` (`PMR-035`, `PMR-037`, `PML-0022`, `PML-0024`); no
  formal-verification commit is pending, though on 2026-11-05 the checkout
  also holds one untracked `inbox.txt`, which is not backed up until the
  owner decides what to do with it;
- `communications` clean `main` is at `40538bb`, 2 ahead of its private
  `origin/main` (`1f66802`, your 2026-11-05 push): `PMR-148` work
  `e484a0d` and return `40538bb` are local and unpushed, and the push is
  yours;
- `provenance-review` clean `main` is at `f45f114`, 7 ahead of public
  `origin/main` `5238a90`: the inventory commits `535a591`, `5b2ef38`,
  and `b249346`, `PMR-162` work `7e95bdf` and return `ee6caa8`, and
  `PMR-066` work `16ab7c6` and return `f45f114`; pushing publishes them
  and is your decision;
- `threat-modeler` clean `main` is at `21d8cc2`, 0/0 with public
  `origin/main` since your 2026-11-25 push of `d51833d..21d8cc2`, which
  published the `PMR-142` addendum `819f351` and the `PMR-159` and
  `PMR-160` commits; nothing is pending;
- `security-reviewer`: work `2bb4c98` and return `c2edac7` closed
  PMR-109/110; `PMR-111` is superseded; on 2026-11-08 your P0 `PMR-138`
  force push with lease made `main` `8055bec` 0/0 with its `origin`
  (then private for the repair; public again since the 2026-11-10
  replacement, `PMD-20261110-002`), and no push is pending.

The current helper's `push_fvr` path expects a remote named `backup`, while
the restored formal-verification clone has only `origin`. It will not push
by default. `c55065c` and `784be93` are already contained in synchronized
`origin/main` `388690d`, so no formal-verification push is pending; any
later helper retargeting is a separate Project Manager change. Do not create
a duplicate remote implicitly.

The XRV encompassing private fast-forward is complete and consumed.
`push_xrv` is not due: XRV's change set is uncommitted, and XRV's own rules
update its handoff before every push, so back it up in an XRV session
(see "P2 XRV uncommitted publication-preparation change set"); do not run
`push_xrv` without a new exact responsible-human
confirmation.

The helper prompts before every push, warns on a dirty worktree and skips it
automatically only under `--yes`, never forces, and changes no visibility.
Since 2026-11-08 (`PMD-20261108-001`) it runs the publication gate before
every push step: a push to a public remote is scanned and refused on a
finding, or refused outright until the gate is installed; a passing push to
a public repository still publishes. `beryllium-project/project-manager`, `threat-modeler`, and
`security-reviewer` stay public by your decisions (`PMD-20261012-001`,
`PMD-20261012-002`; security-reviewer was private only for its P0 repair,
`PMD-20261108-002`, and is public again since 2026-11-10), so keep `--skip push_pm,push_tm,push_sr` unless you
intend to publish new commits there. Report its log path and result to the
next Project Manager turn.

## Human gates unchanged

Beryllium is accepted through R7. R8-C plan target `f47ae60` is accepted as
plan text. The component records exact target `1999ee7` as accepted, but the
responsible human selected `defer` for Project Manager reconciliation;
`PMD-20260925-001` therefore keeps Project Manager R8-H0 state committed but
unaccepted. Exact KVM0 K0-A plan target `5227266` is responsible-human
accepted under `PMD-20260926-002`, satisfying K0-P only. PMR-100's canonical
return records the distinct K0-I exact-target and K0-S boundaries without
expanding their authority. K0-S preparation/status documentation is accepted
only at exact target
`c65705582c243dd908ff47d3189df07601167400`; current-package readiness,
K0-X, and K0-R remain blocked. KVM0 and K3 are `NOT RUN`; development kernel/BSP is
`UNDECIDED`. H1-H4 are not authorized. Helium is a review-and-test proof of
concept, not formally verified or hardware validated. No coordination action
grants acceptance, approval, risk acceptance, sign-off, licensing,
publication, or release.
