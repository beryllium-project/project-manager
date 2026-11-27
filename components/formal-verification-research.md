# formal-verification-research

- **Workspace entry:** `../formal-verification-research/` (ignored direct
  checkout)
- **Remote:** `origin` is the private
  `beryllium-project/formal-verification-research`; the placement is
  retained for now (`PMD-20260915-001`).
- **Ownership:** owner-maintained research repository; guests follow
  `COLLAB.md`. The Project Manager writes here only to carry requests under
  `../records/decisions/PMD-20260904-003-standing-carry-authority.md`
  (class 2: metadata-only entries in `sources/bibliography.md`; class 3:
  Project Manager-role wording in `COLLAB.md` and `HANDOFF.md`), committing
  inside this repository. Research content and `collab/*` integration stay
  owner-only.
- **Agent:** none; ordinary owner sessions follow
  `.github/copilot-instructions.md`, which maps `check Project Manager
  tasking` to the fail-closed resolver.
- **Local instructions to read first:** `.github/copilot-instructions.md`,
  `COLLAB.md`, `HANDOFF.md`
- **Owner return:** `HANDOFF.md`, section `Project Manager return`. No
  outbound queue; workbook pointers reach it as triage requests.

## Role and boundaries

Owner-maintained Markdown research on verified systems, proof tooling, and
verification strategy for Beryllium. `notes/` holds one subject study per
file, `comparison/` synthesizes them, `sources/bibliography.md` records
primary sources, and `workstreams/` holds longer investigations. The
`workstreams/beryllium/` material consumes a read-only Helium reference and
produces verification strategy for Beryllium; it does not change Helium or
claim that Helium is formally verified.

- Cross-project consumption follows `COLLAB.md`: unless acting as the
  owner, a guest writes only its narrowly defined local `collab/*` branch
  and its own ledger section, never research, handoff, scratch,
  reference-clone, or another agent's ledger content, and never pushes. Only
  the owner integrates guest branches.
- Non-obvious factual claims carry inline citations to primary papers,
  repositories, specifications, or vendor documentation. Vendor claims stay
  visually distinct from independently checked facts; disagreement and
  uncertainty are stated explicitly.
- Downloaded PDFs stay out of Git; stable URLs and DOI metadata go in
  `sources/bibliography.md`.
- `COLLAB.md` keeps the heading "Parent Project Manager housekeeping
  budget", which now means the standing carry authority: the Project
  Manager never integrates `collab/*` branches, edits research, or runs the
  owner's ledger-integration Git commands.
- Class-2 pointers go only in the `sources/bibliography.md` section "Routed
  pointers awaiting owner triage", in the file's own entry format, never
  among the owner's curated topic sections; the owner moves, annotates, or
  removes them (`PMD-20260904-004`). A carried pointer admits or validates
  no source.

## Commands (from `../formal-verification-research/`; the Project Manager runs none)

```sh
git diff --check
bash tests/check-publication-gate.sh   # contract test for its Publication gate section
```

There is no build or lint command; research content is checked by the
owner's editorial review.

## Automation (`PMD-20261127-001`)

When no session is open here, the Project Manager starts unattended owner
sessions with `scripts/owner-auto.sh run`, verifies each result, and backs
up the checked-out branch to the private `origin` with
`scripts/owner-auto.sh push`.

Observed state: `../../COMPONENTS.md` (parent registry). Open requests:
`../outbox/component-requests.md`, or `check Project Manager tasking` in the
component.
