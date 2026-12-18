# beryllium-hypervisor

- **Workspace entry:** `../beryllium-hypervisor/` (ignored canonical direct
  checkout; the parent tracks no object for it, and its linked worktrees
  under the workspace-root `worktrees/` are owner work)
- **Remotes:** `origin` is the private
  `beryllium-project/beryllium-hypervisor-internal`. The public repository
  `beryllium-project/beryllium-hypervisor` changes only by the responsible
  human's own pushes, each passing the publication gate.
- **Ownership:** the responsible human's own working repository. The
  Project Manager writes nothing here: it is carry-ineligible under
  `../records/decisions/PMD-20260904-003-standing-carry-authority.md`, so
  every change is a `PMR-NNN` request for its own sessions.
- **Agents:** none user-invocable and no owner profile; maintained skills
  `helium-documentation`, `human-review-summary`, `project-snapshot`, and
  `reviewable-turn-summary`, and, since 2026-12-18, five on-demand rule
  skills, `be-landing`, `be-hosts`, `be-tooling`, `be-earlier-work`, and
  `be-r-checks`, which its instructions give the same authority as
  themselves. Its committed instructions state its own
  session, sub-agent, and review model rules; its startup reads
  `workspace://SOT.md` and maps `check Project Manager tasking` to the
  fail-closed resolver.
- **Local instructions to read first (on the checked-out branch):**
  `.github/copilot-instructions.md`, `planning/HANDOFF.md`,
  `planning/roadmap.md`, `LLM_POLICY_ALIGNMENT.md`
- **Owner return:** `planning/HANDOFF.md`, section `Project Manager return`.

## Role and boundaries

Canonical Beryllium (`Be` / `be`) implementation: restricted-C architecture
models, the bounded single-hart runtime sequence, Rocq and host evidence,
QEMU packages, documentation, exact responsible-human acceptance records, and
the retained Helium pathfinder under `pathfinder/`.

- Preserve Beryllium (`Be` / `be`, `be_` / `BE_`) versus Helium (`He` / `he`,
  `he_` / `HE_`) naming and the restricted GNU C plus explicit
  assembly/platform boundary.
- Plans, implementation authorization, exact-target acceptance, validation
  evidence, push, tag, publication, release, Linux submission, and human
  sign-off are distinct gates. Never infer or record responsible-human
  acceptance; automation must not add a human `Signed-off-by`, approve
  public release, or edit `pathfinder/publication-gate.conf`.
- Project Manager assurance wording: Beryllium is accepted through R7.
  Beryllium R8-H0 is a committed candidate and is not accepted; H1-H4 are
  not authorized; K3 hardware is `NOT RUN`. A validated candidate, approved
  predecessor, or inherited gate never approves a successor.
- Component-side acceptance and status records (later plan and milestone
  acceptances, board runs, the recorded drop of KVM0 and R8 H1-H4) are not
  reconciled into Project Manager records and grant no gate: the
  responsible human deferred the R8-H0 reconciliation (`PMD-20260925-001`),
  and the rest remains an open responsible-human question.
- Prefer `./be`; do not bypass the checked launchers or exact
  accepted-revision controls with ad hoc build inputs.

## Commands (from the checked-out branch; the Project Manager runs none)

```sh
npm ci
./be help
./be status
./be model-check
./be check
./be docs-check
./be evaluate
./tests/r8/run-make.sh r8-check   # R8 line; the component records R8 H1-H4 dropped
```

Milestone lines document their own checks, for example `make -C mvp check`,
`./mvp/mvp evaluate`, or `make -C bringup/k3-bN check`.

## Automation (`PMD-20261127-001`)

Never. This is the responsible human's own working repository: the Project
Manager starts no session and pushes nothing here (`scripts/owner-auto.sh`
refuses it), and observes it by lock-free status only. Its requests are
picked up when one of its own sessions checks tasking; for a launcher
session the human wants, the Project Manager gives the exact
`owner-session.sh` launch command.

Observed state: `../../COMPONENTS.md` (parent registry). Open requests:
`../outbox/component-requests.md`, or `check Project Manager tasking` in the
component.
