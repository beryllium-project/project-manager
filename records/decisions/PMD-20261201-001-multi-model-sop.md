# Multi-model SOP: default, allowed alternatives, mechanical tier, and review rounds

- **Record ID:** `PMD-20261201-001`
- **Created:** 2026-12-01
- **Model addition:** 2026-12-18
- **Status:** recorded
- **Supersedes:** `PMD-20261006-001` in part: its one-model rule (every
  orchestrator, agent, sub-agent, and task on `claude-opus-5.5` only), its
  exclusion of different-model review, its same-model rule for requested
  security reviews, and the hook's one-model enforcement. Its retirement of
  separate scope reviews, its delivery focus, its single same-model
  `pm-auditor` pass, request-only deep security reviews, the injection of
  missing values through `modifiedArgs`, the denial of in-scope
  `run_dynamic_workflow`, and the installer's removal of retired scope
  assets remain.
- **Superseded by:** None

## Scope

Record and implement, inside the Project Manager boundary, the responsible
human's 2026-12-01 relaxation of the project-wide model SOP, and route the
component-owned remainder. This record changes the Project Manager agent
profiles' text, skill, instructions, interface, roster, README, rehydration
guide, handoff, owner runbook, and component cards; the user-level
governance hook and installer sources and their tests;
`scripts/validate-pm.sh`; the sub-agent rule of the packet that
`scripts/owner-auto.sh` writes, and comments in it, `owner-session.sh`,
and `owner-recovery.sh`; the parent `README.md`,
`.github/copilot-instructions.md`, and `COMPONENTS.md`; two new private
parent files under `../.publication-gate/`; and the owner-request table.
It writes no component repository and no user-level configuration.

Observed pre-change coordination revisions: parent
`2efb1715401baecbeaab8396eb3f05b3da4997cb`; Project Manager
`f76d54fcaedbebdfb2597e3e1b58c73ccf68596b`; authoritative request-table
blob `1124eda6ffde53f9b2e60f4b17ee47183bf9aa30`; `SOT.md` SHA-256
`a9482547cf0676654ea535f4445831776246b41777d8fd5a431731aead03f3eb`.
Read-only component snapshot at 2026-12-01T05:38Z: `beryllium-hypervisor`
clean `beryllium/mvp-s3d-plan` at `402bac5` with a live Copilot session;
`security-reviewer` clean `main` at `015c561`; `provenance-review` clean
`main` at `f45f114`; `communications` clean `main` at `314fb89`, whose
Copilot session had closed; `threat-modeler` clean `main` at `4217c7f`;
`analysis-workbook` clean `main` at `b370c5e`.

## Inputs

- The responsible human's statement to the Project Manager at about
  2026-12-01T05:22Z (21:22 on 2026-11-30 at UTC-8). It names `unlisted`
  models, and the publication gate reports that text as denylist entry 1,
  so it is recorded verbatim only in the private parent note
  `../.publication-gate/model-sop-20261201.md`. Its
  other words include, exactly: `"we will update the SOP for this project
  re AI model use, it is currently too restrictive. by default we will
  utilize the current opus 5.5 max long context."`; `"Default for
  mechanical tasks is GPT-6 Luna (use as appropriate). Default for
  code/security review is a different model family (use as appropriate).
  complex coding and planning should have one round of review."` In
  between, it allows, when requested by the user or repository-level
  settings and at the maximum available effort and context, Claude Fable
  5.2 and 5.1, GPT-6.2 Sol, GPT-5.6 Sol, GPT-6.2 Astra, and Gemini 4 Neon
  for harness, coding, review, security review, architecture, planning,
  and design; and it lets mechanical tasks be performed by MAI Code 2,
  GPT-6 Luna, and GPT-5.6 Luna.
- The Copilot CLI 1.0.118-3 model catalogue offered to this session's task
  tool on 2026-12-01: the maximum reasoning effort and context tier of each
  named model (disposition 3).
- The responsible human's direction at about 2026-12-18T08:00Z, exactly:
  `"add gpt-6.3-astra (max effort, long context) to PMD-20261201-001's
  model table"`. The Copilot CLI 1.0.129-5 catalogue offered to this
  session's task tool on 2026-12-18 lists `max` / `long_context` for
  `gpt-6.3-astra` and the same maxima as disposition 3 for the ten
  earlier models.
- `PMD-20261006-001`: the one-model, low-overhead SOP superseded in part.
- `PMD-20261108-001` and `PMD-20261126-001`: a non-public model is
  `unlisted` in public text, with nothing else said about it.
