# Beryllium Project Manager handoff

**Last updated:** 2026-11-27 (UTC)

This file holds the current state only. The handoff as it stood through the
154th turn is frozen in `records/archive/HANDOFF-through-turn-154.md`, and
Git keeps the rest. When state changes, replace the entry; do not append
history.

## Fast resume

Since 2026-11-27 the Project Manager does the routine cross-repository work
itself (`PMD-20261127-001`). It starts owner sessions, checks their results,
backs up private repositories where their own rules allow it, and pushes
the two coordination repositories at the end of each turn. It brings you
only the decisions that are yours, and the safe default applies while one
is unanswered.

### Needs you

Nothing. Your three answers of 2026-11-27 are carried out, and no open
request needs a decision from you now.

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

### Overall position

| Area | State |
| --- | --- |
| This turn (156, on `l1`) | You said `"publish both, is-security yes, back up both."`, which the Project Manager read as the three phrases it had offered, the middle one as `os-security yes` (`PMD-20261127-003`). It published the local commits of provenance-review (7) and threat-modeler (3) after the publication gate's check passed for each; backed up communications and Helium to their private remotes, once; and ran three OS-security sessions and one analysis-workbook session, all verified: your HotSoS link catalog of 2026-11-02 is committed as it stood (the Project Manager's reading of your yes; you may amend or revert it), the tasking startup and the publication gate are adopted, and 58 research pointers are triaged (55 recorded, three of them after the workbook corrected their locators, 1 already present, 2 declined: your two private decks, which have no public copy). The workbook session also checked the two decks' recorded hashes; one was wrong and is corrected. Everything is backed up to the private remotes. |
| Coordination repositories | The Project Manager pushes both at the end of each turn: this repository (public, only after the gate check passes) and the parent (private). |
| Open requests | 10, down from 36 two turns ago. None needs a decision from you now. |
| Beryllium | Your own working repository; a session is open there. The Project Manager watches it by lock-free status only, starts nothing in it, and writes nothing. |
| Assurance wording | Beryllium is accepted through R7. R8-H0 is a committed candidate and is not accepted. H1-H4 are not authorized. K3 hardware is `NOT RUN`. Helium is a review-and-test proof of concept, not formally verified or hardware validated. Beryllium's own records describe its later stages; Project Manager records do not adopt them. |

### One recommended next action

Nothing is required. When the cap-talk archive owners reply, tell the
Project Manager, and it runs `PMR-052` and the two requests behind it.

### Minimal restart commands

From `project-manager/`:

```sh
bash ./scripts/inspect-components.sh status
bash ./scripts/inspect-components.sh registry-check
bash ./scripts/owner-auto.sh sessions
bash ./scripts/pull-queues.sh list
bash ./scripts/project-tasking.sh check
bash ./scripts/validate-pm.sh
```

Then, under `PMD-20261127-001`: verify any owner return, run
`bash ./scripts/owner-auto.sh run <component> <PMR-NNN>` for requests that
are ready, back up private results with
`bash ./scripts/owner-auto.sh push <component>` where the component's own
rules allow it (`PMD-20261127-002`), commit, and push both coordination
repositories after the gate check.

## Pending coordination

`outbox/component-requests.md` is authoritative. Open requests, by what
they wait on:

| Waiting on | Requests |
| --- | --- |
| The cap-talk archive owners' reply to you | `PMR-052` (OS-security), then `PMR-053` (XRV), then `PMR-054` (workbook). Tell the Project Manager when they reply. |
| Beryllium's own sessions | `PMR-143` and `PMR-157` (P2), `PMR-155` and `PMR-156` (P4); a Beryllium session picks them up with `check Project Manager tasking` |
| Your optional approval (`approve the eight`) | `PMR-165` (eight proposed CHERI notes references) |
| Parked ideas (`schedule rvv`, `schedule oss alignment`) | `PMR-125` (an RVV investigation), `PMR-076` (an OSS-alignment skill) |

## Components

Observed state is in `../COMPONENTS.md`; rules and commands for each are in
`components/`.

