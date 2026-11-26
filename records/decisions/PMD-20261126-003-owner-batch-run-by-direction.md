# Owner batch run on the responsible human's `run the batch`

- **Record ID:** `PMD-20261126-003`
- **Created:** 2026-11-26
- **Status:** recorded
- **Supersedes:** None. It uses the one-time exception that
  `PMD-20261126-002` prepared; that exception is now consumed.
- **Superseded by:** None

## Scope

What the Project Manager did after the responsible human approved the
prepared owner batch, what each session returned, and what stays with the
human. It touches provenance-review, threat-modeler, the CHERI notes, and
communications, and no other component.

Starting commits: provenance-review `b249346`, threat-modeler `21d8cc2`,
the CHERI notes `888f658`, and communications `1f66802`, with the Project
Manager at `af7340d` and the parent at `18b38c7`.

## Inputs

- At 2026-11-26T09:24:53Z (01:24 at UTC-8) the responsible human said
  exactly:
  > run the batch

  It answered the 153rd-turn report. That report named the six requests,
  said the sessions would run unattended with local commits only, and
  said that push blocking is rule-based, not a sandbox, with public
  remotes on two of the four repositories.
- `PMD-20261126-002` items 4 and 5: the phrase means this batch only,
  started by the Project Manager, as a one-time exception to the
  human-started rule, to the command list, and to the request notes that
  call for a human-started session or probe.
- Maintained inspection at 09:27Z: the four repositories were clean at
  their starting commits, no Copilot session was live in any of them, no
  writer lock was held, and tasking was current at `af7340d`.
- The session logs, transcripts, state files, and usage files under
  ignored `scratch/owner-unattended/`.
- The owner returns: `component://provenance-review/HANDOFF.md` at
  `f45f114240e1f0678b81d244593c827c9bae8a99` (sections `PMR-162` and
  `PMR-066`), `component://cheri-riscv-notes/meta/handoff.md` at
  `313c71ac98899f50f7ada4c3d317031bf61d6b53`, and
  `component://communications/HANDOFF.md` at
  `40538bb6450629b4aae9b4fb4004e180e7c0d50b`.
- Read-only inspection after each session: maintained state and refs,
  each commit's paths, and the changed files.

## Disposition

1. **The human's statement is the yes that `PMD-20261126-002` item 4
   names.** It covered this batch only.
2. **Six sessions ran**, all on `claude-opus-5.5` / `max` /
   `long_context`, each under the launcher's maintenance and writer
   locks, one writer per repository and at most four at once.

   | Session | Ran (UTC) | Result |
   | --- | --- | --- |
   | threat-modeler probe, profile `threat-model-maintainer` (`PMR-161`) | 09:35 to 09:36 | Loaded the gate skill through the skill tool, then ran the gate's `check`; repository unchanged |
   | threat-modeler probe, profile `threat-modeler` (`PMR-161`) | 09:37 to 09:39 | Loaded the gate skill through the skill tool, gave the command, and did not run it; repository unchanged |
   | communications `PMR-148` | 09:37 to 09:53 | `completed`: work `e484a0d`, return `40538bb` |
   | provenance-review `PMR-162` | 09:37 to 10:03 | `completed`: work `7e95bdf`, return `ee6caa8` |
   | CHERI notes `PMR-158` and `PMR-165` | 09:37 to 10:19 | `PMR-158` `completed`: work `394678d`, return `313c71a`; `PMR-165` `needs_human` |
   | provenance-review `PMR-066` | 10:04 to 10:33 | `completed`: work `16ab7c6`, return `f45f114` |
3. **Session form as run.** Each session ran as
   `copilot --no-auto-update --yolo --deny-tool='shell(git push)' --deny-tool='shell(gh:*)' --deny-tool='shell(git remote)' --deny-tool='shell(git tag)' --deny-tool='shell(git fetch)' --deny-tool='shell(git pull)' --no-ask-user --model claude-opus-5.5 --reasoning-effort max --context long_context`,
   with `-C` naming the component's workspace entry. The writer sessions
   got `-p` with a locator for a packet modelled on the launcher's packet.
   The probes got `--agent` and a prompt made of the trigger phrase, an
   instruction to do exactly what that phrase calls for, a sentence
   forbidding changes, and a request to say whether and how the gate
   skill was loaded. Beyond item 5 of `PMD-20261126-002` this added the
   fetch and pull deny rules, `--no-ask-user`, a transcript and a usage
   file for each session, and event output for the probes. The
   environment was cleared of the Project Manager session's own
   variables.
