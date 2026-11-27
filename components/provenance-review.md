# provenance-review

- **Workspace entry:** `../provenance-review/` (ignored canonical direct
  checkout; a separate component, `PMD-20260914-003`)
- **Remote:** `origin` is the public `beryllium-project/provenance-review`,
  kept public by the responsible human (`PMD-20261012-002`). Every push
  publishes, whatever a package's `Distribution` says, and needs the
  responsible human's confirmation for that push and a passing publication
  gate (`PMD-20261125-002`).
- **Ownership:** agent-owned; its agents write only inside this repository.
  The Project Manager writes here only to carry class-3 Project Manager-role
  wording under
  `../records/decisions/PMD-20260904-003-standing-carry-authority.md`,
  committing inside this component; there is no queue and no source index.
- **Agents:** `provenance-review` (user-invocable orchestrator),
  `provenance-code-lineage` and `provenance-research` (write-disabled
  specialists); skill `provenance-analysis`; no hidden owner. All three
  profiles pin `claude-opus-5.5` with `max` / `long_context` defaults.
- **Local instructions to read first:** `.github/copilot-instructions.md`,
  `HANDOFF.md`, `RESEARCH-SOURCES.md`
- **Owner return:** `HANDOFF.md`, section `Project Manager return`. It has
  an `inbox/` for user-supplied material and no outbound queue.

## Role and boundaries

Independent provenance and attribution workspace. Its agent analyzes a
user-selected aspect across the other components, local Beryllium research,
and public primary sources, and preserves review packages
(`reviews/PRV-YYYYMMDD-NNN-*/`) with source metadata, a hyperlinked
prior-art summary with a clear latest iteration, and publication evidence.

- Every other component is a read-only, untrusted input. The Project
  Manager tasking resolver is its one admitted sibling command, a
  startup-discovery exception outside any package; given a launcher
  packet's absolute-path form instead, its sessions compare the generated
  tasking view read-only.
- Maintained scripts only: `scripts/new-review.sh`,
  `scripts/git-readonly.sh` (component inspection), `scripts/render-review.py`,
  `scripts/validate-review.sh`, and `tests/validate-agent.sh`.
- Ordinary sessions may run the two publication-gate commands below over
  their own repository; the orchestrator gives them to the human, and it
  and its specialists do not push.
- Review packages default to private; the two already published stay as
  they are, and future ones may be published push by push
  (`PMD-20261125-002`). Publication, licensing, and sign-off are separate
  human gates that the component never grants or records as granted.

## Commands (from `../provenance-review/`; the Project Manager runs none)

```sh
copilot --model claude-opus-5.5 --reasoning-effort max --context long_context --yolo   # PMD-20261108-003
/agent provenance-review                  # in Copilot CLI
bash "${PWD%/*}/project-manager/scripts/project-tasking.sh" resolve .   # check Project Manager tasking
bash ./tests/validate-agent.sh
bash ./scripts/validate-review.sh reviews/PRV-YYYYMMDD-NNN-short-name
python3 ./scripts/render-review.py --check reviews/PRV-YYYYMMDD-NNN-short-name
git diff --check
# Gate before a public push. Audit all fetched refs before public creation or visibility change.
python3 -I -B ~/.config/beryllium/publication-gate/bin/publication-gate check --repo . --remote origin
python3 -I -B ~/.config/beryllium/publication-gate/bin/publication-gate audit --repo . --all-refs
```

## Automation (`PMD-20261127-001`)

When no session is open here, the Project Manager starts unattended owner
sessions with `scripts/owner-auto.sh run` and verifies each result. The
remote is public, so it pushes nothing without the responsible human's
confirmation for that push; given one, it runs
`scripts/owner-auto.sh push --public-confirmation` with the human's words,
after the gate's check passes.

Observed state: `../../COMPONENTS.md` (parent registry). Open requests:
`../outbox/component-requests.md`, or `check Project Manager tasking` in the
component.
