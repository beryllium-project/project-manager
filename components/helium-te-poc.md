# helium-te-poc

- **Workspace entry:** `../helium-te-poc/` (ignored canonical direct checkout)
- **Remotes:** the private `origin` holds the checked-out `for-review` line.
  `public` is `beryllium-project/helium-te-poc`, which the responsible human
  keeps public (`PMD-20261012-002`), so any push there publishes; that
  decision approves no release.
- **Ownership:** agent-owned Helium line. The Project Manager reads it for
  coordination and writes nothing here: it is carry-ineligible under
  `../records/decisions/PMD-20260904-003-standing-carry-authority.md`, so
  every change is a `PMR-NNN` request for an owner session.
- **Agent:** none user-invocable; maintained skill `helium-documentation`.
- **Local instructions to read first:** `.github/copilot-instructions.md`,
  `HANDOFF.md`, `LLM_POLICY_ALIGNMENT.md` (before publication work)
- **Owner return:** `HANDOFF.md`, section `Project Manager return`. No
  outbound queue.

## Role and assurance boundary

Standalone fixed RV64 Type Enforcement (TE) security-monitor experiment
(OpenSBI M-mode, a Helium HS-mode monitor, and writer and reader VS subjects
across a fenced G-stage root switch) and the bounded-verification pathfinder
for Beryllium.

Helium is a review-and-test proof of concept and is not formally verified or
hardware validated. Selected Helium C properties may be described as
machine-checked by CBMC, through Tier 8, only within their stated source,
property, and tool boundary. The component states that the responsible human selected Tier 8 as
the endpoint of Helium's formal-verification experimentation and that the
approved Tier 8 refs stay frozen. Its statements, including what stays
outside the proof boundary, are recorded without review in
`../records/assurance/helium-te-fv-pathfinder.md`.

## Boundaries and conventions

- Read `HANDOFF.md` before maintenance and preserve the frozen refs and
  history it identifies. Checkout, ref, tag, and publication decisions are
  the responsible human's and the Helium owner's; a remote-tracking ref or
  tag is not publication evidence or gate review.
- Fixed scope: one hart, two sequential synthetic VS subjects, six memory
  resources, two G-stage roots, one memory class, `open/read/write/execute`,
  and one linked policy, `src/policy/te.c`; anything wider (SMP, interrupts,
  DMA/IOMMU, devices, runtime policy loading, relabeling) needs explicit
  review.
- Project name Helium; identifiers `he_` / `HE_`; restricted GNU C with a
  small explicit assembly/CSR boundary. The Makefile owns the validated
  build graph; generated HTML and SVG come only from `./he docs-check`;
  `./he evaluate` rejects linked worktrees (one canonical checkout).
- Exact H6 source review and the human-created H7 gate-only commit are
  separate gates; a validated candidate, approved predecessor branch, or
  inherited gate does not approve a successor tier. Automation must not
  edit `publication-gate.conf` to grant approval, add a human
  `Signed-off-by`, claim responsible-human review, add a remote, or push
  publicly; the responsible human performs publication manually.

## Commands (from `../helium-te-poc/`; the Project Manager runs none)

```sh
npm ci                 # locked documentation dependencies
./he help              # full subcommand list
./he build             # build the fixed TE image
./he demo              # two-subject demonstration
./he test              # host, QEMU, target-assurance, and report tests
./he check             # complete local validation
./he docs-check        # regenerate and validate documentation
./he evaluate          # rootless independent evaluation
./he evidence-check COMMIT [BUNDLE]   # verify a bundle against an exact clean commit
./he docs-preview      # serve generated HTML
./he publication-check # check the responsible-human public release gate
make toolcheck         # lightweight tools/syntax/policy/host-fixture gate
```

## Automation (`PMD-20261127-001`)

When no session is open here, the Project Manager starts unattended owner
sessions with `scripts/owner-auto.sh run`, on the checked-out private
`for-review` line only, verifies each result, and backs that line up to the
private `origin` with `scripts/owner-auto.sh push`. Helium's handoff admits
exactly that push as its one standing exception, on the responsible human's
`always back up both` (`PMD-20261127-004`), and only while `origin` is
private. The Project Manager never pushes to the `public` remote, and no
automation changes a remote, pushes another branch or a tag, or forces.

Observed state: `../../COMPONENTS.md` (parent registry). Open requests:
`../outbox/component-requests.md`, or `check Project Manager tasking` in the
component.