- `PMD-20261108-003`: every Copilot CLI launch command that the Project
  Manager gives, and every Project Manager launcher, names
  `--model claude-opus-5.5 --reasoning-effort max --context long_context`.
- `PMD-20260930-002` and `PMD-20260930-003`: the hook's `modifiedArgs`
  mechanism, and reinstall only while governed sessions are idle.
- `PMD-20261127-001`: unattended owner sessions on `claude-opus-5.5` /
  `max` / `long_context`.
- Component model text, read-only:
  `component://security-reviewer/` at `015c561` (four agent profiles,
  `.github/skills/beryllium-security-review/SKILL.md`,
  `.github/copilot-instructions.md`, `AGENT-INTERFACE.md`, and `README.md`:
  "There is no role-specific model, lower effort, ..." and a requested
  review "on the same single project model");
  `component://provenance-review/` at `f45f114`
  (`.github/copilot-instructions.md` lines 20-28, the orchestrator profile,
  and `README.md`); `component://communications/.github/copilot-instructions.md`
  at `314fb89` ("Session configuration": the project SOP as
  `claude-opus-5.5` for every agent and subagent); and
  `component://beryllium-hypervisor/.github/copilot-instructions.md` at
  `402bac5` (the 2026-10-06 process rule against different-model
  evaluation reviews, and its session and sub-agent model rules).
  `threat-modeler` at `4217c7f` and `analysis-workbook` at `b370c5e` pin
  `claude-opus-5.5` in their profiles and dispatch rules and state no rule
  that excludes the alternatives. Helium, formal-verification,
  OS-security, and both CHERI repositories carry no model rule.

## Disposition

1. **Default.** Every orchestrator, agent, sub-agent, and task uses
   `claude-opus-5.5` with reasoning effort `max` and context tier
   `long_context` unless another model is chosen under disposition 2 or 5.
   The Project Manager profiles keep `model: claude-opus-5.5`; launch
   commands and launchers keep naming the default (`PMD-20261108-003`);
   unattended owner sessions keep it as their session model
   (`PMD-20261127-001`), and the packet that starts them applies this
   record to their sub-agents and tasks, review rounds included; the
   installer keeps requiring it as the user default.
2. **Allowed alternatives.** When the responsible human, or a repository's
   own committed settings (agent profiles, instructions, or Copilot
   settings, changed only by its owner), request it, harness, coding,
   review, security review, architecture, planning, and design work may
   use `claude-fable-5.2`, `claude-fable-5.1`, `gpt-6.2-sol`,
   `gpt-5.6-sol`, `gpt-6.2-astra`, `gpt-6.3-astra`, or `gemini-4-neon`.
   Mechanical tasks (bounded, low-judgment work whose result is checked by
   inspection or a test, such as exact recorded edits, renames, formatting, searches, or
   running a fixed command and reporting its output) may use `mai-code-2`,
   `gpt-6-luna`, or `gpt-5.6-luna`; `gpt-6-luna` is their default, used as
   appropriate, and the default model may still do them. A mechanical-tier
   model does no other kind of work. The SOP also admits `unlisted`
   models; only the private parent note
   `../.publication-gate/model-sop-20261201.md` records which work an
   `unlisted` model may do, and public text says nothing else about them.
3. **Maximum effort and context.** Every model runs at the maximum
   reasoning effort and context tier the Copilot CLI offers for it. For
   the mechanical tier this is the Project Manager's reading: the
   statement attaches the maximum to the first list and names no setting
   for the mechanical models, and one rule keeps the hook simple. The
   responsible human may relax it for the mechanical tier. In Copilot CLI
   1.0.118-3, with `gpt-6.3-astra` added on 2026-12-18 from CLI 1.0.129-5,
   which offers the same maxima for the other models:

   | Model | Reasoning effort | Context tier |
   | --- | --- | --- |
   | `claude-opus-5.5` | `max` | `long_context` |
   | `claude-fable-5.2` | `max` | `default` |
   | `claude-fable-5.1` | `max` | `long_context` |
   | `gpt-6.2-sol` | `max` | `long_context` |
   | `gpt-5.6-sol` | `max` | `long_context` |
   | `gpt-6.2-astra` | `max` | `long_context` |
   | `gpt-6.3-astra` | `max` | `long_context` |
   | `gemini-4-neon` | `xhigh` | `long_context` |
   | `mai-code-2` | `max` | `default` |
   | `gpt-6-luna` | `max` | `long_context` |
   | `gpt-5.6-luna` | `max` | `long_context` |

   A later CLI that changes a maximum needs this table and the hook
   updated first; until then the hook denies the new value.
4. **No silent fallback.** If the chosen model, or its maximum effort or
   context tier, is unavailable, stop and report; never substitute another
   model or a lower setting.
