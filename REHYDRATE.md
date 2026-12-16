# Workspace rehydration

**Maintained by:** `project-manager`
**Contract:** `records/decisions/PMD-20261011-001-workspace-rehydration-contract.md`
**Last reviewed:** 2026-12-16 on `l1`, for `PMD-20261216-001` (inventory
unchanged; the responsible human reinstalled and checked the governance hook
at 2026-12-16T01:18Z, after the CHERI-RISC-V notes symlink was removed, and
the installed configuration no longer names the retired path; the Project
Manager ran no clone or install. The publication gate's setup `check` last
passed on 2026-11-16).
Earlier: 2026-12-15 on `l1`, for `PMD-20261215-001` (CHERI-RISC-V notes
removed from this Beryllium rehydration inventory; its parent symlink was
removed; no clone or install was run).
Earlier: 2026-11-15 on `l1`, after the return by rsync from `lx2`
recorded by `PMD-20261115-001` (inventory unchanged; the Project Manager
ran no clone or install; the `l1` publication gate and hook script matched
their sources, and on 2026-11-16 both human-run read-only checks passed
every line on `l1`).
Earlier: 2026-11-05 on `l1`: `communications/` added
(`PMD-20261105-001`); the responsible human created its private repository
and pushed `main` the same day, so it clones like the others. Earlier: 2026-10-25 on `l1`, after the return by rsync from `lx2`
recorded by `PMD-20261025-001` (inventory unchanged; the Project Manager
ran no clone or install; on `l1` the install reported done on 2026-10-13
has not been re-checked since the return, and its script was modified
afterwards). Earlier: 2026-10-23 on `lx2` (`PMD-20261023-001`), where the
responsible human completed section 4 through a logged run whose `check`
passed every line

Git is the only transfer mechanism for Beryllium coordination state. Rebuild
a workstation from the repositories below plus the per-workstation steps in
this file. Never copy `~/.copilot` hooks, hook configuration, settings, or
session state between hosts: the governance installer renders host-specific
files from this repository, and copied files fail `check`. The responsible
human runs these commands. The Project Manager never clones or installs; it
normally pushes without a same-turn confirmation only this repository, the
parent, and private component backups (`PMD-20261127-001`), subject to the
current publication gate and retirement holds. Current
branches, ahead/behind counts, and the exact workspace root are in
`../COMPONENTS.md`.

## 1. Prerequisites

- `git`, an authenticated `gh`, `jq`, `flock`, `sha256sum`, and the Copilot
  CLI. Credentials stay in the workstation's credential stores and are never
  written to any repository.
- Workspace root `/home/jmorris/src/beryllium-project`, as recorded in
  `../COMPONENTS.md`. The CHERI hypervisor research repository lives beside
  it under `../agentic-os-research/`; the CHERI-RISC-V notes repository is
  maintained there but is outside this Beryllium rehydration inventory.

## 2. Coordination repositories

The parent's `main` tracks the canonical repository as remote `upstream`,
which `scripts/owner-actions.sh --only push_pm` expects. The personal fork
`jamorris_microsoft/beryllium-project`, kept as `origin` in the existing checkout, is not
needed. The parent repository is not public; `beryllium-project/project-manager`
is public by the responsible human's decision (`PMD-20261012-001`).

```sh
mkdir -p /home/jmorris/src/beryllium-project
cd /home/jmorris/src/beryllium-project
gh repo clone beryllium-project/beryllium-project .
git remote rename origin upstream
gh repo clone beryllium-project/project-manager project-manager
```

## 3. Component repositories

Each component tracks remote `origin`. Inactive former remotes
(`msft-downstream`, `legacy-personal`, `legacy-backup`, `msft-inactive`,
`gim-inactive`) are historical references and are not restored. The
parent's tracked symlink `cheri-hypervisor-research` points to
`../agentic-os-research/cheri-hypervisor-research`.
Identities come from Project Manager records (component cards and the D0
inventory `PMD-20260914-004`), read-only Git configuration, and the
responsible human (analysis-workbook, 2026-10-11; communications,
2026-11-05, `PMD-20261105-001`), and the verified
`PMR-129` split log (`analysis-workbook-private`, 2026-10-12).

