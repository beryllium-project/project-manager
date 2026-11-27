# Standing automation and short reports, by the responsible human's direction

- **Record ID:** `PMD-20261127-001`
- **Created:** 2026-11-27
- **Status:** recorded
- **Supersedes:** the parts of earlier records and instructions named in
  disposition 8. `PMD-20261126-002` item 8 is fulfilled.
- **Superseded by:** None

## Scope

How the Project Manager works from now on. The responsible human directed
it to automate the work it had been handing back, to resolve open items
itself, and to stop producing material that keeps growing. This record
changes the Project Manager's own rules. It changes no component's rules
and grants no human gate.

## Inputs

- At 2026-11-27T00:34:37Z (16:34 on 2026-11-26 at UTC-8) the responsible
  human said exactly:
  > ok, I don't want to keep copying back and forth between sessions, this should be more automated.
- At 2026-11-27T00:36:32Z they said exactly:
  > figure out how to automate and resolve all of these things, that's why I created a project manager agent, i am not reading and parsing all of this, which seems to grow larger and larger. get it under control, resolve the issues, yourself, or we will drop the project manager idea.
- Both answered the 154th-turn report. That report listed seven further
  actions for the human, most of them command lines to run in other
  sessions. It also asked whether the Project Manager should, without
  asking each time, start routine owner sessions, push the two
  coordination repositories, and push private component backups.
- `PMD-20261126-002` item 8 reserved exactly that standing form for the
  human's explicit yes. `PMD-20261126-003` records that the one batch run
  under the earlier one-time permission produced verified results and no
  push.
- Observed at 2026-11-27T00:44Z: the human had run the backup command
  line from that report, so communications and the CHERI notes were level
  with their private remotes. Provenance-review was still seven commits
  ahead of its public remote.
- Sizes at that time: the handoff 6,995 lines, the owner runbook 2,302,
  the parent registry 2,530, and 36 open requests.

## Disposition

1. **Reading.** The two statements are the explicit yes that
   `PMD-20261126-002` item 8 reserved, for all three parts the report
   named. They also direct the Project Manager to cut what the human has
   to read. This is the Project Manager's reading of the human's words;
   the human can narrow any part by saying so.
2. **Owner sessions.** The Project Manager starts ordinary owner sessions
   itself, unattended, with `scripts/owner-auto.sh run`, for an open
   request assigned directly to a component, when all of these hold:
   - the component is not Beryllium. That is the human's own working
     repository, a session is usually open in it, and the Project Manager
     never starts one there;
   - for OS-security, the human has said yes for that repository. Its
     ask-first rule and its restricted material stay as they are;
   - no Copilot session is open in the component and no writer lock is
     held;
   - the worktree is clean, or holds only changes that were already
     there, which the session leaves alone unless a selected request is
     about them;
   - one writer for each repository, and at most four sessions at once.

   Each session runs on `claude-opus-5.5` / `max` / `long_context`, with
   pushing blocked by deny rules and at the Git level. It commits locally
   and returns through the component's handoff. A session that meets a
   human gate records `needs_human` and stops that part. The Project
   Manager checks the commits, paths, and return before it closes
   anything.
3. **Coordination pushes.** At the end of a turn the Project Manager
   pushes this repository and the parent as plain fast-forwards, without
   asking. This repository is public, so its push happens only after
   `python3 -I -B scripts/publication-gate.py check --remote origin`
   passes.
4. **Private component backups.** After it has verified a result, the
   Project Manager pushes the component's checked-out branch to its
   private remote with `scripts/owner-auto.sh push`: fast-forward only,
   and only when the gate's anonymous probe finds the remote private. It
   never does this for Beryllium, whose branches are the human's choice.
5. **Still the human's, each time.** Any push of a component to a public
   remote, a force push, a tag, a new remote or repository, a visibility
   change, and any publication. When the human confirms one specific
   public push, the Project Manager runs it with
   `scripts/owner-auto.sh push --public-confirmation`, quoting the
   human's words, after the gate's check passes, so that the human does
   not have to copy a command.
6. **Gates and safe defaults.** Every human gate stays as recorded. When
   a gate question goes unanswered, the safe default applies: nothing is
   published, recorded, accepted, or approved. The item is then parked
   and is not repeated every turn.
7. **What the human reads.** A report is short: what changed, and the few
   items only the human can decide, each answerable in a word or two. The
   full picture stays in files. `HANDOFF.md` holds the current state only,
   and its history is frozen under `records/archive/`. The owner runbook
   lists only what only the human can do. Handoff, runbook, card, and
   registry entries are replaced when state changes, not extended with
   earlier history; Git keeps the history.
8. **What this supersedes.**
   - The instruction text that ordinary owner sessions are started only
     by the human and that the Project Manager hands over launch commands.
     `scripts/owner-session.sh` stays the human's own launcher for
     interactive work.
   - The same-turn confirmation for the two push classes in items 3 and
     4. It stays for everything in item 5.
   - The report format of `PMD-20260916-003` and the todo table in every
     report.
   - `PMD-20261126-003` item 12, which said no further owner session
     starts without a new statement; these are that statement.

   The hidden-owner path of `PMD-20260917-002` stays available and is not
   required. The single-model rule of `PMD-20261006-001` is unchanged.
9. **How to stop it.** The human says `stop automation`, or names the
   part to stop, and the Project Manager goes back to asking.

## What this record does not decide

This record is coordination evidence. It grants no acceptance, approval,
sign-off, licensing, redistribution, publication, release, formal
verification, or hardware validation. It does not decide whether
provenance-review's local commits are published, whether sessions may run
in OS-security, or any source admission in a research component. It
starts nothing in Beryllium. It adopts no standing permission for public
component pushes and no scheduled Project Manager turns.

## Follow-up

- The Project Manager works through the open requests under items 2 to 4
  and reports only what is left for the human.

## Provenance

- Written by the `project-manager` agent from the responsible human's two
  statements, the 154th-turn report they answered, and maintained
  read-only inspection on 2026-11-27.
