# Beryllium Project Manager handoff

**Last updated:** 2026-12-16 (UTC)

This file holds the current state only. The handoff as it stood through the
154th turn is frozen in `records/archive/HANDOFF-through-turn-154.md`, and
Git keeps the rest. When state changes, replace the entry; do not append
history.

## Fast resume

Since 2026-11-27 the Project Manager does the routine cross-repository work
itself (`PMD-20261127-001`). It starts owner sessions, checks their results,
backs up private repositories where their own rules allow it, and normally
pushes the two coordination repositories at the end of each turn. It brings you
only the decisions that are yours, and the safe default applies while one
is unanswered. This turn both coordination-repository pushes are held: publishing the
private parent before the public Project Manager commit would leave it
pointing at an unavailable public revision. The retirement archive remains
local until you say `publish retirement`.

**Coordination push hold:** active (`PMD-20261215-001`).

### Needs you

The safe defaults apply unless you choose otherwise:

- `publish retirement` allows the Project Manager to publish the retirement
  commit and archive paths; the private parent follows after that public
  commit is available. Default: keep both pushes held and the archive local.
- User-level governance needs a human-run reinstall and check:
  `bash ./project-manager/scripts/beryllium-governance.sh install && bash ./project-manager/scripts/beryllium-governance.sh check`
  from the workspace root, only while governed sessions are idle
  (`PMD-20260930-003`). This is not a Project Manager action. Default: the
  previously installed hook may still cover the retired path; use explicit
  `claude-opus-5.5` / `max` / `long_context` until the human-run check passes.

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
| This turn (160, on `l1`) | You directed CHERI-RISC-V notes to leave Beryllium Project Manager coordination and move to `agentic-os-research`. The Project Manager removed its registration, card, and workspace link; archived standalone records locally; and removed its obsolete PM backup helper. No notes-repository write, owner session, component commit, or component push occurred. `pull-queues.sh check` also finds unledgered analysis-workbook rows `PMQ-161` through `PMQ-166`; these are unrelated and remain for ledger-first triage. |
| Coordination repositories | The parent is private and normally pushed each turn. Its push is held with the public Project Manager push: the parent must not record a PM commit unavailable from the public remote. Both remain local until `publish retirement` (`PMD-20261215-001`). |
| Open requests | 6. None needs you. |
| Beryllium | Clean at `a6bf3cb` on `beryllium/mvp-s3d-plan`, with an active session observed. The Project Manager starts nothing there and writes nothing. |
| Assurance wording | Beryllium is accepted through R7. R8-H0 is a committed candidate and is not accepted. H1-H4 are not authorized. K3 hardware is `NOT RUN`. Helium is a review-and-test proof of concept, not formally verified or hardware validated. Beryllium's own records describe its later stages; Project Manager records do not adopt them. |

### One recommended next action

The next Project Manager turn should ledger-triage the six unledgered
analysis-workbook queue rows (`PMQ-161` through `PMQ-166`). This retirement
turn did not change those unrelated rows. Nothing is due from you. In
Beryllium, `PMR-156` remains waiting until the capability trigger is reviewed;
the generated tasking views are stale after this turn's SOT edits and must be
regenerated and checked after the Project Manager commit.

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
rules allow it (`PMD-20261127-002`), and commit. Push the private parent
under the standing direction; do not push the public Project Manager
repository while the local CHERI-notes archive is present
(`PMD-20261215-001`).

## Pending coordination

`outbox/component-requests.md` is authoritative. Open requests and queue
blockers, by what they wait on:

| Waiting on | Requests |
| --- | --- |
| Project Manager ledger-first queue triage; `pull-queues.sh check` currently fails because these rows are unledgered | Analysis-workbook `PMQ-161` through `PMQ-166` |
| The cap-talk archive owners' reply to you | `PMR-052` (OS-security), then `PMR-053` (XRV), then `PMR-054` (workbook). Tell the Project Manager when they reply. |
| Beryllium's own sessions | `PMR-156` (P4): if the capability and type-enforcement trigger is reviewed, consider the workbook's capability-verification checklist (`CRQ-006`). |
| Parked ideas (`schedule rvv`, `schedule oss alignment`) | `PMR-125` (an RVV investigation), `PMR-076` (an OSS-alignment skill) |

## Components

Observed state is in `../COMPONENTS.md`; rules and commands for each are in
`components/`.

| Component | Remote | Now |
| --- | --- | --- |
| `project-manager` | public | This repository. Push held while the local CHERI-notes archive remains unpushed (`PMD-20261215-001`). |
| parent workspace | private | Normally pushed each turn; held with the Project Manager commit until `publish retirement`, to avoid pointing at an unavailable public PM revision. `beryllium-cheri/` is unregistered and ignored. |
| `beryllium-hypervisor` | private | Clean at `a6bf3cb`; an active session is observed. Nothing is started or written there by the Project Manager. |
| `helium-te-poc` | private review line; its `public` remote is never pushed by the Project Manager | Level with its private remote. Its handoff now admits the Project Manager's backup of `for-review`, on your `always back up both`. |
| `analysis-workbook` | private; its `public` remote is push-disabled | Clean on `main` at `9d3b6df`, level with its last-fetched remote. |
| `threat-modeler` | public | Level with its remote. The model run stays paused. |
| `provenance-review` | public | Level with its remote at `9244460`: its model text follows the SOP, published on your `publish sop`. |
| `security-reviewer` | public | Dirty at `b4497e5`; the Project Manager has not inspected or touched the worktree changes. |
| `communications` | private | Dirty at `7a405d9`; the Project Manager has not inspected or touched the worktree changes. Every submission, pull request, and email stays yours. |
| `cheri-hypervisor-research` (XRV) | private | Level with its remote. Publication stays blocked on your disclosure decision. |
| `formal-verification-research` | private | Dirty `main` at `501467d`; the Project Manager did not inspect or touch the worktree changes. |
| `osr-claude` (OS-security) | private | Dirty `main` at `f5e24e6`; the Project Manager did not inspect the worktree changes or access restricted sources. The cap-talk request waits for the archive owners. |

## Standing rules

- **Automation:** `PMD-20261127-001`. The Project Manager starts owner
  sessions with `scripts/owner-auto.sh`, never in Beryllium. It pushes the
  coordination repositories without asking except while the retirement hold
  is active; private component backups remain limited to registered
  components and component rules (`PMD-20261127-002`). CHERI-RISC-V notes
  is retired from sessions and backups. Both coordination pushes remain
  held until `publish retirement` (`PMD-20261215-001`).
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
  reinstalled it on `l1` at 2026-12-01T21:58Z with no other session running, and its `check` passed.
  That install predates this turn's removal of the notes symlink, so the
  installed hook may still cover the retired path. Reinstall and check only
  while governed sessions are idle (`PMD-20260930-003`); until then use
  explicit `claude-opus-5.5` / `max` / `long_context`.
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
