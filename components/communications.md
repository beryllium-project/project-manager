# communications

- **Workspace entry:** `../communications/` (ignored canonical direct
  checkout; registered 2026-11-05 by
  `../records/decisions/PMD-20261105-001-communications-component-registered.md`)
- **Ownership:** agent-owned; its sessions write only inside that component.
  The Project Manager writes here only to carry a class-3 Project
  Manager-role or registration wording request in its Markdown README or
  handoff under the standing carry authority
  `../records/decisions/PMD-20260904-003-standing-carry-authority.md`,
  committing inside this component; it has no queue and no source index
  for routed pointers
- **Agents:** no custom agent or skill; an ordinary Copilot session started
  in `communications/` follows its `.github/copilot-instructions.md`, which
  adopts the single-model `claude-opus-5.5` / `max` / `long_context`
  configuration
- **Local instructions to read first:** `.github/copilot-instructions.md`,
  `HANDOFF.md`, `README.md`
- **Observed state (2026-11-26T09:53Z, 154th turn):** clean `main` at
  `40538bb`, 2 ahead and 0 behind its private `origin/main` `1f66802`;
  no session is open there. On the responsible human's `run the batch`,
  the Project Manager started one unattended owner session
  (`PMD-20261126-003`). `PMR-148` is verified and closed: work `e484a0d`
  adds a `## Publication gate` section to
  `.github/copilot-instructions.md`, a contract test
  `tests/validate-agent.sh`, and two README notes; return `40538bb`
  refreshes `HANDOFF.md`, which now records the registered state. The
  README still has one paragraph calling the repository not yet
  registered (`PMR-166`). Both commits are local; the push is the
  responsible human's
- **Earlier observed state:** clean `main` at `1f66802` ("Refresh the handoff with
  the public repository's current state"), its only branch, tracking
  `origin/main` 0/0 with no tag (maintained inspection,
  2026-11-05T08:55Z on `l1`). Remote `origin` is
  `beryllium-project/communications`, which the responsible human created
  with `--private` and pushed on 2026-11-05; the Project Manager did not
  check its visibility independently. The ignored `scratch/` prompts stay
  local

## Role

Public-facing writing about Beryllium: conference proposals, an internal
white paper, and later papers, talks, and blog posts. At `1f66802` it holds
two conference proposals that its handoff records as submitted by the human
(2026-10-31 and 2026-11-01), their superseded drafts, a deep review of the
first draft, and the rewrite prompt. A white paper under `papers/` is
planned after the human authorizes that phase.

## Boundaries and conventions

- Every other component is a read-only input; facts are pinned to exact
  commits from committed content, never a dirty worktree. Beryllium and
  Helium have no `COLLAB.md`, so source-use evidence returns through their
  owners and the Project Manager.
- Public-safe copy uses only committed Beryllium and Helium content and
  public primary sources and is checked against Beryllium's
  forbidden-phrasing list before every commit. Internal drafts may use
  private peer research only behind a visible
  `[PRIVATE-SOURCE: <component>]` marker and are not publication-eligible
  until the human and the source owners clear each passage.
- Submission, publication, push, adding a remote, opening a pull request,
  and sending email are responsible-human actions, each with explicit
  consent at the time.
- Never reads `../osr-claude/sources/restricted-microsoft/`.
- Its README records drafts produced in human-run sessions on other models;
  these are component-side records of the human's choices, and Project
  Manager records carry no exception to `PMD-20261006-001`.
- Its handoff at `1f66802` asserts that Beryllium release candidate 3 board
  evidence has overtaken the parent's assurance wording that K3 hardware
  is `NOT RUN`; that is an unverified component-side claim, and Project
  Manager assurance wording stays unchanged pending the open
  responsible-human Beryllium stage reconciliation. It also cites a public
  Beryllium review snapshot of `beryllium-project/beryllium-hypervisor`
  `main`, which the Beryllium owner record and the gate's anonymous probe
  confirm on 2026-11-08 (the canonical `origin` is the private
  `beryllium-project/beryllium-hypervisor-internal`).

## Commands (from `../communications/`; the Project Manager runs none)

```sh
copilot --model claude-opus-5.5 --reasoning-effort max --context long_context --yolo   # ordinary session; no custom agent
bash tests/validate-agent.sh   # contract test for the Publication gate section (PMR-148)
```

Before each commit of public-safe copy, the component's sessions run the
workstation phrasing checker its README names against an exact Beryllium
commit; that checker lives outside every repository.

## What the Project Manager may request

`PMR-166` (P4, 2026-11-26): add the `check Project Manager tasking`
startup mapping that `PMD-20261105-001` item 4 deferred to the first
routed request, with contract-test coverage, and correct the README
paragraph that still calls the repository not yet registered. A
human-started session performs it; the Project Manager does not carry the
README wording, because the component's rules require a phrasing check
before every commit that the Project Manager cannot run.

Closed 2026-11-26 (154th turn): `PMR-148` (work `e484a0d`, return
`40538bb`), adoption of the project-wide publication gate: the
instruction section, the trigger phrase, the three gate commands
(`check`, `audit --all-refs`, and `scan-tree` for text submitted outside
Git), and a contract test. Submissions stay responsible-human actions.

A source-use report back to a source owner through the Project Manager,
or sibling evidence it should cite. Every push,
submission, publication, pull request, and email is the human's.
