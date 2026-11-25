# Provenance package publication by responsible-human decision

- **Record ID:** `PMD-20261125-002`
- **Created:** 2026-11-25
- **Status:** recorded
- **Supersedes:** `PMD-20261012-002`, only its open question about the
  handling of the two already-public provenance-review packages
- **Superseded by:** None

## Scope

Record the responsible human's decision for `PRV-20260828-001` and
`PRV-20260901-001` already in public `origin`, and for future packages
in `beryllium-project/provenance-review` only.

Maintained inspection on `l1` at 2026-11-25T04:47:59Z reported `main`
at `5b2ef38b99a63be378a54de5dd958816d3e746de` with an uncommitted
owner edit to `HANDOFF.md`. The owner subsequently committed the handling
note at `b249346962523a8b7df702039fb1254664ccfde1`; the checkout was
then clean, three commits ahead and zero behind last-fetched `origin/main`
`5238a9034cec92050d4c28beb3c053ecc58cbf5e`. The live public audit
passed (189 items); the inventory and both addenda are local and unpushed.

## Inputs

- The responsible human said on 2026-11-25 at 04:47Z:
  > Decision for PRV-20260828-001 and PRV-20260901-001: already published = keep public as is; future packages = may be published, each push gated with my confirmation. Record it and raise the provenance-review owner request to align its rules.
- `component://provenance-review/HANDOFF.md`, inventory checkpoint
  `535a591189bee5ca59dea4e582d3aebd9e0b1514` and committed addendum
  `5b2ef38b99a63be378a54de5dd958816d3e746de`, followed by the owner's
  handling note `b249346962523a8b7df702039fb1254664ccfde1`. The completed
  `PMD-20261125-001` inventory was bound to `5238a90`; the owner reported
  passing contract, render, and diff checks. The two packages were already
  publicly reachable while their publication and licensing checklists
  remained blocked. The owner reported items privately; those details are
  not copied here.
- `PMD-20261108-001` (publication gate). `PMD-20261116-002` covers
  threat-modeler only and is unchanged.

## Disposition

1. **Keep the two already-public packages public as they are.** This calls
   for no package edit, relabelling, removal, history change, or visibility
   change. It covers the packages as already published, not the unpushed
   inventory return or any unpublished material.
2. **Future provenance-review packages may be published.** Every public
   push must pass the publication gate and receive the responsible human's
   explicit same-turn confirmation for that push. A package's `Distribution`
   classification does not determine remote visibility or grant permission
   to push. Private-by-default intake and the existing promotion, evidence
   clearance, licensing, and redistribution checks remain in force. A push
   changes no classification and does not satisfy those checks.
3. **Raise `PMR-162` for owner alignment.** This is a separate, local
   rules-and-tests request. It does not repeat the inventory, the verified
   `PMR-144` gate adoption, or the verified `PMR-122` profile pins, and it
   does not include `PMR-066` startup tasking.

## What this record does not decide

This record preserves the human's policy decision; it is not a
`HUMAN-PROMOTION-NNN` record and authorizes no specific push or new
publication. It clears no evidence dependency, licensing, or
redistribution decision, changes no historical checklist, and grants no
acceptance, sign-off, release, formal verification, or hardware validation.
It gives no decision for another repository.

## Follow-up

- The Project Manager commits the request and regenerates tasking in the
  151st turn (`PMD-20261125-003`). Once provenance-review is
  clean and the earlier session has exited, the human starts `PMR-162`
  using the direct command in `../../outbox/OWNER-RUNBOOK.md`,
  "P2 PMR-162: Align provenance publication rules". No push is part of
  that request.

## Provenance

- Written by the Project Manager from the responsible-human statement,
  bounded owner return, and maintained read-only state and gate checks.
