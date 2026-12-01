# Owner runbook: what only you can do

**Maintained by:** `project-manager`
**Last refreshed:** 2026-12-01
**Workspace root:** parent of `project-manager/`; exact current root is
recorded in `../COMPONENTS.md`

The Project Manager does the routine work itself (`PMD-20261127-001`): it
starts owner sessions, checks their results, backs up private repositories
where their own rules allow it, and pushes the two coordination
repositories. This file lists only what needs you. The step lists it
replaced are frozen in `records/archive/OWNER-RUNBOOK-through-turn-154.md`.

## Decisions waiting for you

When a decision waits, say its phrase to the Project Manager. It then does
the work, including any push you confirmed, so you copy no command.

Two actions, not phrases, because only you install user-level
configuration and only you run Git in security-reviewer:

- **Reinstall the model hook** after your Beryllium session closes, while
  no other Copilot session is working. The hook installed on `l1` still
  enforces the old one-model rule, so it denies every task that names
  another model the multi-model SOP admits (`PMD-20261201-001`), and
  Beryllium's own session rule edits that hook before each review launch,
  checked against the old copy. From the workspace root:
  `bash ./project-manager/scripts/beryllium-governance.sh install && bash ./project-manager/scripts/beryllium-governance.sh check`.
  Then begin your next Beryllium session with `check Project Manager
  tasking`, so that `PMR-177` retires that per-launch edit before any
  review launch; if a review launch ran first, run the `check` half again
  and reinstall if it fails. A session already open keeps its loaded
  environment and gets no `unlisted` model until it restarts
  (`PMD-20260930-003`). Default: the old hook stays, and in-scope task
  launches stay on `claude-opus-5.5`.
- **Commit security-reviewer's SOP change** (`PMR-174-Q01`). Its owner
  session made and validated it, but that repository's rules leave every
  Git command to you. After looking over `git diff` there, from the
  workspace root:
  `cd security-reviewer && git diff --check && git add -- .github/copilot-instructions.md .github/agents/security-reviewer.agent.md .github/agents/security-evidence.agent.md .github/agents/security-research.agent.md .github/agents/security-finding-review.agent.md .github/skills/beryllium-security-review/SKILL.md AGENT-INTERFACE.md README.md tests/validate-agent.sh HANDOFF.md && git commit -m "PMR-174: adopt the multi-model SOP (PMD-20261201-001)" --trailer "Co-authored-by: Copilot <223556219+Copilot@users.noreply.github.com>" --trailer "Copilot-Session: a578cc47-8c9d-4c13-b244-af0a2b3f8b90"`.
  The Project Manager then verifies it and closes `PMR-174`. Default: the
  change stays uncommitted, and nothing is pushed or discarded.

Optional, with no deadline; the safe default already applies:

- `publish sop` pushes the SOP commits of provenance-review and, once you
  have committed it, security-reviewer to their public remotes, each after
  the gate's `check` passes. Default: they stay local; nothing is
  published.
- `sop everywhere` raises one request for each of the seven repositories
  without one (threat-modeler, analysis-workbook, Helium,
  formal-verification, OS-security, and both CHERI repositories), so that
  their own instructions state the review duties of `PMD-20261201-001`.
  Default: they stay as they are; nothing in them contradicts the SOP, and
  the hook governs their task launches.
- `helium exception` lets Helium's instructions name the publication-gate
  skill and its installed path literally (`PMR-145-Q01`). Default: they
  name both by role, because Helium's source policy rejects the project's
  retired name.
- `helium wording` has a Helium session add the word `publicly` to three
  older sentences in its publication-policy and review documents that,
  read alone, still say automation must not push. Default: they stay as
  they are; Helium's handoff states the backup exception, and its owner
  reads those sentences as being about public posting.
- `workbook branch back` returns the analysis-workbook checkout to
  `integration/all-work-private`. Default: it stays on `main`, where the
  Project Manager switched it on 2026-11-27 (`PMD-20261127-002`).
- `back up workbook candidate` puts the one local-only commit on the
  workbook's `public-candidate/analysis-workbook-framework` branch on its
  private remote. Default: it stays on this workstation only.
- `schedule rvv` starts the parked RVV investigation (`PMR-125`), and
  `schedule oss alignment` the parked OSS-alignment skill (`PMR-076`),
  which also needs the location of your `kcopilotd` project. Default: both
  stay parked.
- `register beryllium-cheri` makes the unregistered `beryllium-cheri/`
  directory at the workspace root a managed component. Default: it stays
  ignored and untouched.

## To stop or narrow the automation

Say `stop automation`, or name the part: `stop owner sessions`,
`stop coordination pushes`, `stop private backups`, or `stop os-security`.
The Project Manager then goes back to asking for that part.

## If you want to work in a component yourself

Start a session there your usual way. While it is open, the Project Manager
starts nothing in that component. To begin from current tasking, run this
from the workspace root:

```sh
bash ./project-manager/scripts/owner-session.sh launch <component> <PMR-NNN>
```

In an owner session, `check Project Manager tasking` shows that component's
open requests. An owner session that uses a sibling's research
loads `cross-repo-collaboration` first (`PMD-20260917-001`).

## What the Project Manager never does for you

- Publish anything, or push a component to a public remote, without your
  word for that push.
- Push communications or Helium, other than the verified fast-forward
  backup of `main` and `for-review` to their private `origin`, which you
  made standing on 2026-11-27 (`PMD-20261127-004`).
- Change a repository's visibility, create a repository or a remote, tag,
  force-push, or switch a component's branch.
- Start a session in Beryllium, which is your own working repository. Its
  open requests are picked up when one of its sessions checks tasking.
- Open the restricted OS-security material at all. Sessions there run
  under your yes of 2026-11-27 (`PMD-20261127-003`); say `stop os-security`
  to end that.
- Answer a gate: acceptance, approval, sign-off, licensing, redistribution,
  release, formal verification, or hardware validation.

These helpers stay yours to run: `scripts/owner-actions.sh`,
`scripts/owner-session.sh`, `scripts/owner-recovery.sh`,
`scripts/maintenance-reservation.sh`, `scripts/beryllium-governance.sh`, and
`scripts/publication-gate-setup.sh`.
