# osr-claude

- **Workspace entry:** `../osr-claude/` (ignored direct checkout)
- **Remotes:** `origin` is the private
  `agentic-os-research/os-security-research` (`PMD-20260914-003`), whose
  history excludes `sources/restricted-microsoft/`; `legacy-personal` is the
  inactive reference to the old private history. Quarantined licensed
  material moves only through a responsible-human-approved plan into the
  responsible human's separate private `os-security-restricted-sources`
  repository, by manual human transfer.
- **Ownership:** agent-owned research archive, ask-first. The responsible
  human's yes of 2026-11-27 covers Project Manager-run owner sessions and
  the backups of their results (`PMD-20261127-003`). Carry-eligible in
  principle under
  `../records/decisions/PMD-20260904-003-standing-carry-authority.md`, but
  for its own carries the Project Manager still asks first, and it never
  touches `sources/restricted-microsoft/`.
- **Agent:** reusable Copilot skill `.github/skills/os-security-research/`;
  the owner workflow is tool-neutral and Copilot-capable. Its instructions
  read `workspace://SOT.md` first and map `check Project Manager tasking`
  to the fail-closed resolver.
- **Local instructions to read first:** `.github/copilot-instructions.md`,
  `HANDOFF.md`
- **Owner return:** `HANDOFF.md`, section `Project Manager return`. No
  outbound queue; workbook pointers reach it as triage requests decided
  under its own public-source and redistribution rules.

## Role and boundaries

Operating-system security research archive: surveys on MAC labels on
capabilities and on RISC-V Supervisor Domains / SmMTT, preserved primary
sources, grep-friendly text extractions, acquisition manifests, generated
standalone HTML, and a reusable research skill.

- Markdown is the maintained source; matching standalone HTML is generated
  with `tools/md-to-html.sh`. Never hand-edit generated HTML.
- Keep tracked references repository-relative; the repository is used on
  multiple machines.
- Fetched papers get descriptive names with `.txt` extractions beside PDFs;
  each source batch is recorded in `sources/README.md` or the collection's
  `MANIFEST.md`.
- `sources/restricted-microsoft/` is quarantined licensed material. Never
  copy it into parent artifacts, other components, or any public
  distribution. The Project Manager and its auditor never open it.
- Flag files above GitHub's 100 MB limit instead of committing them.

## Commands (from `../osr-claude/`; the Project Manager runs none)

```sh
tools/md-to-html.sh --check          # verify registered Markdown/HTML pairs
tools/md-to-html.sh                  # regenerate registered HTML
bash tools/check-agent-contract.sh   # contract test for its tasking and Publication gate sections and the skill's startup section
git diff --check
```

## Automation (`PMD-20261127-001`)

The responsible human said yes on 2026-11-27 to Project Manager-run
sessions here and to private backups of their results (`PMD-20261127-003`);
`stop os-security` ends it. `scripts/owner-auto.sh` refuses OS-security
unless `PM_OSR_CONSENT` is set; the Project Manager sets it to the human's
recorded words, which the run logs. When no session is open here, the
Project Manager starts unattended owner sessions for recorded requests,
verifies each result, and backs up the checked-out branch to the private
`origin` with `scripts/owner-auto.sh push`. Its own carries still ask
first. Nothing opens the restricted subtree.

Observed state: `../../COMPONENTS.md` (parent registry). Open requests:
`../outbox/component-requests.md`, or `check Project Manager tasking` in the
component.
