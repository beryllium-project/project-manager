# Review public provenance packages before deciding their handling

- **Record ID:** `PMD-20261125-001`
- **Created:** 2026-11-25
- **Status:** recorded
- **Supersedes:** None
- **Superseded by:** None

## Scope

Inventory the two existing review packages in the public
`beryllium-project/provenance-review` repository before deciding their
handling. When recorded, provenance-review's clean `main` and local
`origin/main` both pointed to owner return
`5238a9034cec92050d4c28beb3c053ecc58cbf5e`; the
read-only live publication audit passed (189 items). The audit checks the
denylist, not the packages' evidence, licensing, or publication clearance.

## Inputs

- The responsible human reported `"both returns are in HANDOFF.md at
  5238a90"` on 2026-11-25 UTC and selected `review_first`: "Review first
  (recommended): have the owner inventory what is public and what needs
  clearance; no push or visibility change".
- `component://provenance-review/HANDOFF.md` at
  `5238a9034cec92050d4c28beb3c053ecc58cbf5e` records completed
  `PMR-144` (publication gate) and `PMR-122` (profile pins), and refers
  two unchanged packages for a separate human decision:
  `PRV-20260828-001` and `PRV-20260901-001`. Each package's
  `publication-checklist.md` still records `Distribution: private`,
  blocked publication and licensing, and no promotion record. The
  checklists identify uncleared dependencies; that is not proof that the
  underlying source material itself was published.
- `PMD-20261012-002` keeps the repository public but leaves package
  handling open; `PMD-20261116-002` addresses threat-modeler only.

## Disposition

The provenance-review owner inventories only the two packages against
`5238a90`. Report what is already publicly reachable, what the packages
only reference, which dependencies still need clearance, and whether
anything warrants immediate human consideration of containment. Use only
that public repository and its package metadata. Use paths and evidence
IDs; do not reproduce uncleared content or access non-public source
material. Retain uncertainty where the public evidence does not resolve
a question. If the owner identifies a concrete disclosure, stop and
notify the human privately without reproducing it. Leave only a
non-sensitive local return in the component handoff; leave the
packages, rules, history, and repository visibility unchanged.

## What this record does not decide

This record authorizes only the bounded inventory. It does not decide whether
the two packages should remain public, how future packages are handled, or
whether licensing, redistribution, promotion, or publication is allowed.
It grants no acceptance, sign-off, release, formal verification, hardware
validation, containment, push, or visibility change. `PMR-066` (startup
tasking) is separate.

## Follow-up

- **Completed:** `component://provenance-review/HANDOFF.md` records the
  inventory at `535a591189bee5ca59dea4e582d3aebd9e0b1514`, with local
  addenda `5b2ef38b99a63be378a54de5dd958816d3e746de` and
  `b249346962523a8b7df702039fb1254664ccfde1`. The inventory followed direct
  human instruction and had no request ID. The separate handling decision is
  `PMD-20261125-002`; owner rule alignment is `PMR-162`. No repeat inventory.

## Provenance

- Written by the Project Manager from the responsible-human selection,
  the owner's return, package checklist metadata, and maintained
  read-only inspection.
