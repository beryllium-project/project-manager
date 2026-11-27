# cheri-hypervisor-research

- **Workspace entry:** `../cheri-hypervisor-research` (tracked symlink to
  `../agentic-os-research/cheri-hypervisor-research`); the Project Manager
  maintains the parent symlink object.
- **Remotes:** `origin` is the private
  `agentic-os-research/cheri-hypervisor-research` (`PMD-20260914-003`);
  `legacy-backup` and `msft-inactive` are inactive reference remotes for the
  former private backup and Microsoft-origin homes. Publication is blocked
  on the responsible human's disclosure decision, and any visibility change
  also waits for the publication gate's `audit` of every ref
  (`PMD-20261108-001`).
- **Ownership:** private research survey (XRV), owner-maintained. The
  Project Manager writes here only to carry class-3 Project Manager-role
  wording under
  `../records/decisions/PMD-20260904-003-standing-carry-authority.md`;
  source intake is request-only, because `review-log.md` requires
  owner-created review records and inbox notes.
- **Agent:** none; ordinary owner sessions follow
  `.github/copilot-instructions.md`, which reads `workspace://SOT.md` and
  maps `check Project Manager tasking` to the fail-closed resolver.
- **Local instructions to read first:** `.github/copilot-instructions.md`,
  `HANDOFF.md`, `COLLAB.md`, `review-log.md`
- **Owner return:** `HANDOFF.md`, section `Project Manager return`. No
  outbound queue; workbook pointers reach it as triage requests.

## Role and boundaries

Private CHERI-first hypervisor survey. It separates incoming material,
reviewed material, and durable provenance through `review-inbox/`,
`review-done/`, and `review-log.md`. Root `COLLAB.md` separately records
completed downstream consumption; it is not source intake. Reviewed
non-CHERI comparisons include Supervisor Domain Isolation / SmMTT.

- Keep the focus CHERI-first and label non-CHERI systems as comparisons;
  keep established results, architectural inference, and proposed future
  work visibly distinct.
- Preserve the stable review IDs, status values, provenance history, and
  deletion rules in `review-log.md`. Historical IDs `REV-20260904-001..009`
  stay reserved; their pointers are materialized as
  `REV-20260914-001..009`, a reconciliation, not reuse.
- Guest agents follow the exact append-only budget in `COLLAB.md`; only the
  XRV owner integrates a `collab/*` branch. The Project Manager never
  allocates or changes review IDs, integrates guest branches, or edits
  research.
- Update `HANDOFF.md` before every push and include that update in the
  pushed change set.

## Commands (from `../cheri-hypervisor-research`; the Project Manager runs none)

```sh
python -m mkdocs build --strict           # wiki build (Python 3.14, requirements-wiki.txt)
python -m unittest discover -s tests      # repository tests
git diff --check
```

No research-system build or lint toolchain is configured; research content
is checked by owner review.

## Automation (`PMD-20261127-001`)

When no session is open here, the Project Manager starts unattended owner
sessions with `scripts/owner-auto.sh run`, verifies each result, and backs
up the checked-out branch to the private `origin` with
`scripts/owner-auto.sh push`. Uncommitted owner changes in the worktree are
left alone unless a selected request is about them.

Observed state: `../../COMPONENTS.md` (parent registry). Open requests:
`../outbox/component-requests.md`, or `check Project Manager tasking` in the
component.
