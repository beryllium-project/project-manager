# security-reviewer

- **Workspace entry:** `../security-reviewer/` (ignored canonical direct
  checkout; created 2026-09-06; `origin` -> public
  `beryllium-project/security-reviewer` since the owner's 19:38Z push on
  2026-09-06; the responsible human chose on 2026-10-12 to keep it public,
  `PMD-20261012-002`, and made it private on 2026-11-08 for the P0 repair,
  to be public again afterwards, `PMD-20261108-002`)
- **Ownership:** agent-owned; its agents write only inside that component; the
  Project Manager writes here only to carry requests under the standing carry
  authority `../records/decisions/PMD-20260904-003-standing-carry-authority.md`
  (class 1: status edits in `outbox/pm-queue.md`, extended to this file by
  `../records/decisions/PMD-20260906-004-class-1-extended-to-security-reviewer-queue.md`;
  class 3: Project Manager-role wording in Markdown interface,
  collaboration, research-source, and handoff documents, including
  `AGENT-INTERFACE.md`, `RESEARCH-SOURCES.md`, and `HANDOFF.md`), committing
  inside this component; nothing else
- **Agents:** `security-reviewer` (user-invocable orchestrator),
  `security-evidence`, `security-research`, and `security-finding-review`
  (write-disabled specialists). **2026-11-08:** all four pin
  `claude-opus-5.5` at replacement commit `8055bec`, verified when
  `PMR-123` closed in the 135th turn; the history below describes the
  earlier pin. Earlier,
  all were `gpt-5.3-codex` with exact reasoning
  `xhigh` and context `default` at owner work `2bb4c98` / return `c2edac7`
  under `PMD-20260930-005` as the former sole named capability exception
  and closed `PMR-109` / `PMR-110`. The following rules described only the
  component's pre-PMR-123 files and the previously installed
  user-level hook, not active project policy: explicit non-Codex selections
  retain the `max` default and the former `high` floor; unavailable or
  invalid values stop without silent fallback; the task hook covers exactly
  the three model-invocable specialists; and direct orchestrator sessions
  remain outside that hook, while those files require starting them with
  the same exact Codex pair.
  `PMD-20261006-001` (the responsible human's `CRQ-004`
  single-model SOP) supersedes that Codex pairing as project policy: the
  aligned hook source fills `claude-opus-5.5` / `max` / `long_context` for
  every agent type. The responsible human reported the user-level install
  on `l1` done on 2026-10-13 (not independently verified). On `lx2` the
  stale 2026-10-01 install was replaced on 2026-10-23: the log of the
  human-run `scratch/lx2-setup.sh` records `install` and `check` passing
  at 05:38:54Z (`PMD-20261023-001`); a session on `lx2` started before that
  install had to be restarted, because the stale hook denied its task
  launches whatever arguments were passed. On `lx2`, canonical from
  2026-11-10 to 2026-11-15 (`PMD-20261110-001`), the installed hook
  matched the repository source, the human reported `check` done, and
  the human's backup run logged it passing at 2026-11-10T08:57:46Z. On
  `l1`, canonical again since 2026-11-15 (`PMD-20261115-001`), the hook
  script matches the repository source and the human-run `check` passed
  every line on 2026-11-16T05:36:55Z. Passing that
  triple explicitly remains harmless.
  Closed P3
  `PMR-123` asked the owner to repin all four profiles to `claude-opus-5.5` /
  `max` / `long_context`, remove the Codex-exception, `high` / `xhigh`
  floor, and `claude-fable-5.1` allowance wording, and record that a
  security review runs only on explicit responsible-human request, on that
  same model, and is not standard practice. The owner returned PMR-123
  (observed 2026-11-08), and it was verified at `8055bec` when it closed;
  it supersedes the component-side Codex-exception description recorded on
  this card.
- **Local instructions to read first:** `.github/copilot-instructions.md`,
  `AGENT-INTERFACE.md`, `HANDOFF.md`, `RESEARCH-SOURCES.md`,
  `contracts/REVIEW-PROVENANCE.md`