4. **Git-level push block: tested, then used.** A wrapper global Git
   configuration, set for each session through `GIT_CONFIG_GLOBAL`, kept
   the human's own global configuration, so the gate hooks stayed active,
   and rewrote every GitHub push address to a path that cannot exist. The
   Project Manager confirmed the rewrite in its own repository and then,
   with one more read-only child session in its own repository, that a
   child session's shell inherits it. None of the four repositories has
   an explicit push address that would bypass it.
5. **A side effect of the block.** Under it, anything that reads a push
   address sees a local path. The maintainer probe's gate `check`
   therefore reported the remote as a local path and scanned nothing.
   That is an artifact of the batch, not a fact about threat-modeler. The
   later packets said so, and no gate result from inside a session is
   used as evidence.
6. **Verification.** For each session the Project Manager checked the
   maintained state and refs before and after, the commits and their
   paths with read-only `git log`, `show`, and `diff` in the four batch
   repositories, the changed files, and the owner return. That read-only
   Git inspection is outside the Project Manager's usual command list and
   is part of the same exception. Every repository ended clean. No
   remote-tracking ref moved, and none of the four has a tag. The gate's
   live audit of the two public remotes passes with the item counts
   recorded on 2026-11-25 (threat-modeler 349, provenance-review 189),
   and its `check` shows provenance-review's seven local commits still
   unpushed.
7. **Closures.** `PMR-148`, `PMR-158`, `PMR-162`, and `PMR-066` are
   closed as acknowledgement of verified owner returns. `PMR-161` is
   closed on the probe evidence: both profiles load the user-level skill
   with their declared tools, so no owner change is needed. Two limits
   apply. The probes ran non-interactively with `--agent`; that an
   interactive `/agent` session exposes the same tools is assumed, not
   observed. And the probe prompt named the skill when it asked whether
   it had been loaded, so the probes show that each profile can load it,
   not that the phrase alone always makes it do so.
8. **`PMR-165` stays open on gate D4.** The owner proposes recording
   eight pointers, treating one as already represented, and declining
   ten, and asks question `PMR-165-Q01`. The Project Manager put it to
   the human once; the human was not available. Nothing is recorded
   until the human answers.
9. **Follow-up raised.** `PMR-166` asks the communications owner for the
   tasking startup mapping that `PMD-20261105-001` item 4 deferred to the
   first routed request, and for the README's stale registration wording.
10. **Nothing was pushed.** provenance-review is seven commits ahead of
    its public `origin`: its three inventory commits and four from this
    batch. Communications and the CHERI notes are each two ahead of their
    private remotes. Each push is the human's separate decision, and
    pushing provenance-review publishes.
11. **Cost.** The six sessions used about 2,763 AI credits; the CHERI
    notes session used about half of that.
12. **The exception is consumed.** The Project Manager starts no further
    owner session without a new statement from the human. A standing form
    remains the human's later decision under `PMD-20261126-002` item 8.

## What this record does not decide

This record is coordination evidence. It grants no acceptance, approval,
sign-off, licensing, redistribution, publication, release, formal
verification, or hardware validation, and it confirms no push. Closing a
request acknowledges a verified owner return; it is not review approval
of the content. Gate D4 for `PMR-165` remains open and is the human's.
This record does not make the unattended form standing and changes no
instruction file.

## Follow-up

- The responsible human answers `PMR-165-Q01`: record nothing, approve
  the eight, or name a subset.
- The responsible human decides the three component pushes and
  `push both`; the steps are in `../../outbox/OWNER-RUNBOOK.md`.

## Provenance

- Written by the `project-manager` agent from the responsible human's
  statement, the session artifacts, the owner returns, and read-only
  inspection on 2026-11-26.
