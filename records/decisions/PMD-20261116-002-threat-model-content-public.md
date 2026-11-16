# threat-model content public by responsible-human decision

- **Record ID:** `PMD-20261116-002`
- **Created:** 2026-11-16
- **Status:** recorded
- **Supersedes:** `PMD-20261012-002`, only its open question whether
  private-intended content already in `beryllium-project/threat-modeler`
  should stay there
- **Superseded by:** None

## Scope

Record the responsible human's decision on `PMR-159`: how the
threat-modeler component's content labelled `private` relates to its
public `origin`, both for content already published and for future
engagements. This touches only Project Manager artifacts and the Project
Manager-owned parent-root `COMPONENTS.md`; no component is written.

Observed when recorded (maintained read-only inspection on `l1`,
2026-11-16T21:15Z): threat-modeler is clean on `main` at addendum commit
`819f3515e705a09877bff4f994980379f5eea481`, 1 ahead of public
`origin/main` `d51833db0acf010e3400d3d3883fbe810a5f1a13`. Its packages
`models/TM-20260901-001-helium-te-poc/`,
`models/TM-20260904-001-helium-te-poc-fable51/`, and
`models/TM-20260911-001-helium-te-poc-astra/` record `Distribution:
private`, and `THREAT-MODEL-RUN-COMPARISON-20260906.md` records
`Handling: private`; all four are in the public `origin/main` history.

## Inputs

- Responsible-human statement on 2026-11-16 at about 21:15Z (13:15 at
  UTC-8), exactly: `"ok to make all threat model stuff public. push all"`,
  answering the Project Manager's `PMR-159` question, which asked for one
  choice for content already published (keep public as is, stop carrying
  it in the public tree, or contain it) and one for future engagements
  (keep publishing packages, keep them off the public remote, or make the
  repository private).
- `component://threat-modeler/HANDOFF.md` "PMR-142 addendum: remaining
  decisions" at `819f3515e705a09877bff4f994980379f5eea481` (proposed
  requests A and B, recorded as `PMR-159` and `PMR-160`).
- `PMD-20261012-002` (threat-modeler kept public; the fate of
  private-intended content already there left undecided) and
  `PMD-20261108-001` (every public push passes the publication gate).

## Disposition

1. **Content already published stays public as it is.** The three
   threat-model packages and the run comparison remain in the public
   `origin`; no removal, visibility change, history rewrite, or cache purge
   follows.
2. **Future packages may be published.** Threat-model packages may be
   pushed to the public `origin`, each push still passing the gate and
   needing the responsible human's same-turn confirmation. A package's
   `Distribution: private` and the comparison's `Handling: private` then
   record approval state rather than confidentiality; the owner rewords
   its rules and intake accordingly under `PMR-159`. Evidence
   `Sensitivity` and `Redistribution` labels keep their meaning. This
   record is the responsible human's coordination-level decision; it is
   not a component `HUMAN-PROMOTION-NNN` record and edits no distribution
   field, and how the component records it under its own promotion rules
   is part of `PMR-159`.
3. `PMR-159` stays open as the owner's alignment work, now unblocked; the
   Project Manager lowers the owner-proposed P1 to P2 because no exposure
   decision remains. `PMR-160` (superseding delivery records in the
   paused package) is unblocked.
4. Every push still passes the publication gate, needs the responsible
   human's same-turn confirmation, and remains the human's action for this
   component; the Project Manager pushes no component.
5. The Project Manager reads `"push all"` as this turn's Project Manager
   and parent pushes, as in the 126th turn, because it pushes no
   component; if a threat-modeler push of `819f351` was also meant, that
   push stays the responsible human's. `"push all"` came without a
   Project Manager offer in the preceding message; earlier turns have
   repeatedly stated that the Project Manager push publishes
   (`PMD-20261012-001` disposition 3), and it passes the gate first.

## What this record does not decide

This record is coordination evidence. It does not grant acceptance, approval,
sign-off, licensing, publication, release, formal verification, or hardware
validation beyond the responsible human's own statement recorded above. It
decides no redistribution or licensing of any cited evidence source. The
evidence-ledger entries marked `Redistribution: not-approved` are the
project's own component, coordination, and intake evidence, whose
publication stays with each owning component's own decision (for example
the deferred analysis-workbook publication decision); external sources
stay `unknown`. It
does not resume the paused run, accept any risk, change any finding, or
push, change visibility, or write the component. Every other
responsible-human gate remains as recorded.

## Follow-up

- When the responsible human chooses, one human-started threat-modeler
  session carries `PMR-159` and `PMR-160` with the command in
  `outbox/OWNER-RUNBOOK.md` "P2 PMR-159 and P3 PMR-160: threat-modeler
  public-content alignment".

## Provenance

- Written by the `project-manager` agent from the responsible-human
  statement and the maintained read-only inspection above.
