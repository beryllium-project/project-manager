# Beryllium Project Manager handoff

**Last updated:** 2026-12-18 (UTC)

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

Nothing is due. Each of these is optional, with no deadline, and its safe
default already applies:

- Reinstall and check the governance hook while governed sessions are
  idle; see `outbox/OWNER-RUNBOOK.md`. The Beryllium session has closed,
  so once this Project Manager session is idle none is known open. Until
  you reinstall and `check` passes, every task launch names
  `claude-opus-5.5` / `max` / `long_context` explicitly, so neither
  `gpt-6.3-astra` nor any other listed alternative runs, and reviews stay
  on that model. Default: leave the current hook in place.
- security-reviewer's `HANDOFF.md` holds an uncommitted change that
  predates `PMR-180` (the file says it was last updated 2026-12-14). Its
  agents may not run Git, so only you can commit or discard it; see
  `outbox/OWNER-RUNBOOK.md`. Default: `PMR-180` waits, and no session
  starts there.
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
| This turn (164, on `l1`) | On your `align model lists` and `route osr observation` (2026-12-18), the Project Manager raised `PMR-180`..`PMR-183` and ran three unattended owner sessions. Communications (`PMR-182`) and provenance-review (`PMR-181`) now admit `gpt-6.3-astra` in their own instructions and tests; communications is backed up (`7a405d9..2f2bd9f`), with your earlier staged change still staged; provenance-review (`27ebb98`) waits for your word to publish. OS-security (`PMR-183`) characterized the observation in its private return (`ae0804d`, backed up): by the vendor's own public statements the items do not appear to be live production material, so the owner returns no disclosure question; any vendor contact or disclosure stays yours. `PMR-180` (security-reviewer) waits for you. On your word that the Beryllium session had closed, the Project Manager verified its `PMR-156` return and closed it; an unattended workbook session then recorded that completed-use report and moved `CRQ-006` to `completed` (`PMR-184`, `5c69c16`, backed up). |
| Coordination repositories | The Project Manager pushes both at the end of each turn: this repository (public, only after the gate check passes) and the parent (private). |
| Open requests | 6. One waits for you (`PMR-180`). |
| Beryllium | Clean at `877733e` on `beryllium/mvp-s3d-plan` at 2026-12-18T20:34:15Z, with its records branch level with the private `origin`. You reported its session closed (2026-12-18), and none was observed. No Beryllium request is open. The Project Manager starts nothing there and writes nothing. |
| Assurance wording | Beryllium is accepted through R7. R8-H0 is a committed candidate and is not accepted. H1-H4 are not authorized. K3 hardware is `NOT RUN`. Helium is a review-and-test proof of concept, not formally verified or hardware validated. Beryllium's own records describe its later stages; Project Manager records do not adopt them. |

### One recommended next action

The next Project Manager turn refreshes the workbook card and roster and
checks the formal-verification card (the pending item below), and starts
the `PMR-180` session once security-reviewer's earlier handoff change is
committed or discarded. Nothing is due from you.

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
repositories: this one after the gate check, and the parent only after that
push succeeds and the gate reports the parent's remote private
(`PMD-20261216-002`).

## Pending coordination

`outbox/component-requests.md` is authoritative. Open requests and queue
blockers, by what they wait on:

| Waiting on | Requests |
| --- | --- |
| You: the earlier uncommitted change in security-reviewer's `HANDOFF.md` | `PMR-180` (P3): the `gpt-6.3-astra` model-list alignment there. |
| Project Manager card and roster refresh (found by the 162nd turn's audit) | `AGENT-ROSTER.md` and `components/analysis-workbook.md` omit the workbook's skills `journal-venue-scan`, `full-text-paper-review`, and `inaccessible-resource-retrieval` and its generated `SECURITY-TOPICS.md` and `INACCESSIBLE-RESOURCES.md`; `components/formal-verification-research.md` names a `sources/bibliography.md` section, "Routed pointers awaiting owner triage", that the component's working tree lacks (its committed state is unknown). |
| The cap-talk archive owners' reply to you | `PMR-052` (OS-security), then `PMR-053` (XRV), then `PMR-054` (workbook). Tell the Project Manager when they reply. |
| Parked ideas (`schedule rvv`, `schedule oss alignment`) | `PMR-125` (an RVV investigation), `PMR-076` (an OSS-alignment skill) |

## Components

Observed state is in `../COMPONENTS.md`; rules and commands for each are in
`components/`.

| Component | Remote | Now |
| --- | --- | --- |
| `project-manager` | public | This repository. Pushed each turn after the gate check. |
| parent workspace | private | Pushed each turn. `beryllium-cheri/` is unregistered and ignored. |
| `beryllium-hypervisor` | private | Clean at `877733e`; you reported its session closed on 2026-12-18. Nothing is started or written there by the Project Manager. |
| `helium-te-poc` | private review line; its `public` remote is never pushed by the Project Manager | Level with its private remote. Its handoff now admits the Project Manager's backup of `for-review`, on your `always back up both`. |
| `analysis-workbook` | private; its `public` remote is push-disabled | Clean on `main` at `5c69c16`, level with its private remote after the `PMR-184` backup. |
| `threat-modeler` | public | Level with its remote. The model run stays paused. |
| `provenance-review` | public | Clean `main` at `27ebb98`, 2 ahead of its public remote with the `PMR-181` model-list change and return; the push waits for your word (`publish provenance-review`). |
| `security-reviewer` | public | Dirty at `b4497e5`: an uncommitted change to `HANDOFF.md` that predates `PMR-180`; the Project Manager has not touched it. Its agents may not run Git, so its commits are yours. |
| `communications` | private | `main` at `2f2bd9f`, level with its private remote after the `PMR-182` backup; your earlier staged change is still staged and uncommitted, untouched. Every submission, pull request, and email stays yours. |
| `cheri-hypervisor-research` (XRV) | private | Level with its remote. Publication stays blocked on your disclosure decision. |
| `formal-verification-research` | private | Dirty `main` at `501467d`; the Project Manager did not inspect or touch the worktree changes. |
| `osr-claude` (OS-security) | private | `main` at `ae0804d`, level with its private remote after the `PMR-183` backup; its only uncommitted entries are two untracked items that predate this turn's sessions, unopened. Restricted sources were not accessed. The cap-talk request waits for the archive owners. |

## Standing rules

- **Automation:** `PMD-20261127-001`. The Project Manager starts owner
  sessions with `scripts/owner-auto.sh`, never in Beryllium. It pushes the
  coordination repositories without asking, and private backups of
  registered components where their own rules allow it (`PMD-20261127-002`).
  CHERI-RISC-V notes is retired from sessions and backups.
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
  last reinstalled and checked it on `l1` at 2026-12-16T01:18Z, after the
  notes symlink was removed, and reported it done; the installed
  configuration no longer names the retired path (`PMD-20261216-001`). The
  repository hook has changed since that install, so `check` is expected
  to print `FAIL governance hook SHA-256 drift detected` until reinstall;
  its `hook configuration` line should still pass. Until `check` passes,
  every launch names `claude-opus-5.5` / `max` / `long_context`
  explicitly, review rounds included (`PMD-20261201-001` disposition 7).
  Running sessions keep their original matcher and environment but can
  execute a replaced hook script on the next matching call. Reinstall
  and check only while governed sessions are idle (`PMD-20260930-003`).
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
