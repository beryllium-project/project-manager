# The responsible human's answers: always back up both, approve the eight

- **Record ID:** `PMD-20261127-004`
- **Created:** 2026-11-27
- **Status:** recorded
- **Supersedes:** For communications and Helium, the per-push word that
  disposition 3 of `PMD-20261127-002` requires, once each component's own
  rule has changed (disposition 2 below). Nothing else.
- **Superseded by:** None

## Scope

The handoff listed optional choices with their safe defaults. The
responsible human took two of them. This record states their words, what
each covers, and what the Project Manager does next. It touches
communications, Helium, and the CHERI notes, and, for the queue mirror,
the analysis-workbook.

## Inputs

- At 2026-11-27T19:34:33Z (11:34 at UTC-8) the responsible human said
  exactly:
  > always back up both, approve the eight
- `HANDOFF.md` at Project Manager commit
  `8a5c10eff34f75cbfd2870262b806aeb8c84e1cf`, section "Needs you", which
  offered:
  - `always back up both`: lets the Project Manager back up
    communications and Helium without asking each time; their owner
    sessions change those two rules first;
  - `approve the eight`: adds the eight references that the CHERI notes
    owner proposed to its bibliography (`PMR-165-Q01`).
- `../communications/.github/copilot-instructions.md` at
  `22df3bf7a950e3501a3a102e57bbdf8271c5d360`, "Human gates": a push needs
  the responsible human's explicit consent at the time, and prior or
  general consent never carries forward.
- `../helium-te-poc/HANDOFF.md` at
  `567ed34ea6c5ec2838de214c63d7c63f1c9e87ed`: "Automation must not change
  remotes or push", and, under "Do not", "configure a remote or push from
  automation".
- `../cheri-riscv-notes/meta/handoff.md` at
  `313c71ac98899f50f7ada4c3d317031bf61d6b53`, question `PMR-165-Q01`:
  gate D4, whether the eight pointers recommended `record` (`PMQ-038`,
  `PMQ-041`, `PMQ-048`, `PMQ-056`, `PMQ-060`, `PMQ-149`, `PMQ-150`,
  `PMQ-151`) may enter `references/references.bib` as metadata-only
  entries, with the choices `record_nothing`, `approve_record_set`, and
  `approve_subset`, and with its `authorizes` and `does_not_authorize`
  fields.

## Disposition

1. **Reading.** The message takes two of the offered phrases, word for
   word.
2. **`always back up both`.** This is the responsible human's standing
   word for one kind of push in two repositories: the Project Manager's
   fast-forward backup of the checked-out branch to the private `origin`,
   after it has verified a result. For communications that branch is
   `main`; for Helium it is `for-review`. It takes effect in each
   repository only after an owner session has changed that repository's
   own rule to say so (`PMR-172` for communications, `PMR-173` for
   Helium) and the Project Manager has verified the change. After that,
   `scripts/owner-auto.sh push` no longer asks for the human's words
   there. Everything else stays as it is: neither repository's own agents
   push; a push to any other remote, a force push, a tag, a new remote,
   and every submission, pull request, email, and publication stay the
   responsible human's, each time; Helium's `public` remote is never
   pushed by the Project Manager. The human ends this by saying
   `stop private backups`, or by naming one repository.
3. **`approve the eight`.** This is the responsible human's answer to
   `PMR-165-Q01`: the choice `approve_record_set`. Gate D4 is closed, by
   this record, for those eight pointers only. It authorizes what the
   question's `authorizes` field states: an owner session adds one
   metadata-only entry for each to `references/references.bib`, with its
   relevance score and with metadata verified against the primary source,
   and may add a curated-view row. It authorizes nothing in the
   question's `does_not_authorize` field: no copy or redistribution of a
   source, no wiki or SoK claim, no entry for a pointer that the owner
   proposed to decline or to treat as already represented, no change to
   workbook queue statuses, no push, and no publication, licensing, or D5
   decision. The queue statuses and the backup push in disposition 4 rest
   on other grounds: class 1 of `PMD-20260904-003`, and disposition 3 of
   `PMD-20261127-002`.
4. **What the Project Manager does.** It starts one owner session in each
   of the three repositories, verifies each result, mirrors the nineteen
   CHERI notes dispositions into the queue, and backs the results up. The
   CHERI notes backup rests on the reading in disposition 3 of
   `PMD-20261127-002`.

## What this record does not decide

This record is coordination evidence. Beyond the D4 approval of those
eight metadata-only entries, it grants no acceptance, approval, sign-off,
licensing, redistribution, publication, release, formal verification, or
hardware validation. D5 for the CHERI notes stays open. The standing word
covers private backups of the two named branches and no public push.

## Follow-up

- The Project Manager runs `PMR-165`, `PMR-172`, and `PMR-173`, then
  removes communications and Helium from the list of repositories for
  which `scripts/owner-auto.sh push` asks for the human's words.

## Provenance

- Written by the `project-manager` agent from the responsible human's
  message, the handoff it answered, and the three component files named
  above, on 2026-11-27.
