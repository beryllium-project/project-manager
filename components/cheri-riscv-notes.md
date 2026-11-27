# cheri-riscv-notes

- **Workspace entry:** `../cheri-riscv-notes` (tracked symlink to
  `../agentic-os-research/cheri-riscv-notes`); the Project Manager maintains
  the parent symlink object.
- **Remote:** `origin` is the private `agentic-os-research/cheri-riscv-notes`
  (`PMD-20260914-003`); there is no public remote. The current `main`
  history is canonical, and the history it replaced is treated as lost,
  with no recovery (`PMD-20261116-001`).
- **Ownership:** internal GIM research repository, owner-maintained. The
  Project Manager writes here only to carry class-3 Project Manager-role
  wording under
  `../records/decisions/PMD-20260904-003-standing-carry-authority.md`; it
  makes no class-2 carry, because of gate D4 below.
- **Agent:** none; ordinary owner sessions follow
  `.github/copilot-instructions.md`, which reads `workspace://SOT.md` and
  maps `check Project Manager tasking` to the fail-closed resolver.
- **Local instructions to read first:** `.github/copilot-instructions.md`,
  `README.md`, `CONTRIBUTING.md`, `meta/handoff.md`, `automation/design.md`,
  `automation/schema.md`, and the `.github/` policy files; `CONTRIBUTING.md`,
  `meta/decisions.md`, and `meta/handoff.md` are controlling.
- **Owner return:** `meta/handoff.md` (non-standard path), section `Project
  Manager return`. No outbound queue; workbook pointers reach it as triage
  requests decided under D4.

## Role and boundaries

Internal CHERI / CHERI-RISC-V knowledge base and SoK corpus. The in-repo
`wiki/` tree is the source of truth for the generated GitHub Wiki, with
relative links in maintained pages; `references/references.bib` is the
complete durable canonical citation inventory, and the annotated reference
indexes are curated views that need not be one-to-one with it.

- Every non-obvious factual claim carries a stable citekey with
  primary-source verification; unverifiable sources are marked
  `[UNVERIFIED]` and tracked. Keep shared citekeys and metadata synchronized
  between `references/references.bib` and any curated view.
- D4: a reference enters the canonical inventory only with the responsible
  human's explicit approval. D5: licensing, redistribution, and publication
  are the responsible human's; Project Manager records hold no D5 decision,
  and its `meta/decisions.md` records a licensing choice component-side.
- The repository is internal, not public. Follow its public-mirror checklist
  before any public distribution; the `sok/` artifact becomes the first
  publication or Pages candidate only after the license, authorship,
  public-mirror, and corpus-integrity gates close.

## Commands (from the repository root; the Project Manager runs none)

As its `.github/copilot-instructions.md` documents, with new files staged
first:

```sh
for file in automation/*.mjs; do node --check "$file"; done
node automation/validate-project-tasking.mjs
node automation/validate-corpus.mjs
wiki_out="$(mktemp -d)"
node automation/build-wiki.mjs "$wiki_out" agentic-os-research/cheri-riscv-notes
rm -rf -- "$wiki_out"
git diff HEAD --check
```

## Automation (`PMD-20261127-001`)

When no session is open here, the Project Manager starts unattended owner
sessions with `scripts/owner-auto.sh run`, verifies each result, and backs
up the checked-out branch to the private `origin` with
`scripts/owner-auto.sh push`. A D4 or D5 question goes to the responsible
human as `needs_human` and is parked with its safe default: nothing is
recorded.

Observed state: `../../COMPONENTS.md` (parent registry). Open requests:
`../outbox/component-requests.md`, or `check Project Manager tasking` in the
component.
