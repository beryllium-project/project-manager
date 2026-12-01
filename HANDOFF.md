# Beryllium Project Manager handoff

**Last updated:** 2026-12-01 (UTC)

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

Nothing. Each of these is optional, with no deadline, and its safe default
already applies:

- `sop everywhere` raises one request for each of the seven repositories
  without one (threat-modeler, analysis-workbook, Helium,
  formal-verification, OS-security, and both CHERI repositories), so that
  their own instructions state the review duties: a different model family
  for code and security reviews, and one review round for complex coding
  and planning. Default: they stay as they are; nothing in them
  contradicts the SOP, and the hook governs their task launches.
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

### Overall position

| Area | State |
| --- | --- |
| This turn (159, on `l1`) | You reinstalled the model hook at 21:58Z with no other session running, and its `check` passed, so the reinstalled hook now admits the models that the multi-model SOP (`PMD-20261201-001`) names, each at its maximum, when a launch names them. Your Beryllium session closed clean at `f24e162`, and the Project Manager verified and closed its four returns: `PMR-143` (publication gate adopted), `PMR-177` (model and review text aligned, with no more hook edits), `PMR-155` (the workbook's device-handoff checklist used in M14's planning), and `PMR-157`, whose answer, S7-A4 of the release step 7 plan that Beryllium's records show you accepted, satisfies the request: the internal copies stay private and are never published as they are, and the records repository is built without any entry and audited before its first push. It raised `PMR-178` so that the workbook's owner would receive that use report and mirror `CRQ-005` and `CRQ-006`, ran that session unattended, verified it, closed the request, and backed up the workbook (`b370c5e..437de98`, private). |
| Coordination repositories | The Project Manager pushes both at the end of each turn: this repository (public, only after the gate check passes) and the parent (private). |
| Open requests | 6. None needs you. |
| Beryllium | Your own working repository, clean at `f24e162` and equal to its private records branch. A session at the workspace root takes up Beryllium owner work after this turn; its tasking shows one request, `PMR-156` (P4). The Project Manager starts nothing there and writes nothing. |
| Assurance wording | Beryllium is accepted through R7. R8-H0 is a committed candidate and is not accepted. H1-H4 are not authorized. K3 hardware is `NOT RUN`. Helium is a review-and-test proof of concept, not formally verified or hardware validated. Beryllium's own records describe its later stages; Project Manager records do not adopt them. |

### One recommended next action

None is due from you. In Beryllium, the root session's `check Project
Manager tasking` now shows only `PMR-156`, which waits until the
capability trigger is reviewed.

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
| Beryllium's own sessions | `PMR-156` (P4): if the capability and type-enforcement trigger is reviewed, consider the workbook's capability-verification checklist (`CRQ-006`). |
| Parked ideas (`schedule rvv`, `schedule oss alignment`) | `PMR-125` (an RVV investigation), `PMR-076` (an OSS-alignment skill) |

## Components

Observed state is in `../COMPONENTS.md`; rules and commands for each are in
`components/`.

| Component | Remote | Now |
| --- | --- | --- |
| `project-manager` | public | This repository. Pushed each turn after the gate check. |
| parent workspace | private | Pushed each turn. `beryllium-cheri/` is unregistered and ignored. |
| `beryllium-hypervisor` | private | Clean at `f24e162`, equal to its private records branch. Your root session takes up its owner work after this turn; nothing is started or written there by the Project Manager. One request, `PMR-156`, waits for its sessions. |
| `helium-te-poc` | private review line; its `public` remote is never pushed by the Project Manager | Level with its private remote. Its handoff now admits the Project Manager's backup of `for-review`, on your `always back up both`. |
| `analysis-workbook` | private; its `public` remote is push-disabled | On `main` at `437de98`, level with its remote after this turn's `PMR-178` backup. One commit on the local branch `public-candidate/analysis-workbook-framework` is on no remote. |
| `threat-modeler` | public | Level with its remote. The model run stays paused. |
| `provenance-review` | public | Level with its remote at `9244460`: its model text follows the SOP, published on your `publish sop`. |
| `security-reviewer` | public | Level with its remote at `b4497e5`: your commit of its SOP change, published on your `publish sop`. |
| `communications` | private | Level with its remote at `7a405d9`. It now holds one staged, uncommitted file, `talks/fosdem-2027/submitted.txt`, which the Project Manager has not opened or touched; it is not backed up until committed. Every submission, pull request, and email stays yours. |
| `cheri-riscv-notes` | private | Level with its remote. The eight references you approved are in its bibliography as metadata-only entries; D5 stays open. |
| `cheri-hypervisor-research` (XRV) | private | Level with its remote. Publication stays blocked on your disclosure decision. |
| `formal-verification-research` | private | Level with its remote. Your `inbox.txt` is untouched. |
| `osr-claude` (OS-security) | private | Sessions run under your yes. Level with its remote. Your `inbox.txt` is untouched and unopened. The cap-talk request waits for the archive owners. |

## Standing rules

- **Automation:** `PMD-20261127-001`. The Project Manager starts owner
  sessions with `scripts/owner-auto.sh`, never in Beryllium. It pushes the
  coordination repositories without asking, and private component backups
  where the component's own rules allow it (`PMD-20261127-002`).
  Communications and Helium changed their own push rules on your
  `always back up both` (`PMD-20261127-004`), so they are backed up like
  the others. Say `stop automation` to end it, or `stop private backups`
  for that part.
- **OS-security:** you said yes on 2026-11-27 to Project Manager-run
  sessions there and to private backups of their results
  (`PMD-20261127-003`). Its restricted material is never opened. Say
  `stop os-security` to end it.
- **Still yours, each time:** a component push to a public remote, a force
  push, a tag, a new remote or repository, a visibility change, and every
  publication.
- **Models:** `PMD-20261201-001`. The default is `claude-opus-5.5` /
  `max` / `long_context`; the models the record names may run, each at its
  maximum effort and context, when you or a repository's own settings ask;
  mechanical tasks default to `gpt-6-luna`; code and security reviews
  default to a different model family; complex coding and planning get one
  review round. The user-level hook fills missing values through
  `modifiedArgs`, so another model runs only when the launch names it; it
  denies a model the record does not name, any effort or context tier
  other than the model's maximum, and in-scope `run_dynamic_workflow`. You
  reinstalled it on `l1` at 2026-12-01T21:58Z with no other session
  running, and its `check` passed; reinstall again only while governed
  sessions are idle (`PMD-20260930-003`).
- **Publication gate:** every public push passes
  `scripts/publication-gate.py` (`PMD-20261108-001`); it is installed on
  `l1`, and its setup check last passed on 2026-11-16. A non-public model
  is `unlisted` in public text, with nothing else said about it
  (`PMD-20261126-001`).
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
  `PMD-20261116-002` for threat-modeler).
- **OS-security:** its restricted material is never opened; redistribution
  of the two private decks (`PMQ-101`, `PMQ-102`) is undecided.
- **CHERI notes:** D4 approval before any further reference enters the
  bibliography (your `approve the eight` covered those eight only,
  `PMD-20261127-004`), and D5 for licensing, redistribution, and
  publication.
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
