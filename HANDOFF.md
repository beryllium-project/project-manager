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

- **Reinstall the model hook** after your Beryllium session closes, while
  no other Copilot session is working. Why: the hook installed on `l1`
  still enforces the old one-model rule, so it denies every task that names
  another model the new SOP admits (`PMD-20261201-001`); only you install
  user-level configuration; and Beryllium's own session rule edits that
  hook before each review launch, checked against the old copy. One line,
  from the workspace root:
  `bash ./project-manager/scripts/beryllium-governance.sh install && bash ./project-manager/scripts/beryllium-governance.sh check`.
  Then begin your next Beryllium session with `check Project Manager
  tasking`, so that `PMR-177` retires that per-launch edit before any
  review launch; if a review launch ran first, run the `check` half again
  and reinstall if it fails. Default: the old hook stays, and in-scope
  task launches stay on `claude-opus-5.5`.
- **Commit security-reviewer's SOP change** (`PMR-174-Q01`). Why: its
  owner session made and validated it (621 checks pass, and the gate's scan
  finds no denylisted term), but that repository's rules leave every Git
  command to you. After looking over `git diff` there, one line from the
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
| This turn (158, on `l1`) | You relaxed the model rule (`PMD-20261201-001`): `claude-opus-5.5` / `max` / `long_context` stays the default; the models the record names may run, each at its maximum, when you or a repository's own settings ask; `gpt-6-luna` is the default for mechanical tasks; code and security reviews default to a different model family; complex coding and planning get one review round. The Project Manager changed its hook, installer, tests, and documents, and asked four components to align their text (`PMR-174`..`PMR-177`). The owner sessions it started brought communications (backed up to its private remote, with your own commit `314fb89`, the FOSDEM 2027 RISC-V devroom proposal draft) and provenance-review (local; its remote is public) in line; security-reviewer's change waits for your commit, and Beryllium's for its own session. |
| Coordination repositories | The Project Manager pushes both at the end of each turn: this repository (public, only after the gate check passes) and the parent (private). |
| Open requests | 11. The hook reinstall and the security-reviewer commit above need you. |
| Beryllium | Your own working repository; a session is open there, clean at `1a7519e`. The Project Manager starts nothing in it and writes nothing; this turn it read its instructions and handoff only. |
| Assurance wording | Beryllium is accepted through R7. R8-H0 is a committed candidate and is not accepted. H1-H4 are not authorized. K3 hardware is `NOT RUN`. Helium is a review-and-test proof of concept, not formally verified or hardware validated. Beryllium's own records describe its later stages; Project Manager records do not adopt them. |

### One recommended next action

Reinstall the model hook after your Beryllium session closes (Needs you).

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
| Beryllium's own sessions | `PMR-143` and `PMR-157` (P2), `PMR-177` (P3), `PMR-155` and `PMR-156` (P4); a Beryllium session picks them up with `check Project Manager tasking`. Its handoff at `1a7519e` reports `PMR-143` completed, `PMR-155` done, and `PMR-157` partial, and holds `PMR-177` for your order, editing no hook meanwhile; the Project Manager verifies those returns once that session closes. |
| Your commit in security-reviewer (Needs you) | `PMR-174` |
| Parked ideas (`schedule rvv`, `schedule oss alignment`) | `PMR-125` (an RVV investigation), `PMR-076` (an OSS-alignment skill) |

## Components

Observed state is in `../COMPONENTS.md`; rules and commands for each are in
`components/`.

| Component | Remote | Now |
| --- | --- | --- |
| `project-manager` | public | This repository. Pushed each turn after the gate check. |
| parent workspace | private | Pushed each turn. `beryllium-cheri/` is unregistered and ignored. |
| `beryllium-hypervisor` | private | Your session is open; nothing started or written there. Five requests wait for its own sessions. |
| `helium-te-poc` | private review line; its `public` remote is never pushed by the Project Manager | Level with its private remote. Its handoff now admits the Project Manager's backup of `for-review`, on your `always back up both`. |
| `analysis-workbook` | private; its `public` remote is push-disabled | On `main`, level with its remote. One commit on the local branch `public-candidate/analysis-workbook-framework` is on no remote. |
| `threat-modeler` | public | Level with its remote. The model run stays paused. |
| `provenance-review` | public | Two local commits ahead of its remote, at `9244460`: its model text now follows the SOP. Pushing publishes, so they wait for your word (`publish sop`). |
| `security-reviewer` | public | At `015c561`, with the validated, uncommitted SOP change in ten paths waiting for your commit (Needs you). The Project Manager writes nothing there meanwhile. |
| `communications` | private | Level with its remote at `7a405d9`: its instructions now follow the SOP, and the Project Manager backed that up with your own commit `314fb89`. Every submission, pull request, and email stays yours. |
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
  other than the model's maximum, and in-scope `run_dynamic_workflow`. The
  copy installed on `l1` predates this SOP, so its check fails and it
  admits only `claude-opus-5.5` until you reinstall it while sessions are
  idle (`PMD-20260930-003`; Needs you).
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
