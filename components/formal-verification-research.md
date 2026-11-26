# formal-verification-research

- **Workspace entry:** `../formal-verification-research/` (ignored direct
  checkout)
- **Ownership:** owner-maintained research repository; guests follow
  `COLLAB.md`; the Project Manager writes here only to carry requests under
  the standing carry authority `../records/decisions/PMD-20260904-003-standing-carry-authority.md` (class 2: metadata-only entries in
  `sources/bibliography.md`; class 3: Project Manager-role wording in
  `COLLAB.md` and `HANDOFF.md`), committing inside this repository; research
  content and `collab/*` integration stay owner-only
- **Agent:** none
- **Local instructions to read first:** `.github/copilot-instructions.md`,
  `COLLAB.md`, `HANDOFF.md`
- **Observed state:** clean canonical direct checkout on `main` at
  handoff-only successor `388690d`, synchronized 0/0 with reachable
  `origin/main`. Research refresh `62cc207` and owner-control commit `9109345`
  update the maintained survey, triage all seven routed pointers, reconcile
  current topology, and adopt the exact fail-closed tasking resolver. The
  component handoff reports 48 changed/new URL checks, no unmerged
  `collab/*`, and no sibling write. `PMR-014`, `PMR-037`, `PMR-041`, and
  `PMR-069` are closed from that durable evidence. `PMD-20260914-003` keeps
  the component independent and mixed for now; `PMD-20260915-001` retains
  the current `beryllium-project` placement. Re-observed unchanged on `l1`
  on 2026-10-25 (`PMD-20261025-001`). Open P4 `PMR-153` (2026-11-10) adds fourteen more workbook pointers; it and `PMR-136` were blocked on `PMR-163` from 2026-11-25 until it closed on 2026-11-26. Open P4 `PMR-136` (2026-10-25) asks
  the owner, in a human-started session, to triage workbook pointers
  PMQ-049 (MILS component integration), PMQ-066 (TF-RMM CBMC application
  note), and PMQ-067 (Keystone secure-boot patch and bootrom measurement);
  TF-RMM and Keystone are already indexed at repository level, so the
  owner decides whether the last two are already represented

## Role

Owner-maintained Markdown research on verified systems, proof tooling, and
verification strategy for Beryllium. `notes/` contains one subject study per
file, `comparison/` synthesizes them, `sources/bibliography.md` records
primary sources, and `workstreams/` holds longer investigations. The
`workstreams/beryllium/` material consumes a read-only Helium reference and
produces verification strategy for Beryllium; it does not change Helium or
claim that Helium is formally verified.

## Boundaries and conventions

- Cross-project consumption is governed by `COLLAB.md`. Unless explicitly
  acting as the repository owner, the research is read-only except for the
  narrowly defined local `collab/*` branch and the guest agent's own ledger
  section. Only the owner integrates guest branches; guests must not push.
- One subject study per Markdown file under `notes/`; workstream directories
  for sustained inquiry; `comparison/` for synthesis.
- Non-obvious factual claims carry inline citations to primary papers,
  repositories, specifications, or vendor documentation. Vendor claims stay
  visually distinct from independently checked facts; disagreement and
  uncertainty are stated explicitly.
- Downloaded PDFs stay out of Git; stable URLs and DOI metadata go in
  `sources/bibliography.md`.
- Guest agents must not edit research, handoff, scratch, reference-clone, or
  another agent's ledger content.
- `COLLAB.md` at `8b91ebd` offered a "designated parent Project Manager" a
  housekeeping budget that included integrating compliant `collab/*` branches
  and committing coordination metadata inside this repository. At `ccb48f6`
  (carried `PMR-012`, 2026-09-04) `COLLAB.md` and `HANDOFF.md` describe the
  narrower standing carry authority
  `../records/decisions/PMD-20260904-003-standing-carry-authority.md`
  instead: the Project Manager never integrates `collab/*` branches or edits
  research, and it commits here only for carried class-2 and class-3
  requests. The heading "Parent Project Manager housekeeping budget" was kept
  because the owner-only `.github/copilot-instructions.md` and `README.md`
  refer to it; those two files described the old budget until `e5740de`
  (the owner's commit of 2026-09-06 through the human-run
  `../scripts/owner-actions.sh --apply-edits`, `PMR-014` wording half), which
  aligned the agent-instruction bullet and both `README.md` "Workspace
  relationship" sentences with the standing carry authority.
  At `8246147` (carried `PMR-017`, 2026-09-05) the "Ledger integration
  procedure" attributes the `git switch main` / `git branch --no-merged`
  block to the research owner alone; the Project Manager runs none of those
  commands and only reports what its read-only inspection observes.
