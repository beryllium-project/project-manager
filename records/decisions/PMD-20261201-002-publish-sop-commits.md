# The responsible human's `publish sop`: the multi-model SOP commits of provenance-review and security-reviewer

- **Record ID:** `PMD-20261201-002`
- **Created:** 2026-12-01
- **Status:** recorded
- **Supersedes:** None. It applies the public-push rule of
  `PMD-20261127-001`: a component push to a public remote needs the
  responsible human's confirmation for that push, in the same turn.
- **Superseded by:** None

## Scope

This record holds the responsible human's confirmation of two public pushes
and the pushes made under it: provenance-review `main` through
`9244460df522609dba03537e252db3bdd4b27750` and security-reviewer `main`
through `b4497e520999524f078bdcb09bf9164eeb381a9a`, each to its public
`origin`. Maintained inspection at 2026-12-01T07:38:48Z, before the pushes:
provenance-review clean `main` at `9244460`, 2 ahead of `origin/main`
`f45f114`; security-reviewer clean `main` at `b4497e5`, 1 ahead of
`origin/main` `015c561`; no Copilot session open in either.

## Inputs

- The responsible human's message to the Project Manager at about
  2026-12-01T07:38Z (23:38 on 2026-11-30 at UTC-8), exactly:

  > publish sop

- `HANDOFF.md` at Project Manager commit
  `e91fe328dae785e1abc3055e56474c4dcfa5907a`, section "Needs you", which
  the 158th-turn report repeated. It offered: `publish sop` pushes the SOP
  commits of provenance-review and, once the responsible human has
  committed it, security-reviewer to their public remotes, each after the
  gate's `check` passes.
- `PMR-175`, closed at `e91fe32`: provenance-review work
  `d2cce31b3d06e6b42c89f251952a7017b8f9220a` and return `9244460`,
  verified.
- `PMR-174` and its question `PMR-174-Q01` in
  `component://security-reviewer/HANDOFF.md`: before this message the
  responsible human committed `b4497e5` on parent
  `015c5616852060a7a451438663ba03c8a9a9226a`; `scripts/owner-auto.sh
  verify` shows that one commit, with exactly the ten paths the question
  names and both trailers.
- `PMD-20261012-002` (both repositories public), `PMD-20261125-002`
  (provenance-review publication), and `PMD-20261108-001` (the
  publication gate).

## Disposition

1. **Reading.** `publish sop` is the offered phrase: the responsible
   human's confirmation, in this turn, of two pushes, provenance-review
   `main` through `9244460` and security-reviewer `main` through
   `b4497e5`, each to its public `origin`. Security-reviewer was already
   committed, so both pushes are in scope.
2. **Pushes.** For each, the gate's `check --remote origin` passed first
   (provenance-review 13 items, security-reviewer 18, no denylisted term).
   The Project Manager then pushed each with `scripts/owner-auto.sh push`
   and `--public-confirmation "publish sop"`, a plain fast-forward with no
   tag, which ran the check again and passed the installed pre-push hook:
   provenance-review `f45f114..9244460` and security-reviewer
   `015c561..b4497e5`. The confirmation is used up by those two pushes; a
   later public push needs a new one.
3. **Requests.** `PMR-174` closes on `b4497e5`; the closed `PMR-175`
   records the push.

## What this record does not decide

This record is coordination evidence. The responsible human's word publishes
these commits only; passing the gate is not publication approval. It grants
no release, tag, acceptance, review approval, risk acceptance, sign-off,
licensing, redistribution, formal verification, or hardware validation,
starts no security engagement or provenance review, and publishes no other
component or branch.

## Follow-up

- None for these pushes. A later public push of either repository needs
  the responsible human's word for that push (`PMD-20261125-002`,
  `PMD-20261127-001`).

## Provenance

- Written by the `project-manager` agent on `claude-opus-5.5` / `max` /
  `long_context` from the inputs above and the push logs under the ignored
  `scratch/owner-auto/`.
