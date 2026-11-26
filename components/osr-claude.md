# osr-claude

- **Workspace entry:** `../osr-claude/` (ignored direct checkout)
- **Ownership:** agent-owned research archive; ask the
  user before any modification. Carry-eligible in principle under the standing
  carry authority `../records/decisions/PMD-20260904-003-standing-carry-authority.md`, but the Project Manager asks the user first per
  this convention and never touches `sources/restricted-microsoft/`
- **Agent:** reusable Copilot skill
  `.github/skills/os-security-research/`
- **Local instructions to read first:** `.github/copilot-instructions.md`,
  `HANDOFF.md`
- **Observed state:** on `l1` at 2026-10-25T22:38Z (`PMD-20261025-001`),
  clean `main` at `a6cd0def` ("handoff: record push and pending
  analysis-workbook review"), synchronized with private active
  `origin/main`. The handoff records 2026-10-23 work pushed on the
  responsible human's `push`: a hypervisors-on-Supervisor-Domains survey, a
  Be-MPT direction proposal for Beryllium planning (a proposal only;
  Beryllium was read, not changed), a 243-file
  `sources/riscv-smmtt/hypervisors/` collection with its own manifest, and
  related index edits, with owner validation passing and no publication. It
  lists the analysis-workbook review of the proposal as pending; workbook
  session `AWB-20261023-001` records that review component-side. Pointer
  triage `PMR-107`, `PMR-137`, `PMR-154` (2026-11-10, twenty-six more), and `PMR-164` (2026-11-26, fifteen more: the Supervisor Domains v0.9 Frozen release, the RISC-V milestone policy, and thirteen Linux kernel vulnerability and integrity pointers) (P3, ask-first) are open; `PMR-137` and `PMR-154` were blocked on `PMR-163` from 2026-11-25 until it closed on 2026-11-26. Earlier: clean
  `main` at `86645d4`, synchronized with private active `origin/main`;
  owner return records independently authorized executable-backlog
  integration with maintained checks passing and no restricted access. Clean root snapshot `58f8023` remains the reviewed
  non-restricted base, while inactive `legacy-personal/main` preserves old
  private history at `e275544`. `PMR-044` and `PMR-027` are closed;
  `PMR-052` remains unstarted and blocked on the cap-talk archive response;
  its stated `PMR-044` prerequisite is already satisfied at verified return
  `49fbfd6`

## Role

Operating-system security research archive: surveys on MAC labels on
capabilities and on RISC-V Supervisor Domains / SmMTT, preserved primary
sources, grep-friendly text extractions, acquisition manifests, generated
standalone HTML, and a reusable research skill.

## Boundaries and conventions

- Markdown is the maintained source; matching standalone HTML is generated with
  `tools/md-to-html.sh`. Never hand-edit generated HTML.
- Keep tracked references repository-relative; the repository is used on
  multiple machines.
- Fetched papers get descriptive names with `.txt` extractions beside PDFs;
  each source batch is recorded in `sources/README.md` or the collection's
  `MANIFEST.md`.
- `sources/restricted-microsoft/` is quarantined licensed material. Never copy
  it into parent artifacts, other components, or any public distribution. The
  Project Manager and its auditor never open it.
- Flag files above GitHub's 100 MB limit instead of committing them.

## Commands (run by the human or the component's owner, from `../osr-claude/`)

```sh
tools/md-to-html.sh --check   # verify registered Markdown/HTML pairs
tools/md-to-html.sh           # regenerate registered HTML
```

## What the Project Manager may request

`PMR-150` (P4, `PMD-20261108-001`): adopt the project-wide publication gate:
a `Publication gate` instruction section, the trigger phrase `check
publication gate`, the gate command among the allowed commands, and a
contract test, returned without pushing. Ask the responsible human first;
never access the restricted subtree.

Pointer triage `PMR-107`, `PMR-137`, `PMR-154`, and `PMR-164` (P3,
ask-first): fifty-eight workbook pointers for one owner session, decided
under the owner's public-source and redistribution rules, with no
restricted access and no execution of any proof-of-concept, exploit, or
tool.

Removal of stale handoff statements (`PMR-002`, closed 2026-09-06: the owner
applied the exact two-line replacement the Project Manager had recorded,
through the human-run `../scripts/owner-actions.sh --apply-edits`, whose y/N
prompt was this component's ask-first convention, committing `e275544` and
pushing it to the personal-account `origin`; `HANDOFF.md` "Infrastructure
facts" now states the SSH remote and the applied `mktemp` fix);
registration of routed sources under the owner's rules; backup decisions (the
remote is a personal account rather than the organization).

The active private identity is
`agentic-os-research/os-security-research` (`PMD-20260914-003`, `PMR-044`,
closed at owner return `49fbfd6`).
Owner integration `86645d4` adds the independently authorized public-source
security backlog described in `HANDOFF.md`; it is synchronized to the private
origin, grants no publication or assurance gate, and does not execute or
close `PMR-052`.
The bounded local D0 inventory is recorded in `PMD-20260914-004`;
the guided owner inventory is closed by `PMD-20260915-001` / `PMR-049`.
The organization rename is complete (`PMD-20260915-003`) and local checkout
reconciliation `PMR-027` is closed at `e275544`.
The separate private quarantine target is the responsible human's personal
`os-security-restricted-sources` repository with clean new history and manual
human transfer.
The verified private successor uses root snapshot `58f8023`, whose reachable history
excludes `sources/restricted-microsoft/`; the complete old private repository
remains an inactive historical reference at `legacy-personal/main`. The
successor is `origin`; no symlink changed. The active owner workflow is
tool-neutral and Copilot-capable. The old repository stays private;
quarantined licensed resources move only through a responsible-human-approved
plan into a separate private repository visible only to the responsible
human. The Project Manager never opens or copies the restricted subtree.
The quarantine exists empty with clean history; no restricted file was copied
during `PMR-044`. `PMR-070` asks the owner context to implement the exact tasking
resolver mapping and no-fallback rule; ask the responsible human before that
OS-security write. `PMR-052` is blocked while the responsible human waits for
the cap-talk archive owners' response. Ask-first `PMR-116` separately adds
the SHA-bound `workspace://SOT.md` startup/status anchor and may be selected
with PMR-070; neither request permits restricted access or research,
quarantine, remote, visibility, publication, or PMR-052 changes.