| Component | Remote | Now |
| --- | --- | --- |
| `project-manager` | public | This repository. Pushed each turn after the gate check. |
| parent workspace | private | Pushed each turn. `beryllium-cheri/` is unregistered and ignored. |
| `beryllium-hypervisor` | private | Your session is open; nothing started or written there. Four requests wait for its own sessions. |
| `helium-te-poc` | private review line; its `public` remote is never pushed by the Project Manager | Level with its private remote after your `back up both`. Its handoff still bars an automated push, so the next backup needs your word. |
| `analysis-workbook` | private; its `public` remote is push-disabled | On `main`, level with its remote. One commit on the local branch `public-candidate/analysis-workbook-framework` is on no remote. |
| `threat-modeler` | public | Level with its remote after your `publish both`. The model run stays paused. |
| `provenance-review` | public | Level with its remote after your `publish both`. |
| `security-reviewer` | public | Level with its remote. Nothing open. |
| `communications` | private | Level with its remote after your `back up both`. Its rule still needs your word for each push. |
| `cheri-riscv-notes` | private | Level with its remote. Eight proposed references wait for your optional approval. |
| `cheri-hypervisor-research` (XRV) | private | Level with its remote. Publication stays blocked on your disclosure decision. |
| `formal-verification-research` | private | Level with its remote. Your `inbox.txt` is untouched. |
| `osr-claude` (OS-security) | private | Sessions run under your yes. Tasking startup and gate adopted; 55 pointers recorded and 2 declined; level with its remote. Your HotSoS link catalog is committed as it stood. Your `inbox.txt` is untouched and unopened. The cap-talk request waits for the archive owners. |

## Standing rules

- **Automation:** `PMD-20261127-001`. The Project Manager starts owner
  sessions with `scripts/owner-auto.sh`, never in Beryllium. It pushes the
  coordination repositories without asking, and private component backups
  where the component's own rules allow it: not communications or Helium
  without your word for that push (`PMD-20261127-002`). Say
  `stop automation` to end it.
- **OS-security:** you said yes on 2026-11-27 to Project Manager-run
  sessions there and to private backups of their results
  (`PMD-20261127-003`). Its restricted material is never opened. Say
  `stop os-security` to end it.
- **Still yours, each time:** a component push to a public remote, a force
  push, a tag, a new remote or repository, a visibility change, and every
  publication.
- **One model:** `claude-opus-5.5` / `max` / `long_context` for every agent
  and session (`PMD-20261006-001`). The user-level hook injects those values
  through `modifiedArgs` and denies `run_dynamic_workflow`; its read-only
  check last passed on `l1` on 2026-11-16. Reinstall it only while sessions
  are idle (`PMD-20260930-003`).
- **Publication gate:** every public push passes
  `scripts/publication-gate.py` (`PMD-20261108-001`); it is installed on
  `l1`, and its setup check last passed on 2026-11-16. One model family is
  non-public and is `unlisted` in public text (`PMD-20261126-001`).
- **Workstation:** `l1` is canonical (`PMD-20261115-001`).
- **Project Manager writes in components:** only the three carry classes of
  `PMD-20260904-003`; never Beryllium, Helium, an `inbox/`, or the
  restricted OS-security material. It never switches, creates, or deletes a
  component branch.

## Open human gates

Each stays open until you decide; the Project Manager never grants or
infers one.

- **Publication:** every push of a component to a public remote needs your
  word for that push (`PMD-20261125-002` for provenance-review,
  `PMD-20261116-002` for threat-modeler). Your `publish both` of 2026-11-27
  is used up.
- **OS-security:** its restricted material is never opened; redistribution
  of the two private decks (`PMQ-101`, `PMQ-102`) is undecided.
- **CHERI notes:** D4 approval before a reference enters the bibliography
  (`PMR-165-Q01`), and D5 for licensing, redistribution, and publication.
- **XRV:** disclosure of its existing content and history; publication is
  blocked until you decide.
- **Analysis workbook:** publication is deferred; both of its repositories
  are private.
- **Helium:** public release is blocked; `PMR-145-Q01` is parked with its
  default.
- **Threat model:** the run is paused at your request; no risk is accepted.
- **Beryllium:** acceptance beyond R7, H1-H4, and K3 hardware results are
  yours, recorded by you in Beryllium.
- **Everywhere:** acceptance, approval, sign-off, licensing, redistribution,
  release, formal verification, and hardware validation.

## Where things are

- Requests: `outbox/component-requests.md`. Queue ledger: `queue/LEDGER.md`.
- What only you can do: `outbox/OWNER-RUNBOOK.md`.
- Decisions: `records/decisions/`. Frozen history: `records/archive/`.
- Owner session logs: ignored `scratch/owner-auto/`, one directory for each
  run.
- Registry of observed state: `../COMPONENTS.md`.