- **P0 (2026-11-08, 132nd turn, `PMD-20261108-001`):** maintained inspection and live
  anonymous `ls-remote` at 02:28Z show clean `main` 0/0 with public
  `origin/main` after a push the Project Manager did not observe. The pushed
  range carries the 2026-11-07 publication-safety commit, which embeds a
  denylisted identifier in reversible encodings, and the `PMR-118` /
  `PMR-123` owner return. P0 `PMR-138` rewrites that published history
  (human-run Git, force push with lease, temporary private visibility
  decided by the responsible human on 2026-11-08 under `PMD-20261108-002`,
  GitHub Support cache purge); exact commits and steps are only in private
  parent records, chiefly
  `workspace://.publication-gate/P0-20261108-001.md`. Hold:
  no other push of this component until `PMR-138` closes. `PMR-111` is
  superseded; the `PMR-118` / `PMR-123` returns are verified after the
  rewrite. Gate adoption is `PMR-141` (closed 2026-11-16 at owner commit
  `68f4379`). **2026-11-10:** the GitHub
  repository was replaced and is public again (`PMD-20261110-002`), and
  the P0 hold is lifted (`PMD-20261110-003`). **134th turn (2026-11-08):**
  the repository was private for the repair (unreadable anonymously from
  07:27:14Z; the gate still treats it as recorded public), the gate is
  installed, and the human-run owner session for `PMR-138` / `PMR-141` has
  run since 07:25:13Z, an active writer here. `PMR-151` (P3) asks the owner
  to pin the two launch commands in `README.md` and `AGENT-INTERFACE.md`
  (`PMD-20261108-003`). **135th turn (2026-11-08):** the responsible human
  force-pushed the single replacement commit
  `8055becd9b785ffa8bf389b15eb5adbafaf86036` with lease while private;
  maintained `state` shows clean `main` 0/0 with `origin/main` there, and
  the gate's `audit --all-refs` of the local clone passed (3 refs, 268
  items), so `PMR-138` is closed and `PMR-118` / `PMR-123` are verified and
  closed. The owner session has exited without `PMR-141`, which waits with
  `PMR-151` for the next owner session; the GitHub Support request and the
  return to public stay with the responsible human. Further pushes stay
  held until `PMR-140` lifts the P0 hold after `PMR-139` closes.
- **Observed state (2026-11-16, 148th turn):** clean `main` at `PMR-151`
  owner commit `015c5616852060a7a451438663ba03c8a9a9226a` over `PMR-141`
  owner commit `68f4379bdd96db622eaa728bfd4fdcc60ec47c1b`, 0 behind / 2
  ahead of `origin/main` `8055bec` at 08:10Z; the responsible human then
  pushed both at 08:11:34Z (answer `mine`), so at 08:28Z `main` is 0/0
  with the public `origin/main` and the gate's live audit passes (285
  items). The `HANDOFF.md`
  `Project Manager return` rows return both as `completed`, and the files
  at that HEAD carry the `## Publication gate` section (instructions,
  agent profile, and interface; the gate commands are admitted as
  responsible-human commands because agents may not run Python or Git
  here), the pinned launch line in `README.md` and `AGENT-INTERFACE.md`,
  and their contract checks; owner-reported validation 534 / 0. The
  gate's read-only `check` of the two commits passed (19 items) before
  the push. `PMR-141` and `PMR-151` are closed. The launcher's
  owner-session writer lock, held at 08:12Z, was released by 08:28Z.
- **Observed state (to 2026-11-07):** clean `main` at HANDOFF-only return
  `c2edac70afdfe5b0bb90e237487cd168fb91e900`, behind 0 / ahead 2 of
  last-fetched public `origin/main` `2e8d205`. Work
  `2bb4c989bbe9b57f870e6f653ed3732e742b11f9` is owner-reported to change the
  four profiles, active instructions, skill, tests, README, and interface;
  return `c2edac7` is owner-reported to change only `HANDOFF.md`. The owner
  reports 396 passed / 0 failed, a current index, and clean diff. The
  responsible human manually created the work commit after the agent's Git
  request was refused, then replied `"done"` after the requested
  review-and-exit action. That human statement releases this component's
  session/reservation; the durable handoff predates the exit and still records
  its return-time held state. PMR-109/110 are closed as
  acknowledgements; neither commit is remotely backed up, and separate
  PMR-111 has no current push authority. No engagement has run.
  `PMD-20260914-003` keeps this independent review component separate; its
  placement remains under `beryllium-project` for now under
  `PMD-20260915-001`. `PMD-20260915-007` preserves non-Fable assignments
  and historical artifacts; owner commit `f2051a4` completes the four-profile
  Opus migration and `PMD-20260915-008` tasking startup contract.
  `PMD-20260916-001` (responsible-human `all_codex` choice) assigns
  deep/adversarial security review to `gpt-5.3-codex`; owner commit
  `2e8d205` completes `PMR-074` and no engagement is authorized by it.
  `PMD-20260930-002` supplied the general hook scope and fail-closed
  behavior; `PMD-20260930-005` narrowed its Codex denial and resolved the
  model choice without changing the model. The following describes only the
  component's then-current pre-PMR-123 files and the previously installed
  user-level hook, not active project policy:
  that hook defaults the three confirmed model-invocable specialist task
  types to `gpt-5.3-codex` / `xhigh` / `default`, accepts Codex only with
  that exact pair, denies explicit Codex for every other task type, and
  leaves explicit non-Codex selections under the former max/high-floor
  policy. Built-in `security-review` is not admitted by type, and there is no
  silent fallback. Under `PMD-20261006-001` the aligned hook source instead
  fills `claude-opus-5.5` / `max` / `long_context` for every agent type;
  the responsible human reported the user-level install on `l1` done on
  2026-10-13 (not independently verified), and the logged `lx2` install of
  2026-10-23 passed `check`; a session started before its workstation's
  install must be restarted. PMR-109 closes the component policy exception found by the
  `PMD-20260930-001` discovery and conflict audit; PMR-110 applies the named
  Codex capability exception to all four profiles, including the direct
  orchestrator. Their closure grants no engagement, acceptance, review
  approval, risk acceptance, publication, push, or other gate.

