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

Say the phrase to the Project Manager. It then does the work, including any
push you confirmed, so you copy no command.

| Decision | Say | Until you do |
| --- | --- | --- |
| Publish the local commits in the two public tool repositories? provenance-review holds 7 (its rule updates and the 25 Nov inventory notes) and threat-modeler holds 3 (startup rules). The publication gate's check passes for both. | `publish both`, `publish provenance`, or `publish threat-modeler` | They stay on this workstation only, with no backup. |
| May the Project Manager run sessions in OS-security and back up their results to its private remote? Eight requests wait there. It never opens the restricted material. | `os-security yes` | Those requests keep waiting; nothing breaks. |
| Back up communications and Helium to their private remotes? Their own rules bar an automated push: communications needs your consent at each push, and Helium's handoff says automation must not push. | `back up both` (this once), or `always back up both` (their owner sessions change those rules first) | 2 new commits in each stay on this workstation only. |

Optional, with no deadline; the safe default already applies:

- `approve the eight` adds the eight references that the CHERI notes owner
  proposed to its bibliography (`PMR-165-Q01`). Default: nothing is recorded.
- `helium exception` lets Helium's instructions name the publication-gate
  skill literally (`PMR-145-Q01`). Default: they name it by its role,
  because Helium's source policy rejects the project's retired name.
- `workbook branch back` returns the analysis-workbook checkout to
  `integration/all-work-private`. Default: it stays on `main`.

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
open requests (not yet in OS-security, where that startup is one of the
waiting requests). An owner session that uses a sibling's research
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
- Start a session in OS-security without your yes, or open its restricted
  material at all.
- Answer a gate: acceptance, approval, sign-off, licensing, redistribution,
  release, formal verification, or hardware validation.

These helpers stay yours to run: `scripts/owner-actions.sh`,
`scripts/owner-session.sh`, `scripts/owner-recovery.sh`,
`scripts/maintenance-reservation.sh`, `scripts/beryllium-governance.sh`, and
`scripts/publication-gate-setup.sh`.
