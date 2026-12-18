# Owner runbook: what only you can do

**Maintained by:** `project-manager`
**Last refreshed:** 2026-12-18
**Workspace root:** parent of `project-manager/`; exact current root is
recorded in `../COMPONENTS.md`

The Project Manager does the routine work itself (`PMD-20261127-001`): it
starts owner sessions, checks their results, backs up private repositories
where their own rules allow it, and pushes the two coordination
repositories. This file lists only what needs you. The step lists it
replaced are frozen in `records/archive/OWNER-RUNBOOK-through-turn-154.md`.

## Reinstall the governance hook

The installed hook predates the `gpt-6.3-astra` addition, so `check` is
expected to print `FAIL governance hook SHA-256 drift detected`; its
`hook configuration` line should still pass. Until `check` passes, every
task launch names `claude-opus-5.5` / `max` / `long_context` explicitly,
so no other listed model runs and reviews stay on that model. When all
governed sessions are idle, run from the workspace root:
`bash ./project-manager/scripts/beryllium-governance.sh install && bash ./project-manager/scripts/beryllium-governance.sh check`.
Default: keep the current hook.

## Commit or discard security-reviewer's earlier handoff change

Why: `PMR-180` adds `gpt-6.3-astra` to security-reviewer's own model list,
but that repository's agents may not run Git, and its `HANDOFF.md` already
holds an uncommitted change (the file says it was last updated
2026-12-14). An owner session must write its return into that file, so it
cannot start without mixing its work into yours. Review the change with
`git -C security-reviewer diff -- HANDOFF.md` from the workspace root, then
commit it or discard it yourself. On its next turn the Project Manager
starts the `PMR-180` session, and you then commit that session's result,
because only you can commit there. Default: `PMR-180` waits.

## Decisions waiting for you

When a decision waits, say its phrase to the Project Manager. It then does
the work, including any push you confirmed, so you copy no command.

None is due. Each of these is optional, with no deadline; the safe default
already applies:

- `publish provenance-review` pushes provenance-review's `main`
  (`9244460..27ebb98`: the `PMR-181` model-list change and its return) to
  its public `origin`, after the gate's `check` passes. Default: it stays
  local.
- `osr finding to beryllium` raises one request for a Beryllium session you
  run to weigh, in its own K3 boot-chain notes, OS-security's private
  `PMR-183` characterization (`ae0804d`). Default: it stays in
  OS-security only.
- `sop everywhere` raises one request for each of the six repositories
  without one (threat-modeler, analysis-workbook, Helium,
  formal-verification, OS-security, and XRV), so that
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