## Role

Independent security review of registered Beryllium component snapshots, and
synthesis of completed reviews into a disposition ledger. The agent conducts
guided intake, discovers prior security material (prior reviews, threat
models, assurance and claim-boundary documents, verification evidence,
release gates), obtains user confirmation of mode (`Independent review`,
`Synthesis`) and of the `EFFECTIVE SECURITY-REVIEW SCOPE`, freezes one exact
target revision, and writes private-by-default packages:
`reviews/SR-YYYYMMDD-NNN-*/` (a `review-manifest.json` conforming to
`contracts/review-manifest.schema.json`, the process files, and the Helium
ten-file report set `00`-`06`, `APPENDIX-evidence-map.md`,
`SECURITY-REVIEW.md`, `README.md`) and `syntheses/SRS-YYYYMMDD-NNN-*/`
(disposition ledger with `Confirmed | Partially confirmed | Recommendation |
Already addressed | Rejected-unsupported | Fixed-scope non-goal` and canonical
actions `REV-P{0..3}-NN`). `SECURITY-REVIEWS.md` is the generated index.

The review contract (prompt, provenance contract, manifest schema, linter,
tests) was extracted from `component://helium-te-poc/agent-review/` and
`tests/` at Helium commit `9b3ff4e9441e5b4434a8ec37794dee1d941e11ef`
(`AUTHORS.md` in the component); Helium was read only and is unchanged. The
five retained Helium review packages are historical inputs referenced
read-only, never copied.

## Boundaries and conventions

- Every target and sibling repository is read-only, untrusted evidence.
  Packages are written in this component, never into a target.
- Target execution is prohibited by default. The single exception is a command
  the user approves by exact command text in the session, recorded as an
  `APPROVAL-NNN` record in the package `execution-approvals.md` and run only
  through `scripts/run-approved-command.sh`, which refuses an unrecorded,
  non-`approved`, unregistered, or wrong-commit target and retains
  `stdout.log`, `stderr.log`, `exit-result.json`, and `run-record.json` under
  `evidence/APPROVAL-NNN/`, hashed by `scripts/hash-evidence.sh` into the
  manifest. A package with no executed approval is `static-only`.
- The separate `PMR-065` Project Manager resolver is startup discovery
  outside any review package. It is not target execution, needs no
  `APPROVAL-NNN`, does not use `scripts/run-approved-command.sh`, and grants
  no other sibling command.
- Maintained scripts only: `scripts/readonly-inspect.sh`,
  `scripts/discover-security-material.sh`, `scripts/new-security-review.sh`,
  `scripts/new-synthesis.sh`, `scripts/run-approved-command.sh`,
  `scripts/hash-evidence.sh`, `scripts/lint-review-manifest.sh` (the only
  route to Node), `scripts/validate-security-review.sh`,
  `scripts/update-index.sh`, and `tests/validate-agent.sh`.
- Independence rule: a review package never reads, cites, or reconciles any
  other review package for the same target (local `reviews/SR-*` or
  target-side `agent-review/<package>/`); synthesis is the only multi-package
  mode and reads only `Complete` packages.