5. **Review.** A code or security review uses, by default and as
   appropriate, a different model family from the work it reviews; a
   family is the vendor line that the model identifier's first segment
   names, such as `claude` or `gpt`. Complex coding and planning, such as
   a script, hook, or test change or a new policy record, get one review
   round before commit, with no iteration loop; routine reconciliation,
   record keeping, and mechanical work do not. Findings are fixed or
   recorded, and a review grants no gate. Separate scope reviews stay
   retired, and the scope-review agent and skill stay removed. A deep
   security review still runs only on explicit responsible-human request,
   now on a different family by default. The Project Manager's review
   round for work authored on a Claude model defaults to `gpt-6.2-sol`
   through `rubber-duck`, and to `claude-opus-5.5` otherwise; its Phase 6
   `pm-auditor` pass stays one `claude-opus-5.5` consistency audit and is
   not the review round. The `code-review`, `research`, and
   `security-review` agent types follow the user's `/subagents` settings,
   which on this workstation require `claude-opus-5.5`; a different-family
   review uses another agent type with an explicit model until the
   responsible human changes that setting.
6. **Hook and installer.** The hook admits a model only when this record
   names it. Its table holds the models of disposition 3 with their
   maxima; `unlisted` models arrive only through
   `BERYLLIUM_UNLISTED_MODELS`, which the human-run installer renders from
   the private `../.publication-gate/unlisted-models.json` (an absent file
   adds none; a malformed or non-regular file makes `install` refuse; a
   malformed value in the hook denies every in-scope task). An absent,
   null, or empty `model` receives `claude-opus-5.5`, and an absent, null,
   or empty `reasoning_effort` or `context_tier` receives the selected
   model's maximum, through `modifiedArgs` without a permission decision.
   Any other model, and any effort or context tier other than the model's
   maximum, is denied; a denial never repeats the requested model name.
   In-scope `run_dynamic_workflow` stays denied and out-of-scope calls pass
   through. `check` compares the installed configuration with a fresh
   rendering, so a changed private table fails `check` until reinstall.
   The installer still requires the user default model `claude-opus-5.5`
   (with `planModel` unset or equal) at `max` / `long_context` and still
   edits no settings. The hook cannot tell mechanical from other work or
   see who requested a model; those rules bind through instructions.
   Because it fills an omitted `model` with the default, an in-scope
   launch uses another model only when the launch itself names it; a model
   chosen only by an agent profile or a `/subagents` preference is
   replaced.
7. **Original reinstall transition (2026-12-01).** At adoption, the
   installed hook enforced `PMD-20261006-001` until the responsible human
   reinstalled it while governed sessions were idle (`PMD-20260930-003`).
   During that transition it denied every in-scope task launch naming
   another model, so work used `claude-opus-5.5` / `max` / `long_context`
   explicitly, review rounds included. A session
   already open at reinstall keeps its originally loaded environment, so
   at its next matched call the replaced script admits the named models
   but no `unlisted` model until that session restarts. Beryllium's own
   session rule then edited the installed hook's required model for each
   review launch and restored it against the old hook's SHA-256
   (`component://beryllium-hypervisor/.github/copilot-instructions.md` at
   `402bac5`, `Session SOP (2026-10-28, ...)`), until `PMR-177` retired
   it. The recommended order was therefore: reinstall after the open
   Beryllium session closed, while no other governed session worked;
   begin the next Beryllium session with `check Project Manager tasking`,
   so that `PMR-177` would retire that per-launch edit before any review
   launch; and if a review launch might have edited the hook first, rerun
   `check` and reinstall if it failed. The same rule holds after the
   2026-12-18 hook-source change: until the responsible human reinstalls
   the hook and `check` passes, every in-scope launch names
   `claude-opus-5.5` / `max` / `long_context` explicitly, as the standing
   instructions require, so no listed alternative and no different-family
   review runs. A review round in that window says so where it is
   recorded and is not a substitution under disposition 4.
8. **Component routing.** `PMR-174` (security-reviewer), `PMR-175`
   (provenance-review), `PMR-176` (communications), and `PMR-177`
   (beryllium-hypervisor) ask each owner to replace its one-model text
   with this SOP, keeping `claude-opus-5.5` / `max` / `long_context` as its
   default and profile pins unless the responsible human directs
   otherwise. The Project Manager starts unattended sessions for the first
   three under `PMD-20261127-001`; Beryllium's request waits for a session
   the responsible human launches. Threat-modeler, analysis-workbook,
   Helium, formal-verification, OS-security, and both CHERI repositories
   contradict nothing in this SOP, so they get no request now, and the
   hook governs their task launches; the review duties of disposition 5
   reach their own instructions only when the responsible human says
   `sop everywhere`, which raises one request for each.
