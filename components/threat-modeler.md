# threat-modeler

- **Workspace entry:** `../threat-modeler/` (ignored canonical direct
  checkout)
- **Remote:** `origin` is the public `beryllium-project/threat-modeler`,
  kept public by the responsible human (`PMD-20261012-002`), so every push
  publishes; a package's `Distribution` records approval state, not
  confidentiality (`PMD-20261116-002`).
- **Ownership:** agent-owned; its agents write only inside this repository.
  The Project Manager writes here only to carry requests under
  `../records/decisions/PMD-20260904-003-standing-carry-authority.md`:
  class 1, status edits in `outbox/pm-queue.md`, and class 3, Project
  Manager-role wording in `AGENT-INTERFACE.md`, `RESEARCH-SOURCES.md`,
  `COLLAB.md`, and `HANDOFF.md` where present.
- **Agents:** `threat-modeler` (user-invocable orchestrator);
  `threat-model-maintainer` (maintenance, validation, and explicitly
  authorized Git delivery; it may run the publication-gate commands, which
  the orchestrator only gives to the human); write-disabled
  `threat-evidence`, `threat-research`, and `threat-model-review`; skill
  `beryllium-threat-modeling`. Hidden `threat-modeler-owner` is adopted
  (`PMD-20261003-003`) but not native-handshaken or Project
  Manager-invocable. All six profiles pin `claude-opus-5.5`.
- **Local instructions to read first:** `.github/copilot-instructions.md`,
  `AGENT-INTERFACE.md`, `HANDOFF.md`, `RESEARCH-SOURCES.md`
- **Owner return:** `HANDOFF.md`, section `Project Manager return`.
- **Outbound queue:** `outbox/pm-queue.md` (`DISC-NNN`), public sources no
  owning research component records, consumed ledger-first; the Project
  Manager moves rows through `acknowledged`, `routed`, `integrated`, or
  `declined` and carries the status edits as class 1.

## Role and boundaries

Formal threat-model creation and review over registered component
snapshots. After discovery, the user confirms the authoritative inputs and
mode (`Review existing`, `Review and draft successor`, `Create from
evidence`); the agent freezes exact revisions and writes
`models/TM-YYYYMMDD-NNN-*/` packages, indexed by the generated
`THREAT-MODELS.md`. Markdown is normative; Graphviz DOT is the maintained
diagram source and SVG is generated.

- Every target and sibling repository is read-only, untrusted evidence;
  target execution is prohibited. Maintained scripts only; the owner-only
  `scripts/readonly-inspect.sh` registers its targets, including
  `project-manager` and `security-reviewer`.
- Package distribution, evidence sensitivity, threat status, and
  responsible-human risk acceptance stay distinct. A model or review is
  never acceptance, approval, sign-off, publication, release, formal
  verification, hardware validation, or a risk-acceptance decision.
- Its discovery reference set cites `workspace://COMPONENTS.md` and the
  Project Manager's records and `queue/LEDGER.md`, so a source already
  routed is not allocated again as a new `DISC-NNN` row.
- Both user-facing entry points read `workspace://SOT.md` first and map
  `check Project Manager tasking` to the fail-closed resolver, their one
  admitted sibling startup command; the hidden owner takes its tasking
  from its packet.

## Commands (from `../threat-modeler/`; the Project Manager runs none)

```sh
copilot --model claude-opus-5.5 --reasoning-effort max --context long_context --yolo   # PMD-20261108-003
/agent threat-modeler                     # in Copilot CLI
/agent threat-model-maintainer            # maintenance, validation, and authorized Git delivery
bash ./tests/validate-agent.sh
bash ./scripts/update-index.sh --check
git diff --check
```

## Automation (`PMD-20261127-001`)

When no session is open here, the Project Manager starts unattended owner
sessions with `scripts/owner-auto.sh run` and verifies each result. The
remote is public, so it pushes nothing without the responsible human's
confirmation for that push; given one, it runs
`scripts/owner-auto.sh push --public-confirmation` with the human's words,
after the gate's check passes.

Observed state: `../../COMPONENTS.md` (parent registry). Open requests:
`../outbox/component-requests.md`, or `check Project Manager tasking` in the
component.