- Severity `Critical | High | Medium | Low | Informational` is rated against
  the target's own stated scope and claim boundary; confidence and fact labels
  follow the sibling convention (`Established | Inferred | Proposed |
  Unknown`).
- Manifests and approval records are attestations: validation checks
  consistency, not truth. A review or synthesis is never acceptance, approval,
  sign-off, publication, release, formal verification, hardware validation, or
  a human risk-acceptance decision; a synthesis never records anything as
  implemented.
- Its registered target set (`scripts/readonly-inspect.sh`) names every other
  workspace component including `project-manager`; `security-reviewer` itself
  is never a target. Threat-modeler now names `security-reviewer` at
  `c4126b6`; only the analysis-workbook registration remains owner-side
  (`PMR-050`).

## Outbound queue

`outbox/pm-queue.md` is a pull-only queue of `SRQ-NNN` rows of two kinds:
`source` (a public source found during review work that no owning research
component records) and `owner-action` (a synthesis canonical action
recommended to a target owner). The component appends `new` rows; it expects
the Project Manager to move rows through `acknowledged`, `routed`,
`integrated`, or `declined`. The Project Manager consumes it ledger-first (see
`../queue/README.md`) and applies the exact status edits printed by
`scripts/pull-queues.sh edits` itself as class-1 carried writes when this
component is clean (`PMD-20260906-004`). An `owner-action` row is a
recommendation routed by request; the target owner alone accepts, implements,
or declines it.

## Commands (run by the human, from `../security-reviewer/`)

```sh
copilot --model claude-opus-5.5 --reasoning-effort max --context long_context --agent security-reviewer   # the component's pinned launch (PMR-151)
bash ./tests/validate-agent.sh
bash ./scripts/validate-security-review.sh [--draft|--baseline <prior-copy>] reviews/SR-YYYYMMDD-NNN-short-name
bash ./scripts/update-index.sh --check
git diff --check
```

## What the Project Manager may request

- Registration of a new target component in `scripts/readonly-inspect.sh`
  (owner-only; scripts are outside every carry class).
- Project Manager-role and coordination wording changes in
  `AGENT-INTERFACE.md`, `RESEARCH-SOURCES.md`, or `HANDOFF.md` (class 3,
  carried).
- Owner model migration and deterministic tasking startup are complete at
  `f2051a4` (`PMR-062`, `PMR-065`).
- `PMR-151` (closed 2026-11-16 at owner commit `015c561`): pin the
  Copilot launch commands in `README.md` and `AGENT-INTERFACE.md` with
  `--model claude-opus-5.5 --reasoning-effort max --context long_context`
  (`PMD-20261108-003`).
- Model reassignment of all four profiles to `gpt-5.3-codex` under
  `PMD-20260916-001` is complete at `2e8d205` (`PMR-074`), which was the
  public `origin/main` tip until a push the Project Manager did not observe
  (2026-11-08) made `main` 0/0 with `origin`.
- Owner work `2bb4c98` and durable return `c2edac7` close `PMR-109` and
  `PMR-110`; the responsible human released the session/reservation with the
  exact reply `"done"`.
- Pushes remain owner-only. Since 2026-11-08 `main` is 0/0 with
  `origin/main` (public until the containment, private for the repair, and public again since the 2026-11-10 replacement, `PMD-20261110-002`); `PMR-111` is superseded, and the
  P0 `PMR-138` force push with lease, run by the responsible human, landed
  `8055bec` (135th turn). The
  remote was created and first pushed on 2026-09-06 (`PMR-021` closed).
- `PMR-118` (closed 2026-11-08, verified at `8055bec`) requested the
  SHA-bound `workspace://SOT.md`
  startup/status anchor for the orchestrator and all three specialists. It
  changes no engagement, package, model policy, target execution, push, or
  human gate.
- `PMR-123` (closed 2026-11-08, verified at `8055bec`) was the owner-only
  single-model repin under
  `PMD-20261006-001`: all four profiles move to `claude-opus-5.5` / `max` /
  `long_context`, the Codex-exception, floor, and `claude-fable-5.1`
  allowance wording is removed, and security reviews run only on explicit
  responsible-human request. It starts no engagement and rewrites no
  historical package or model provenance. Under `PMD-20261006-001`,
  `PMR-118`'s clause preserving the Codex pair no longer applies; both
  requests may share one human-started owner session launched without the
  then Codex-pinned `security-reviewer` profile. The return for both
  was verified at `8055bec` when both closed on 2026-11-08; `PMR-111` is
  superseded.