9. **History.** Historical records, review packages, threat models,
   session records, and comparison artifacts remain unchanged;
   `PMD-20261006-001` receives only a forward pointer.

## What this record does not decide

This record is coordination evidence. It does not grant acceptance,
approval, review approval, risk acceptance, sign-off, licensing,
redistribution, publication, release, formal verification, hardware
validation, implementation authority, component write authority, push,
remote change, or tag authority. It installs no user-level configuration,
changes no `/subagents` or other user setting, chooses no model for a
component, and changes no component profile. Beryllium remains accepted
through R7; R8-H0 is a committed candidate and is not accepted; H1-H4 are
not authorized; K3 hardware is `NOT RUN`. Helium remains a review-and-test
proof of concept and is not formally verified or hardware validated.

## Follow-up

- To enable the 2026-12-18 addition, and to end the default-only window
  of disposition 7, the responsible human reinstalls and checks the hook
  while governed sessions are idle, from the workspace root recorded in
  `../COMPONENTS.md`:
  `bash ./project-manager/scripts/beryllium-governance.sh install && bash ./project-manager/scripts/beryllium-governance.sh check`.
  Done: on 2026-12-18 the responsible human reported `done gov hook` for
  that install-and-check command; the check's own output was not
  reported, and the installed hook file names `gpt-6.3-astra` as the
  Project Manager read it, so that window is taken as ended.
- security-reviewer, provenance-review, and communications copied the
  allowed-model list into their own instructions and tests under
  `PMR-174`..`PMR-176` and still name only the ten earlier models, so
  their own rules do not yet admit `gpt-6.3-astra`. On the responsible
  human's `align model lists` (2026-12-18) the Project Manager raised
  `PMR-180` (security-reviewer), `PMR-181` (provenance-review), and
  `PMR-182` (communications); it edits none of them. 2026-12-18 (164th
  turn): `PMR-181` and `PMR-182` are closed; `PMR-180` waits for the
  responsible human.
- The original owner requests `PMR-174`..`PMR-177` are closed.

## Provenance

- On 2026-12-18 the main session ran in the CLI's `auto` mode, which chose
  `gpt-6.2-sol` at reasoning effort `medium`, below disposition 3's
  maximum; that model made the model-table, hook, test, and instruction
  edits (Project Manager baseline `59c681e`, parent `62872c1`). Its review
  round ran through `rubber-duck` on `gpt-6.2-sol` / `max`, the author's
  own family rather than disposition 5's different-family default, and
  found no blocking issue. The `pm-auditor` pass on `claude-opus-5.5` /
  `max` found none either; its stale and minor items were fixed in the
  handoff, runbook, hook comment, and this record. The session then
  returned to `claude-opus-5.5` / `max`, which corrected this entry from
  the session log. Because the first round was same-family, a second
  round ran through `rubber-duck` on `claude-opus-5.5` / `max` /
  `long_context`, the different family. It found nothing blocking and
  five non-blocking items, all fixed here: the default-only window
  before reinstall (disposition 7), the three component model lists
  (Follow-up), the exact `check` drift line, Beryllium's retired hook
  edit, and this entry. No human review of the diff is recorded.
- Written by the `project-manager` agent on `claude-opus-5.5` from the
  inputs above and the read-only snapshot of
  `scripts/inspect-components.sh`. No component repository or user-level
  Copilot configuration was modified by this record.
- One review round ran before commit (disposition 5). A `rubber-duck`
  launch on the default reviewer, `gpt-6.2-sol`, was denied by the
  installed hook, which still enforces `PMD-20261006-001`; the round then
  ran through `rubber-duck` on `claude-opus-5.5` / `max` / `long_context`
  under disposition 7. It returned eight findings, none blocking, and this
  change fixes all eight: the explicit naming of disposition 6; the
  repositories without a request and `sop everywhere` (disposition 8); the
  installer's refusal of a multi-document or empty private table; sandbox
  installer tests that no longer read the real private table, with
  refusal tests for multi-document, empty, symlinked, and directory
  tables; the reinstall order of disposition 7; the wording of the inputs
  and of the family definition (disposition 5), and synthetic model names
  in the hook tests; the mechanical-tier reading of disposition 3; and the
  pointer to the private note (disposition 2).
- The Phase 6 `pm-auditor` pass on `claude-opus-5.5` / `max` /
  `long_context` returned no blocking item; this change fixes its stale
  and minor items, including the packet rule of disposition 1 and the
  review-round transition of disposition 7.
