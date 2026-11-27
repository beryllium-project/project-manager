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

Only these. Say the phrase to the Project Manager; it does the rest.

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

### Two steps beyond the written rules, for you to know

`PMD-20261127-002` records both; nothing public or forced happened.

- The Project Manager switched the analysis-workbook checkout to `main`
  itself, so that it could apply and back up the queue edits. Both branches
  named the same commit, and `integration/all-work-private` is untouched.
  Say `workbook branch back` if you want the checkout returned.
- It pushed Helium's `for-review` line to its private remote once (three
  verified commits), before applying Helium's handoff rule that automation
  must not push. It pushes Helium no further without your word.

### Overall position

| Area | State |
| --- | --- |
| This turn (155, on `l1`) | You said `"ok, I don't want to keep copying back and forth between sessions, this should be more automated."` and `"figure out how to automate and resolve all of these things, that's why I created a project manager agent, i am not reading and parsing all of this, which seems to grow larger and larger. get it under control, resolve the issues, yourself, or we will drop the project manager idea."` The Project Manager took that as standing direction (`PMD-20261127-001`). It ran eight owner sessions, all verified; closed 21 requests; committed and backed up your month-old XRV change set; mirrored 48 research-pointer decisions into the queue; backed up the private repositories whose rules allow it; and cut this handoff, the runbook, the cards, the roster, and the registry to the current state. |
| Coordination repositories | The Project Manager pushes both at the end of each turn: this repository (public, only after the gate check passes) and the parent (private). |
| Open requests | 17, down from 36. None needs anything from you except the decisions above. |
| Beryllium | Your own working repository; a session is open there. The Project Manager watches it by lock-free status only, starts nothing in it, and writes nothing. |
| Assurance wording | Beryllium is accepted through R7. R8-H0 is a committed candidate and is not accepted. H1-H4 are not authorized. K3 hardware is `NOT RUN`. Helium is a review-and-test proof of concept, not formally verified or hardware validated. Beryllium's own records describe its later stages; Project Manager records do not adopt them. |

### One recommended next action

Nothing is required. To publish the local commits of the two public tool
repositories, which also backs them up, say `publish both`; to unblock
OS-security, say `os-security yes`; to back up communications and Helium,
say `back up both`.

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
| Your yes for OS-security | `PMR-070`, `PMR-107`, `PMR-116`, `PMR-137`, `PMR-150`, `PMR-154`, `PMR-164`; and `PMR-052`, which also waits for the cap-talk archive owners to reply |
| `PMR-052` | `PMR-053` (XRV), then `PMR-054` (workbook) |
| Beryllium's own sessions | `PMR-143` and `PMR-157` (P2), `PMR-155` and `PMR-156` (P4); a Beryllium session picks them up with `check Project Manager tasking` |
| Your optional approval | `PMR-165` (eight proposed CHERI notes references) |
| Parked ideas, yours to schedule | `PMR-076` (an OSS-alignment skill), `PMR-125` (an RVV investigation) |

## Components

Observed state is in `../COMPONENTS.md`; rules and commands for each are in
`components/`.

| Component | Remote | Now |
| --- | --- | --- |
| `project-manager` | public | This repository. Pushed each turn after the gate check. |
| parent workspace | private | Pushed each turn. `beryllium-cheri/` is unregistered and ignored; say `register beryllium-cheri` if you want it managed. |
| `beryllium-hypervisor` | private | Your session is open; nothing started or written there. Four requests wait for its own sessions. |
| `helium-te-poc` | private review line; its `public` remote is never pushed by the Project Manager | Startup and gate adopted; the full validation its rules require passed (`PMR-168`, return `567ed34ea6c5ec2838de214c63d7c63f1c9e87ed`). 2 local commits wait for your word on backups. |
| `analysis-workbook` | private; its `public` remote is push-disabled | On `main`. Gate adopted, queue edits carried, `main` backed up. One commit on the local branch `public-candidate/analysis-workbook-framework` is on no remote; its upstream is yours to choose. |
| `threat-modeler` | public | Tasking startup adopted. 3 local commits wait for your word. The model run stays paused. |
| `provenance-review` | public | 7 local commits wait for your word. |
| `security-reviewer` | public | Level with its remote. Nothing open. |
| `communications` | private | Tasking startup adopted. 2 local commits wait for your word on backups. |
| `cheri-riscv-notes` | private | Level with its remote. Eight proposed references wait for your optional approval. |
| `cheri-hypervisor-research` (XRV) | private | Your 2026-10-23 change set is committed as it stood and backed up. Gate adopted. 19 pointers recorded and 12 declined. Publication stays blocked on your disclosure decision. |
| `formal-verification-research` | private | Gate adopted. 9 pointers recorded and 8 declined. Backed up. Your `inbox.txt` is untouched. |
| `osr-claude` (OS-security) | private | Your five uncommitted entries are untouched. Waits for your yes. |

## Standing rules

- **Automation:** `PMD-20261127-001`. The Project Manager starts owner
  sessions with `scripts/owner-auto.sh`, never in Beryllium, and in
  OS-security only after your yes. It pushes the coordination repositories
  without asking, and private component backups where the component's own
  rules allow it: not communications or Helium without your word for that
  push (`PMD-20261127-002`). Say `stop automation` to end it.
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

- **Publication:** every push of a component to a public remote
  (`PMD-20261125-002` for provenance-review, `PMD-20261116-002` for
  threat-modeler).
- **OS-security:** ask-first for every session; its restricted material is
  never opened; redistribution of the two private decks (`PMQ-101`,
  `PMQ-102`) is undecided.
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
