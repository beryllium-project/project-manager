# Model naming in public text: one non-public family, every other model named

- **Record ID:** `PMD-20261126-001`
- **Created:** 2026-11-26
- **Status:** recorded
- **Supersedes:** None (it clarifies the `unlisted` rule of `PMD-20261108-001`)
- **Superseded by:** None

## Scope

Which model names the Project Manager records in public text, such as this
repository, and which it withholds. It touches Project Manager records
only; component rules and the publication gate are unchanged.

## Inputs

- At about 2026-11-26T01:58Z the responsible human stated which models
  are not named. The exact statement names a model family, and the
  publication gate reports that text as denylist entry 1, so it is not
  reproduced here. It is recorded in the private parent note
  `../.publication-gate/model-naming-20261126.md`.
- The statement answered the 151st-turn report, which said that the
  Project Manager had not named its own session's model in this
  repository. That session ran on `claude-fable-5.2` at `max` effort: the
  responsible human changed the session's model right after launch, from
  the configured `claude-opus-5.5` to `gpt-6.1-sol` for about seven
  seconds and then to `claude-fable-5.2`, before sending the prompt.
- `PMD-20261108-001`: a non-public model is `unlisted` in public text,
  with nothing else said about it; denylist entries are referred to by
  number only.
- `HANDOFF.md` at `545b2e2`, "What changed in this turn", 151st-turn
  "Model" note: "The model is not named in this public record".

## Disposition

1. **One family is non-public.** Models of the family named in the
   private note are never named in public text. There they are `unlisted`,
   with nothing else said about them, and the family name itself stays out
   of public text.
2. **Every other model is named.** Models outside that family are public
   and are recorded by name wherever a record needs them, including
   session, sub-agent, and model-policy records. The Project Manager does
   not withhold a model's name because it is unsure whether the name is
   public.
3. **When unsure, check the text, not the denylist.** The Project Manager
   scans the intended public text with the gate (`scan-tree`, or the
   working-tree scan in `scripts/validate-pm.sh`) and reads the private
   note; it does not open the denylist to compare names, and it does not
   guess.
4. **Correct the 151st-turn note.** The handoff now names
   `claude-fable-5.2` for the 151st and 152nd turns' main sessions. The
   single-model SOP (`PMD-20261006-001`) is unchanged: it names
   `claude-opus-5.5` / `max` / `long_context` for every orchestrator,
   agent, sub-agent, and task. The main session's model comes from the
   responsible human's launch and settings, so those two sessions ran
   outside the SOP by the human's selection. Their sub-agents ran on the
   SOP model, and Project Manager records carry no SOP exception.

## What this record does not decide

This record is coordination evidence. It changes no denylist entry, gate
behavior, component rule, or model policy, and it does not decide which
model any session uses. It grants no acceptance, approval, sign-off,
licensing, redistribution, publication, release, formal verification, or
hardware validation. Every public push still passes the gate and needs
the responsible human's same-turn confirmation.

## Follow-up

- None required. The correction is in `../../HANDOFF.md` ("What changed
  in this turn", 151st- and 152nd-turn "Model" notes).

## Provenance

- Written by the `project-manager` agent from the responsible human's
  statement, the gate's scan result, and the session's own model records
  on 2026-11-26.
