# security-reviewer

- **Workspace entry:** `../security-reviewer/` (ignored canonical direct
  checkout)
- **Remote:** `origin` is the public `beryllium-project/security-reviewer`,
  kept public by the responsible human (`PMD-20261012-002`), so every push
  publishes.
- **Ownership:** agent-owned; its agents write only inside this repository.
  The Project Manager writes here only to carry requests under
  `../records/decisions/PMD-20260904-003-standing-carry-authority.md`:
  class 1, status edits in `outbox/pm-queue.md` (`PMD-20260906-004`), and
  class 3, Project Manager-role wording in `AGENT-INTERFACE.md`,
  `RESEARCH-SOURCES.md`, and `HANDOFF.md`.
- **Agents:** `security-reviewer` (user-invocable orchestrator) and the
  write-disabled specialists `security-evidence`, `security-research`, and
  `security-finding-review`; skill `beryllium-security-review`. All four pin
  `claude-opus-5.5` / `max` / `long_context`. Under `PMD-20261201-001` a
  security review runs only on explicit responsible-human request, by
  default on a different model family from the work it reviews. Direct
  orchestrator sessions are outside the task hook.
- **Local instructions to read first:** `.github/copilot-instructions.md`,
  `AGENT-INTERFACE.md`, `HANDOFF.md`, `RESEARCH-SOURCES.md`,
  `contracts/REVIEW-PROVENANCE.md`
- **Owner return:** `HANDOFF.md`, section `Project Manager return`.
- **Outbound queue:** `outbox/pm-queue.md` (`SRQ-NNN`, kinds `source` and
  `owner-action`), consumed ledger-first; the Project Manager moves rows
  through `acknowledged`, `routed`, `integrated`, or `declined` and carries
  the edits printed by `scripts/pull-queues.sh edits` as class 1. The target
  owner alone accepts, implements, or declines an `owner-action` row.

## Role and boundaries

Independent security review of registered component snapshots
(`Independent review`) and synthesis of completed reviews into a disposition
ledger (`Synthesis`), each after guided intake, confirmed scope, and one
frozen target revision, in private-by-default `reviews/SR-YYYYMMDD-NNN-*/`
(with `review-manifest.json`) and `syntheses/SRS-YYYYMMDD-NNN-*/` packages
indexed by the generated `SECURITY-REVIEWS.md`.

- Every target and sibling repository is read-only, untrusted evidence;
  packages are written here, never into a target.
- Target execution is prohibited except a command the user approves by
  exact text in the session, recorded as `APPROVAL-NNN` and run only through
  `scripts/run-approved-command.sh` against the expected target commit, its
  evidence hashed into the manifest; otherwise a package is `static-only`.
  The Project Manager tasking resolver is startup discovery, not execution.
- A review package never reads, cites, or reconciles another package for
  the same target; synthesis over `Complete` packages is the one
  multi-package mode. No review or synthesis is acceptance, approval,
  sign-off, publication, release, formal verification, hardware validation,
  or a human risk-acceptance decision.
- Maintained scripts only. Its owner-only `scripts/readonly-inspect.sh`
  registers the targets, including `project-manager` but never itself. Its
  agents may not run Python or Git, so the gate commands are the human's.

## Commands (from `../security-reviewer/`; the Project Manager runs none)

```sh
copilot --model claude-opus-5.5 --reasoning-effort max --context long_context --agent security-reviewer   # the component's pinned launch
bash ./tests/validate-agent.sh
bash ./scripts/validate-security-review.sh [--draft|--baseline <prior-copy>] reviews/SR-YYYYMMDD-NNN-short-name
bash ./scripts/update-index.sh --check
git diff --check
```

## Automation (`PMD-20261127-001`)

When no session is open here, the Project Manager starts unattended owner
sessions with `scripts/owner-auto.sh run` and verifies each result. The
remote is public, so it pushes nothing without the responsible human's
confirmation for that push; given one, it runs
`scripts/owner-auto.sh push --public-confirmation` with the human's words,
after the gate's check passes.

Observed state: `../../COMPONENTS.md` (parent registry). Open requests:
`../outbox/component-requests.md`, or `check Project Manager tasking` in the
component.
