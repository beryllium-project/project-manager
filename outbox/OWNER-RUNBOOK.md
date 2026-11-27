# Owner runbook: what only you can do

**Maintained by:** `project-manager`
**Last refreshed:** 2026-11-27
**Workspace root:** parent of `project-manager/`; exact current root is
recorded in `../COMPONENTS.md`

The Project Manager does the routine work itself (`PMD-20261127-001`): it
starts owner sessions, checks their results, backs up private repositories
where their own rules allow it, and pushes the two coordination
repositories. This file lists only what needs you. The step lists it replaced are frozen in
`records/archive/OWNER-RUNBOOK-through-turn-154.md`.

## Decisions waiting for you

When a decision waits, say its phrase to the Project Manager. It then does
the work, including any push you confirmed, so you copy no command.

Nothing. Your three answers of 2026-11-27 are carried out, and no open
request needs a decision from you now. The choices below are optional,
and their safe defaults already apply.

Optional, with no deadline; the safe default already applies:

- `always back up both` lets the Project Manager back up communications and
  Helium without asking each time; their owner sessions change those two
  rules first. Default: it asks when either next has new commits.
- `approve the eight` adds the eight references that the CHERI notes owner
  proposed to its bibliography (`PMR-165-Q01`). Default: nothing is recorded.
- `helium exception` lets Helium's instructions name the publication-gate
  skill and its installed path literally (`PMR-145-Q01`). Default: they
  name both by role, because Helium's source policy rejects the project's
  retired name.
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
`stop coordination pushes`, or `stop private backups`. The Project Manager
then goes back to asking for that part.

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
- Push communications or Helium, whose own rules bar an automated push,
  without your word for that push.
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
