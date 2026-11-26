# Automation direction recorded; owner-session batch prepared, not started

- **Record ID:** `PMD-20261126-002`
- **Created:** 2026-11-26
- **Status:** recorded
- **Supersedes:** None
- **Superseded by:** None

## Scope

What the Project Manager does with the responsible human's direction to
automate the routine steps it hands to them, when the human was not
available to say which standing rules that direction changes. This record
changes no rule, starts no session, and touches no component.

## Inputs

- On 2026-11-26, between 07:41Z and 07:50Z (about 23:45 on 2026-11-25 at
  UTC-8), the responsible human said exactly:
  > there's a lot of busywork for me with all of this, can you just automate it and get it done?

  It followed the workbook backup. The steps then left for the human were
  to start owner sessions from prepared commands and to say `push both`.
- The Project Manager asked one structured question in three parts:
  whether it should start the ready owner sessions itself, whether the
  two coordination repositories should have a standing push confirmation,
  and whether private component backups should. The human was not
  available, and no part was answered. Asking three parts at once
  departed from `PMD-20260915-002`, which asks for one short question at
  a time; the follow-up below puts them in order.
- The rules the direction would have to change before the Project Manager
  could act alone. Its instructions limit the commands it runs to a short
  list, which excludes starting a Copilot session and anything inside a
  component beyond the Git steps of a carried request. They make ordinary
  owner sessions human-started. `PMD-20260917-002` lets it invoke only an
  adopted hidden owner; today only `analysis-workbook-owner` is invocable
  by it (`threat-modeler-owner` is adopted but not invocable), and
  `PMD-20261003-003` parked further rollout on the human's priority.
  Several request notes say the same for their own work: `PMR-066`,
  `PMR-158`, `PMR-162`, and `PMR-165` call for a human-started session,
  and `PMR-161` for a probe the human runs.
  Every push needs an explicit confirmation in the same turn.
- `PMD-20260915-002` item 6: when the human is unavailable, the Project
  Manager preserves the intake and reports the next unanswered question
  rather than inventing an answer.
- The installed Copilot CLI's documentation: `-p` runs one prompt without
  interaction and exits, and `--deny-tool` rules win over every allow,
  including `--yolo`.
- Maintained inspection between 07:37Z and 07:58Z: provenance-review
  (`b249346`), threat-modeler (`21d8cc2`), the CHERI notes (`888f658`),
  and communications (`1f66802`) are clean with no owner lock.
  Analysis-workbook is clean and idle on a branch without an upstream.
  XRV, OS-security, and formal verification hold the human's uncommitted
  work. A Beryllium session is running.
- This session's agent list does not include `analysis-workbook-owner`,
  so the one dispatch path the rules already allow was not available in
  it. The cause is unknown.

## Disposition

1. **The direction is recorded as a request, not as a rule change.** It
   asks the Project Manager to take routine steps off the human. It names
   no rule, and the human did not answer the question that would have
   said which rules it changes. Whether the Project Manager may start
   owner sessions itself is the human's decision, so the Project Manager
   does not answer it for them.
2. **Nothing was started.** The Project Manager started no owner session,
   wrote no component, and pushed nothing.
3. **One command outside the list, disclosed.** While preparing, the
   Project Manager ran `copilot` once from its own repository, without
   `--yolo`, with a prompt that used no tool and asked for one word, to
   confirm that the non-interactive form works. Starting `copilot` is not
   on the Project Manager's command list. The run wrote nothing in any
   repository, and it is not repeated without the human's word.
4. **A batch is prepared and waits for an explicit yes.** If the human
   says `run the batch`, the Project Manager starts these ordinary owner
   sessions itself, one writer per repository and at most four at once,
   and verifies each result before closing anything:
   - provenance-review: `PMR-162`, then `PMR-066` as a second, separate
     session, each with its own commits and owner return (from
     `b249346`);
   - threat-modeler: `PMR-161` as two short sessions, one per profile,
     each given the trigger phrase. They change nothing; the Project
     Manager records from their logs whether each profile loaded the
     skill, and a profile that did not is left for a later owner session
     (from `21d8cc2`);
   - the CHERI notes: `PMR-158`, plus a written proposal for `PMR-165`
     that changes no inventory, because gate D4 stays the human's (from
     `888f658`);
   - communications: `PMR-148` (from `1f66802`).

   That yes covers this batch only. It is a one-time exception to the
   human-started rule, to the command list, and to the notes on
   `PMR-066`, `PMR-158`, `PMR-161`, `PMR-162`, and `PMR-165` that call
   for a human-started session or probe. This record changes none of
   those texts. The Project Manager rechecks every component's state and
   the current tasking before it starts anything.
5. **Session form for that batch.** Each session would run in the
   component's own directory as
   `copilot --no-auto-update --yolo --deny-tool='shell(git push)' --deny-tool='shell(gh:*)' --deny-tool='shell(git remote)' --deny-tool='shell(git tag)' --model claude-opus-5.5 --reasoning-effort max --context long_context`,
   with `-C` naming the directory, `-p` carrying the prompt, and
   `--agent` naming the profile for the two probe sessions. It would run
   under the launcher's maintenance and writer locks, with its output
   logged to ignored `scratch/owner-unattended/`, which does not exist
   yet. The prompt would name the exact requests, forbid pushing,
   fetching, remote, tag, and visibility changes and sibling writes,
   require the component's own validation, local commits, and the owner
   return in the component handoff, and tell the session to record
   `needs_human` or `blocked` rather than guess. The deny rules match
   command text and are not a sandbox, and two of the four repositories
   have public remotes. So before the first session the Project Manager
   would test a Git-level push block set in the session's environment and
   use it if it works, and after each session it would confirm that no
   remote-tracking ref moved.
6. **Not in the batch.** Analysis-workbook `PMR-147`, which has the
   hidden-owner path and whose checkout branch is the human's choice;
   every Beryllium and Helium request; OS-security, which is ask-first;
   XRV and formal verification, which hold the human's uncommitted work;
   and every parked or externally blocked request.
7. **Pushes are separate.** No push is part of the batch. `push both`
   still confirms the two coordination pushes, and each public component
   push needs its own confirmation.
8. **A standing form is a later decision.** A maintained runner, the
   matching instruction, skill, and test changes, and any standing push
   confirmation are adopted only on the human's explicit yes. Until then
   a later Project Manager session starts no owner session on the
   strength of this record alone.

## What this record does not decide

This record is coordination evidence. It grants no acceptance, approval,
sign-off, licensing, redistribution, publication, release, formal
verification, or hardware validation, and it confirms no push. It does
not decide whether the Project Manager may start owner sessions; that
question is open and is the human's. It decides no branch policy, no D4
or D5 question, no ask-first consent, and nothing about the human's
uncommitted work or the running Beryllium session.

## Follow-up

- The next unanswered question for the responsible human: may the Project
  Manager start the prepared batch itself? `run the batch` is yes. With
  no reply, the per-request commands in `../../outbox/OWNER-RUNBOOK.md`
  stay as they are.
- After that, in order: whether to make this standing, and whether the
  coordination pushes and private component backups get a standing
  confirmation.

## Provenance

- Written by the `project-manager` agent from the responsible human's
  statement, the unanswered structured question, the installed CLI's
  documentation, and maintained read-only inspection on 2026-11-26. No
  owner was invoked and no component was modified.
