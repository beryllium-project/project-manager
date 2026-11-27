# Generated component tasking views

`outbox/component-requests.md` remains the only authoritative outbound request
surface. Files beside this README are ignored, local generated projections for
component startup discovery; never edit or commit them.

`../SOT.md` is the project-wide topology and workstation-status anchor. Each
generated view records `workspace://SOT.md` and its SHA-256. `generate`
requires the anchor to be a readable regular file; `check`, `resolve`, and
`dispatch` fail closed if it is absent, replaced by a symlink, or changed
since generation. This binding does not duplicate SOT content: every owner
context reads the current anchor from its registered logical workspace entry
before resolving component paths or beginning work.

After each Project Manager commit:

```sh
cd project-manager
bash ./scripts/project-tasking.sh generate
bash ./scripts/project-tasking.sh check
```

From a registered direct checkout or tracked workspace symlink entry, preserve
the logical workspace path when locating the Project Manager:

```sh
bash "${PWD%/*}/project-manager/scripts/project-tasking.sh" resolve .
```

In every component owner context, `check Project Manager tasking` and obvious
case/singular/plural variants mean: run that exact command. A user-invocable
agent with an execution allowlist permits this one read-only sibling command
for startup discovery. If the command path is absent or validation fails,
stop and tell the human to relaunch from the registered logical workspace
entry. Never search session history, task/todo databases, background agents,
prior chat, or memory for a fallback PMR (`PMD-20260915-008`).

From the workspace root, the equivalent explicit form is:

```sh
bash ./project-manager/scripts/project-tasking.sh resolve <component>
```

After the Project Manager has separately established that one directly
assigned open request is already authorized and ready, it may emit one exact
owner-worker packet:

```sh
bash ./project-manager/scripts/project-tasking.sh dispatch <component> <PMR-NNN>
```

`dispatch` is a read-only selection helper emitted by the Project Manager or
embedded by the human-run ordinary-owner launcher, never invoked by a
component agent. It accepts a canonical component name, not a path; requires
the PMR to be directly assigned to that component, open, unresolved, and
structurally valid; reads the row from the committed request-table object; and
binds the packet to the current Project Manager commit and request blob. It
writes and launches nothing. Cross-named rows remain discovery only.
Missing, duplicated, closed, wrong-component, dirty, or stale input fails
without a partial packet.

An `open` row is not automatically dispatch-ready. Priority is not
authorization. Before invoking an owner worker, the Project Manager must
separately verify recorded authority and prerequisites, the adopted owner
profile, expected component branch/HEAD, clean worktree, and absence of
another writer. The packet grants no human gate, implementation authority, or
permission beyond the recorded request.

If a tracked symlink entry has been physically resolved before command
execution, the human may supply `PM_TASKING_ROOT` and
`PM_TASKING_WORKSPACE`, or relaunch from the logical workspace entry. Owners
record `pwd` and `pwd -P` while adopting the contract. If a Project Manager
turn is in progress and views are stale, component owners wait for the PM
commit and regeneration; only the Project Manager may read its dirty
authoritative request table directly.

The resolver identifies the physical repository behind either integration
form. It prints open requests assigned to the component plus requests that
explicitly cross-name it in the Request or Note field, only when the generated view
names the current Project Manager commit, matches the committed
`outbox/component-requests.md` blob, matches the current global
`workspace://SOT.md` SHA-256, and that request table has no staged or unstaged
change. Missing, unreachable, or stale tasking or startup status fails closed.
Each row includes `Assigned to`, so a cross-named coordination row cannot be
mistaken for work owned by the current component.

The view and dispatch packet are discovery/selection only. Owner results
return durably through the component-owned handoff protocol in
`PMD-20260914-002`; a live PM-invoked worker uses
`templates/owner-agent-response.md`. Neither grants a human gate.

## Project Manager-started owner sessions

Under the standing automation of `PMD-20261127-001`, the Project Manager
starts routine owner sessions itself, unattended, with
`bash ./scripts/owner-auto.sh run <component> <PMR-NNN>...`. Each session is
push-blocked, commits locally, and returns through the component handoff.
The Project Manager never starts one in Beryllium, and starts one in
OS-security only after the responsible human's yes for that repository.

## Human-started ordinary owner sessions

When the responsible human wants to work in a component themselves, do not
ask them to copy or paste an owner prompt. From the workspace root, give one
exact command:

```sh
bash ./project-manager/scripts/owner-session.sh launch <component> <PMR-NNN>...
```

The human-run launcher validates current committed tasking, direct open
assignment of each PMR, a clean component at an exact HEAD, and a clean
Project Manager worktree. It writes the full timestamped packet under ignored
`scratch/owner-sessions/` and starts interactive
`copilot --no-auto-update --yolo --model claude-opus-5.5 --reasoning-effort max --context long_context`
(`PMD-20261108-003`) with a short packet path/SHA/HEAD prompt.
`launch` holds a per-component `flock` reservation until Copilot exits;
`prepare` performs the same checks without launching and reserves no writer.
The Project Manager
agent never uses it for live owner work; maintained validation uses sandbox
state and an explicit Copilot stub. This path invokes no hidden owner worker
and grants no gate, push, remote mutation, publication, or expanded write
scope.

## Human-started closed dirty recovery

Ordinary owner launch refuses dirty state. Under `PMD-20260926-004`, when the
responsible human has recorded the prior owner session closed, the Project
Manager may commit one exact
`outbox/owner-recovery/<PMR-NNN>.tsv` and give the human:

```sh
bash ./project-manager/scripts/owner-recovery.sh launch <component> <PMR-NNN>
```

The recovery request must be the sole visible row. The human-run helper
requires exact branch, full HEAD, complete porcelain-status, and tracked
full-index binary-diff SHA-256 agreement, current committed tasking, no
conflict or untracked path, and the same per-component writer lock as
`owner-session.sh`. It preloads the exact dispatch packet and writes
only ignored PM packet, transcript, and state logs before/after Copilot. The
Project Manager agent never executes it. Recovery is not a general dirty
bypass and grants no content authority, gate, push, or remote operation.

When a selected request consumes, incorporates, qualifies, or applies sibling
research or analysis, the generated owner-session packet carries the
`cross-repo-collaboration` trigger automatically. The human does not paste a
second prompt.

Under `PMD-20260917-001`, the destination owner reads the source `COLLAB.md`
when present, completes and validates destination work first, and records
completed use only within the ledger's explicit guest budget. A missing or
read-only ledger grants no source write; return completed-use evidence through
the source owner and Project Manager instead. Pointer triage alone triggers
this only when it becomes substantive destination use.