- `bash ./scripts/inspect-components.sh refs formal-verification-research`
  (read-only, 2026-09-05T05:15Z, at `8246147`) listed two local `collab/*`
  branches, `collab/helium-te-fv-gpt56sol-20260811-pathfinder` (`14f06d5`)
  and `collab/helium-te-fv-gpt56sol-20260812-trap-effect` (`ff67d02`), both
  merged into `main` (no unmerged `collab/*` branch), consistent with the
  owner-status table's two integrated guest logs; `origin/main` is stale at
  `8b91ebd`. Re-run 2026-09-06T08:42Z: the same two merged `collab/*`
  branches; `main` now tracks the new `backup/main` at `8246147` (0/0), and
  `origin/main` is still the stale `8b91ebd`.
- Those branch and remote statements are pre-relocation observations. The
  restored checkout observed on 2026-09-14 contains only local `main`, has no
  local `collab/*` branches, and tracks `origin/main` at `e5740de`; `origin`
  now denotes the reachable `beryllium-project` backup repository; owner
  refresh `388690d` completed that reconciliation and closed `PMR-037`.
- Class-2 pointers carried by the Project Manager live in the
  `sources/bibliography.md` section "Routed pointers awaiting owner triage",
  in the file's own entry format, never interleaved with the owner's curated
  topic sections; the owner moves, annotates, or removes them
  (`PMD-20260904-004`). Five were recorded at `ccb48f6` (`PMR-008`), a sixth
  at `c55065c` (`PMR-035` / `PML-0022`), and a seventh at `784be93`
  (`PMR-042` / `PML-0024`). The heading and `PMQ-021` author format were
  normalized in the same `784be93` carry; synchronized owner refresh
  `388690d` completed the owner-maintained remote/handoff wording and closed
  `PMR-037`.

## Commands

No configured build, test, or lint toolchain. Validation is editorial review
by the owner.

## What the Project Manager may request

`PMR-149` (P4, `PMD-20261108-001`): adopt the project-wide publication gate:
a `Publication gate` instruction section, the trigger phrase `check
publication gate`, the gate command among the allowed commands, and a
contract test, returned without pushing. Housekeeping when next working
here.

Owner reconciliation of the owner-status table and `HANDOFF.md` after guest
integrations; the backup decision is made (`PMR-001` closed 2026-09-06: the
owner created the private `beryllium-project/formal-verification-research`
backup and pushed through the human-run
`../scripts/owner-actions.sh --fvr-backup`; after relocation the restored
clone uses that repository as `origin` and tracks `origin/main` (`PMR-037`
closed at `388690d`);
triage of the five original routed pointers (`PMR-014`) and the two later
pointers (`PMR-041`) is complete at `388690d`; the alignment of the
owner-only `.github/copilot-instructions.md` bullet and `README.md` sentences
with the carried `COLLAB.md` wording was applied by the owner at `e5740de` on
2026-09-06 and pushed to `backup`). `PMR-012` and `PMR-008` were carried by the
Project Manager itself on 2026-09-04 (`ccb48f6`) and `PMR-017` on 2026-09-05
(`8246147`). `PMR-035` carried the metadata-only `PMQ-021` pointer at
`c55065c`; `PMR-042` / `PML-0024` carried `PMQ-023` at `784be93`. Neither
admits or validates a source. `PMR-069` is closed by owner-control commit
`9109345` and synchronized handoff-only successor `388690d`; the exact
fail-closed resolver is active without changing a research or bibliography
disposition.
