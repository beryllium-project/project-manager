# communications

- **Workspace entry:** `../communications/` (ignored canonical direct
  checkout; registered by
  `../records/decisions/PMD-20261105-001-communications-component-registered.md`)
- **Remote:** `origin` is the private `beryllium-project/communications`.
- **Ownership:** agent-owned; its sessions write only inside this
  repository. It has no queue and no source index, so classes 1 and 2 of
  `../records/decisions/PMD-20260904-003-standing-carry-authority.md` do not
  apply. Class 3 covers Project Manager-role and registration wording in its
  `README.md` and `HANDOFF.md`, but its rules require a phrasing check
  before every commit that the Project Manager cannot run, so such wording
  goes to an owner session.
- **Agents:** no custom agent or skill; an ordinary Copilot session started
  here follows `.github/copilot-instructions.md`, including its own
  `Session configuration`. Its README directs reading the parent `SOT.md`
  before resolving a sibling path.
- **Local instructions to read first:** `.github/copilot-instructions.md`,
  `HANDOFF.md`, `README.md`
- **Owner return:** `HANDOFF.md`, section `Project Manager return`. No
  outbound queue.

## Role and boundaries

Public-facing writing about Beryllium: conference proposals, an internal
white paper, and later papers, talks, and blog posts. A new phase, such as
the white paper under `papers/`, starts only when the responsible human
authorizes it.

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
  consent at the time, except the Project Manager's verified fast-forward
  backup of `main` to the private `origin` (`PMD-20261127-004`).
- It never reads `../osr-claude/sources/restricted-microsoft/`.
- Component-side records (drafts from human-run sessions on other models,
  claims about Beryllium stages or board evidence) change no Project Manager
  record: they make no exception to `PMD-20261201-001`, and K3 hardware
  stays `NOT RUN` in Project Manager assurance wording.

## Commands (from `../communications/`; the Project Manager runs none)

```sh
copilot --model claude-opus-5.5 --reasoning-effort max --context long_context --yolo   # ordinary session; no custom agent
bash tests/validate-agent.sh   # contract test for its Project Manager tasking, Human gates, Publication gate, and Session configuration sections
```

Before each commit of public-safe copy, sessions run the workstation
phrasing checker its README names against an exact Beryllium commit; that
checker lives outside every repository.

## Automation (`PMD-20261127-001`)

When no session is open here, the Project Manager starts unattended owner
sessions with `scripts/owner-auto.sh run`, verifies each result, and backs
up the checked-out `main` to the private `origin` with
`scripts/owner-auto.sh push`. This component's rule admits exactly that
push as its one standing exception, on the responsible human's
`always back up both` (`PMD-20261127-004`). Every other push, and every
submission, publication, pull request, and email, still needs the
responsible human's consent at the time, and its own agents never push.

Observed state: `../../COMPONENTS.md` (parent registry). Open requests:
`../outbox/component-requests.md`, or `check Project Manager tasking` in the
component.
