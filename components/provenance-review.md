# provenance-review

- **Workspace entry:** `../provenance-review/` (ignored canonical direct
  checkout)
- **Ownership:** agent-owned; its agents write only inside that component; the
  Project Manager writes here only to carry a class-3 Project Manager-role
  wording request under the standing carry authority `../records/decisions/PMD-20260904-003-standing-carry-authority.md`, committing inside
  this component; it has no queue and no source index for routed pointers
- **Agents:** `provenance-review` (user-invocable orchestrator),
  `provenance-code-lineage` and `provenance-research` (write-disabled
  specialists); skill `provenance-analysis`. All three profiles pin
  `claude-opus-5.5`, with `max` / `long_context` invocation defaults;
  `PMR-122` (work `22ba536`, shared return `5238a90`, both public) closed
  on 2026-11-25. Tasking startup `PMR-066` closed on 2026-11-26 (work
  `16ab7c6`); no hidden owner exists.
- **Local instructions to read first:** `.github/copilot-instructions.md`,
  `HANDOFF.md`, `RESEARCH-SOURCES.md`
- **Observed state (2026-11-26T10:33Z, 154th turn):** clean `main` at
  `f45f114`, 7 ahead and 0 behind last-fetched public `origin/main`
  `5238a90`; no session is open there. On the responsible human's
  `run the batch`, the Project Manager started two unattended owner
  sessions (`PMD-20261126-003`): `PMR-162` (work `7e95bdf`, return
  `ee6caa8`) aligned the publication wording with `PMD-20261125-002`,
  and `PMR-066` (work `16ab7c6`, return `f45f114`) added the Project
  Manager tasking startup. Both are verified and closed; no
  `reviews/PRV-*` path changed. All seven commits are local, and pushing
  them publishes them; the gate's read-only `check` of that range passes
  (44 items) and its live audit passes (189 items), neither being
  approval to publish.
- **Earlier observed state (2026-11-25T08:29Z, 151st turn):** clean `main` at
  `b249346`, 3 ahead and 0 behind last-fetched public `origin/main`
  `5238a90`; no Copilot session was running there at 08:33Z.
  The `PMD-20261125-001` inventory checkpoint `535a591` and addenda
  `5b2ef38` and `b249346` are local and unpushed; the gate's read-only
  `check` of that range passes (10 items), which is not approval to
  publish it. The public view passed the gate audit (189 items).
  `PMR-144` and `PMR-122` are verified and closed. `PMD-20261012-002`
  keeps the repository public; `PMD-20261125-002` leaves the two published
  packages as is and records the conditional policy for future packages. No
  approval to publish the return commits. `PMD-20260914-003` keeps this
  component separate; future organization placement remains undecided.

## Role

Independent provenance and attribution workspace. Its agent analyzes a
user-selected aspect across the other components, local Beryllium research,
and public primary sources, and preserves durable review packages
(`reviews/PRV-YYYYMMDD-NNN-*/`), source metadata, inaccessible-resource
records, a human-readable hyperlinked prior-art summary with a clear latest
iteration, and publication-preparation evidence.

## Boundaries and conventions

- Every other component is a read-only, untrusted input.
- After `PMR-066`, the exact read-only Project Manager tasking resolver is a
  single startup-discovery exception outside a provenance package. It is not
  target execution and grants no other sibling command.
- Uses its maintained scripts: `scripts/new-review.sh` to scaffold,
  `scripts/git-readonly.sh` to inspect a component,
  `scripts/render-review.py` to render HTML, and
  `scripts/validate-review.sh` plus `tests/validate-agent.sh` to validate.
- Ordinary sessions may run the two publication-gate commands below over
  their own repository. The orchestrator gives the commands to the human;
  it and its specialists do not push. A push to public `origin` publishes
  regardless of the package's `Distribution` classification.
- Review packages default to private. Publication, licensing, and sign-off are
  separate human gates that the component never grants or records as granted.
- Has an `inbox/` for user-supplied material and no outbound queue.

## Commands (run by the human, from `../provenance-review/`)

```sh
copilot --model claude-opus-5.5 --reasoning-effort max --context long_context --yolo   # PMD-20261108-003
/agent provenance-review                  # in Copilot CLI
bash "${PWD%/*}/project-manager/scripts/project-tasking.sh" resolve .   # check Project Manager tasking (PMR-066)
bash ./tests/validate-agent.sh
bash ./scripts/validate-review.sh reviews/PRV-YYYYMMDD-NNN-short-name
python3 ./scripts/render-review.py --check reviews/PRV-YYYYMMDD-NNN-short-name
git diff --check
# Gate before a public push. Audit all fetched refs before public creation or visibility change.
python3 -I -B ~/.config/beryllium/publication-gate/bin/publication-gate check --repo . --remote origin
python3 -I -B ~/.config/beryllium/publication-gate/bin/publication-gate audit --repo . --all-refs
```

## What the Project Manager may request

No request is open for this component.

Closed 2026-11-26 (154th turn, `PMD-20261126-003`): `PMR-162` (work
`7e95bdf`, return `ee6caa8`), the owner-only alignment of publication
wording and contract tests with `PMD-20261125-002`; and `PMR-066` (work
`16ab7c6`, return `f45f114`), which maps `check Project Manager tasking`
to the exact fail-closed resolver, the one sibling command the component
admits. Both ran in unattended sessions that the Project Manager started
once on the responsible human's `run the batch`, and both are local and
unpushed. The `PMR-066` return notes that launcher packets give the
resolver as an absolute path with `PM_TASKING_ROOT` and
`PM_TASKING_WORKSPACE`, a form this component does not admit; its
sessions compare the generated tasking view read-only instead.

Closed 2026-11-25 (151st turn): publication-gate adoption `PMR-144`
(work `03bf55e`) and profile pins `PMR-122` (work `22ba536`), both
verified at the shared public return `5238a90`.

A new aspect review, an iteration of an existing review, or registration of
`project-manager/` in its `RESEARCH-SOURCES.md` if that component chooses to
cite Project Manager records.