| Workspace entry | GitHub repository | Notes |
| --- | --- | --- |
| `beryllium-hypervisor/` | `beryllium-project/beryllium-hypervisor-internal` | Carry-ineligible; private canonical `origin` since 2026-10-31 (owner record `planning/HANDOFF.md`). Never clone the public repository `beryllium-project/beryllium-hypervisor` (formerly the review snapshot; MVP 1.0 since 2026-11-10) here: pushing internal work to it would publish (`PMD-20261108-001`) |
| `helium-te-poc/` | `beryllium-project/helium-te-poc-historical` | Carry-ineligible; identity as named in `outbox/pmr091-push.sh` |
| `formal-verification-research/` | `beryllium-project/formal-verification-research` | |
| `osr-claude/` | `agentic-os-research/os-security-research` | Ask-first owner; restricted sources are never cloned here |
| `provenance-review/` | `beryllium-project/provenance-review` | Public; the responsible human chose to keep it public (`PMD-20261012-002`) |
| `analysis-workbook/` | `beryllium-project/analysis-workbook-private` | Private `origin` with every branch since the verified `PMR-129` split (2026-10-12); add remote `public`, see below |
| `threat-modeler/` | `beryllium-project/threat-modeler` | Public; the responsible human chose to keep it public (`PMD-20261012-002`) |
| `security-reviewer/` | `beryllium-project/security-reviewer` | Public by the responsible human's choice (`PMD-20261012-002`); replaced on GitHub and public again since 2026-11-10 (`PMD-20261110-002`) |
| `communications/` | `beryllium-project/communications` | Private, created by the responsible human with `--private` and pushed on 2026-11-05 (`PMD-20261105-001`); visibility not independently checked by the Project Manager |
| `../agentic-os-research/cheri-hypervisor-research` | `agentic-os-research/cheri-hypervisor-research` | Target of tracked symlink `cheri-hypervisor-research` |

```sh
cd /home/jmorris/src/beryllium-project
for spec in \
    beryllium-hypervisor=beryllium-project/beryllium-hypervisor-internal \
    helium-te-poc=beryllium-project/helium-te-poc-historical \
    formal-verification-research=beryllium-project/formal-verification-research \
    osr-claude=agentic-os-research/os-security-research \
    provenance-review=beryllium-project/provenance-review \
    analysis-workbook=beryllium-project/analysis-workbook-private \
    threat-modeler=beryllium-project/threat-modeler \
    security-reviewer=beryllium-project/security-reviewer \
    communications=beryllium-project/communications \
    ../agentic-os-research/cheri-hypervisor-research=agentic-os-research/cheri-hypervisor-research
do
    gh repo clone "${spec#*=}" "${spec%%=*}"
done
```

Then switch each checkout to the branch that `../COMPONENTS.md` records for
it with `git -C <entry> switch <branch>`. On 2026-11-08 Beryllium develops
on `main`; on 2026-10-11 these were `beryllium/k3-b7-bringup` (Beryllium),
`for-review` (Helium),
`analysis/k3-a100-service-design-private` (analysis-workbook),
`docs/reconcile-project-status` (the former CHERI-notes checkout), and
`main` elsewhere. CHERI-RISC-V notes left Beryllium Project Manager
coordination on 2026-12-15 and is not part of this workspace rehydration
contract (`PMD-20261215-001`).
`scripts/owner-actions.sh` push steps name specific remotes in its target
table; recreate a remote it expects only on the responsible human's
direction.

Analysis-workbook layout (`PMD-20261011-002`, split verified 2026-10-12):
`origin` is the private `beryllium-project/analysis-workbook-private`,
holding every branch. Remote `public` is `beryllium-project/analysis-workbook`.
It holds `main` only and receives only commits named in a recorded
publication decision, so its push URL stays disabled. After the clone loop:

```sh
cd /home/jmorris/src/beryllium-project
git -C analysis-workbook remote add public "$(gh repo view beryllium-project/analysis-workbook --json url --jq .url)"
git -C analysis-workbook remote set-url --push public DISABLED-PMR-129-publication-gate
git -C analysis-workbook fetch public
```

## 4. Per-workstation Copilot setup

1. In the Copilot CLI:
   - Run `/config model claude-opus-5.5` to set the user default `model`.
   - Keep the user effort at `max` and the context tier at `long_context`
     (`effortLevel`, `contextTier`). Leave the plan-mode keys unset or equal
     to those values; `/settings unset planModel` removes a different plan
     model.
   - In `/subagents`, keep the default model at `claude-opus-5.5`; any
     other model set there must be one `PMD-20261201-001` names, at its
     maximum. Inside the workspace the hook fills an omitted model with
     `claude-opus-5.5`, so a `/subagents` choice of another model applies
     there only when a launch names that model. A required per-agent
     model fixes that agent type: a required `claude-opus-5.5` on
     `code-review` or `security-review` keeps those reviews on the Claude
     family, so the different-family review default then uses another
     agent type with an explicit model. `check` does not inspect these
     values.
2. Restore the user-level skill that `PMD-20260917-001` requires:

   ```sh
   cd /home/jmorris/src/beryllium-project/project-manager
   install -D -m 0644 user-assets/skills/cross-repo-collaboration/SKILL.md "$HOME/.copilot/skills/cross-repo-collaboration/SKILL.md"
   sha256sum "$HOME/.copilot/skills/cross-repo-collaboration/SKILL.md"
   ```

   The expected SHA-256 is
   `da583f99b0685afce6fdd641f26aca79839bf15ee6a94e138b87e8d701dc79f9`.
3. Install the governance hook after section 3, because `install` and
   `check` resolve every tracked parent symlink and stop if a CHERI clone is
   missing, and only while no other governed Copilot session is running
   (`PMD-20260930-003`):

   ```sh
   cd /home/jmorris/src/beryllium-project
   bash ./project-manager/scripts/beryllium-governance.sh install && bash ./project-manager/scripts/beryllium-governance.sh check
   ```

   `install` writes nothing until the session and plan settings it checks
   pass; it does not inspect `/subagents`. It embeds the private
   `unlisted`-model table `.publication-gate/unlisted-models.json` from the
   parent checkout (a missing file adds none; a malformed one stops
   `install`), so `check` fails after that table changes until the next
   `install`. Until `check` passes, pass `claude-opus-5.5` / `max` /
   `long_context` explicitly on every task launch.
4. Install the publication gate (`PMD-20261108-001`) after section 3, from
   the private parent checkout, which holds the canonical denylist
   `.publication-gate/denylist`. `install` copies the gate, its hook
   dispatcher, the `beryllium-publication-gate` skill, and the denylist
   (mode 0600), adds scoped Git `includeIf` entries, and ends with `check`.
   It refuses while a global `core.hooksPath` is set. Until it passes,
   `owner-actions.sh` refuses every public push step:

   ```sh
   cd /home/jmorris/src/beryllium-project
   bash ./project-manager/scripts/publication-gate-setup.sh install
   ```

## 5. Project Manager restart

```sh
cd /home/jmorris/src/beryllium-project/project-manager
bash ./scripts/project-tasking.sh generate
bash ./scripts/project-tasking.sh check
bash ./scripts/inspect-components.sh status
bash ./scripts/inspect-components.sh registry-check
```

Then start Copilot in `project-manager/` with
`copilot --model claude-opus-5.5 --reasoning-effort max --context long_context --yolo` and select
`/agent project-manager` (`PMD-20261108-003`).

## 6. State Git does not carry

While the CHERI-notes local-archive hold in `PMD-20261215-001` is active, do
not push either coordination repository: the private parent must not point
at a Project Manager commit unavailable from the public remote. The
human-run `owner-actions.sh` skips `push_pm` while the hold marker is in
`HANDOFF.md`; its other steps are unaffected. The responsible human may
release the hold by saying `publish retirement`.

| State | Location | How it is restored |
| --- | --- | --- |
| Unpushed commits and local-only branches | Every repository | A fresh clone lacks them. `../COMPONENTS.md` lists ahead counts and local-only commits. Back them up first, except while the `PMD-20261215-001` hold above is active: then neither coordination repository is pushed, and `owner-actions.sh` skips `push_pm`. Otherwise the Project Manager pushes itself and the parent at the end of each turn (`PMD-20261127-001`), and the human-run `bash ./scripts/owner-actions.sh --only push_pm` does the same on demand; it checks tips and, since `PMD-20261108-001`, runs the publication gate before every push step, refusing public pushes until the gate is installed (`beryllium-project/project-manager` stays public by the responsible human's decision, `PMD-20261012-001`, so that step publishes; default runs include it and the public `push_tm` and `push_sr`, and `--skip push_pm,push_tm,push_sr` omits all three), and components under their owners' rules, the Project Manager backing up private remotes itself where the component's own rules allow an automated push (`PMD-20261127-001`, `PMD-20261127-002`) and a public push staying a human push decision (pushes to the public `threat-modeler`, `security-reviewer`, and `provenance-review` publish; `PMD-20261012-002`; security-reviewer was private only for its P0 repair, `PMD-20261108-002`, and is public again since 2026-11-10, `PMD-20261110-002`). |
| Retained Project Manager artifacts | `../files/` (ignored by the parent) | Restore from a backup if the responsible human keeps one (none is recorded in Project Manager records), and locate candidates with the human-run `bash ./scripts/owner-actions.sh --only files_search --files-search --files-root <dir>`. `PMD-20260906-002` and `PMD-20260912-002` hold the inventory; `PMD-20260916-004` records the selection. The link resolves only on `l1`, canonical again since 2026-11-15; on `lx2` it dangles, and the artifacts on `l1` have no GitHub backup (`PMD-20261115-001`). |
| Linked worktrees | `../worktrees/` and owner-chosen paths | Component-owned; the owner recreates them with `git worktree add`. Closed `PMR-127` repaired Beryllium's seven registrations at the current root path; the last worktree inventory is in the parent registry's Git history at parent commit `4c6cf10`. |
| Component-ignored data | For example analysis-workbook quarantine copies, XRV `review-inbox/` PDFs, and communications `scratch/` prompts | Owner-managed under each component's rules. |
| Workstation helper scripts | Outside every repository, for example the phrasing checker the communications README names | Restore from the responsible human's own copy; no repository carries them. |
| OS-security restricted sources | Private `os-security-restricted-sources` | Manual responsible-human handling only; agents never access or copy them. |
| User-level Copilot state | `~/.copilot` (settings, hooks, sub-agent defaults, session state) | Section 4; never copied between hosts. |
| Generated and transient Project Manager files | `outbox/tasking/`, `scratch/`, `inbox/` | Tasking is regenerated in section 5; scratch logs and inbox drops are transient. |
| Credentials | `gh` and Git credential stores; repo-local Git configuration | Re-authenticate; never stored in a repository. The parent and Project Manager checkouts on `l1`, and their copies on `lx2`, also carry an optional repo-local `credential.https://github.com.helper`: an empty entry that resets the inherited helpers, then a shell helper that answers `get` with the required account's `gh auth token`, selected by account name, and stores no token. It keeps their pushes on that account whichever `gh` account another session made active. A fresh clone lacks it; re-create it by hand when needed, and remove it with `git config --local --unset-all credential.https://github.com.helper` (`records/archive/HANDOFF-through-turn-154.md`, "Remote access"). |

## Keep current

Update this file in the same Project Manager commit whenever a repository is
added, removed, renamed, rehomed, or changes identity, a user-level asset is
added or changed, or a machine-local requirement changes
(`PMD-20261011-001`).
