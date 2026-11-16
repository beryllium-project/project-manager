# beryllium-hypervisor

- **Workspace entry:** `../beryllium-hypervisor/` (ignored canonical direct
  checkout in this workspace)
- **Ownership:** agent-owned implementation repository; ask before modifying;
  the Project Manager writes nothing here; the component is an ignored direct
  checkout and the parent tracks no object for it. Carry-ineligible under
  `../records/decisions/PMD-20260904-003-standing-carry-authority.md`: every change is a
  `PMR-NNN` request handed to the human
- **Agent:** none user-invocable; maintained skills `helium-documentation`,
  `human-review-summary`, `reviewable-turn-summary`. No Beryllium owner profile
  exists. The analysis-workbook read-only proof is closed; any Beryllium owner
  still requires its own adoption and proof, while `PMD-20260918-003` parks
  further rollout. No hidden owner profile was needed for the completed
  ordinary PMR-067/PMR-083 housekeeping session
- **Local instructions to read first:** on the checked-out branch,
  `.github/copilot-instructions.md`, `planning/HANDOFF.md`,
  `planning/roadmap.md`, `LLM_POLICY_ALIGNMENT.md`. Since the owner-recorded
  2026-11-05 cut-over, development is on `main` (checked out, clean, 0/0
  with the private `origin` on 2026-11-08; since 2026-11-10 the planning
  session works on checked-out `beryllium/mvp-s3d-plan`); the earlier note that `main` was
  an unchecked-out placeholder with generic instructions no longer applies
- **GitHub repositories:** the canonical `origin` is the private
  `beryllium-project/beryllium-hypervisor-internal` (owner record
  `planning/HANDOFF.md` at `c7be2498`, since 2026-10-31);
  `beryllium-project/beryllium-hypervisor` is the public repository (on 2026-11-10, by the owner record at `d56fa1a`, MVP 1.0 at tag `mvp-1.0` and the review snapshot deleted);
  earlier it was the public review snapshot (`main` `fc730b7f` on 2026-11-05), changed only by the responsible
  human's own pushes. The gate's anonymous probe agreed on 2026-11-08
- **P0 (2026-11-08, `PMD-20261108-001`):** the gate's read-only audit of
  the canonical checkout's local `beryllium/mvp-release-step-3` finds a
  denylisted identifier in snapshot-bound paths (planning pages, the
  planning-site configuration, one page's file name, and
  `release/release.py`), and `mvp/tools/snapshot.sh` has no term check;
  `main` `c7be2498`, the public review snapshot, and the clean release
  repository pass. Snapshot-excluded internal records may keep the exact
  name under the owner's 2026-11-07 rule, which so far is recorded only on
  that release branch, not on `main` (commit in the private note). P0 `PMR-139` makes those
  paths and tools entry-free and fail closed. Hold (136th turn,
  `PMD-20261108-004`): outside the Beryllium release, no public snapshot
  refresh or merge of that branch into `main` until it closes; the release
  itself proceeds outside the hold by the responsible human's decision, its
  public pushes still pass the gate, and the responsible human states that
  the public review snapshot will be deleted soon (until then, release
  publication was held too). Details only in the private
  `workspace://.publication-gate/P0-20261108-001.md`. Gate adoption is
  `PMR-143` (P2). **2026-11-10 (`PMD-20261110-003`):** MVP 1.0 is
  published at tag `mvp-1.0` and the review snapshot is deleted (owner
  handoff at `d56fa1a`); the gate's live audit of the public repository
  passes; `PMR-139` and `PMR-140` are closed and the hold is lifted. The
  entries remain in the private internal checkout and the push-disabled
  release clone; P2 `PMR-157` asks the owner to remove them before any of
  that content is published. On 2026-11-08 development is on `main` at `c7be2498`, 0/0
  with private `origin`, and release work continues in owner clones. On
  2026-11-08T20:05Z (136th turn) the canonical checkout holds seven local release branches, `beryllium/mvp-release-step-2`, `beryllium/mvp-release-step-3`, `beryllium/mvp-release-step-3-plan`, `beryllium/mvp-release-step-5`, `beryllium/mvp-release-step-5-plan`, `beryllium/mvp-release-step-6`, and `beryllium/mvp-release-step-6-plan`
  (only step 2 on a remote), and the clean release repository has no
  `origin` remote yet.
- **Observed state:** see `../../COMPONENTS.md`. Beryllium remains read-only
  to the Project Manager. The 2026-10-10 leave-alone hold ended when the
  responsible human reported on 2026-10-11 that the Beryllium session is
  done. Maintained inspection on `l1` at 2026-10-25T22:38Z, after the
  return recorded by `PMD-20261025-001`, observes clean local branch
  `beryllium/mvp-m0` checked out at `977dd4ee` ("planning: record the lock
  refresh, the passing gates, and campaign 2"), with no upstream
  configured. Last-fetched `origin/beryllium/mvp-m0` is at its ancestor
  `1a6898e9` ("planning: record the push of the M0 branches to the private
  origin"); the later commits, including plan revision M0-C's
  implementation (`129626e0` to `2d0a4fe5`), harness fix `f89366bc`, and
  lock refresh `804fa95f`, are on no remote. `beryllium/mvp-m0-plan` at
  `6ef36d3a` ("docs: record acceptance of the MVP M0 plan") matches
  `origin`. The development branch `beryllium/single-hart-runtime-r0` and
  `beryllium/s3-mvp-plan` are both at `1fb46419` ("docs: record acceptance
  of the S3 MVP plan"), 0 behind / 0 ahead of last-fetched `origin`, which
  therefore also holds `06c35f48` and `882868b9`. Fifteen other local
  branch tips are on no remote-tracking ref (`PMD-20261025-002`). The
  instructions at `977dd4ee` record, component-side:
  - `planning/mvp-plan.md` revision 1 accepted on 2026-10-23 at
    `93967fba` (`accept 93967fba`, Q1 to Q12 at their defaults),
    superseding the never-accepted first candidate `06c35f48`; it defines
    MVP 1.0 on three of the COM260's eight harts with milestones M0 to M4
    and authorized writing M0's bounded plan only;
  - the development branch fast-forwarded from `0096de3e` to `1fb46419`
    and pushed with `beryllium/s3-mvp-plan` (2026-10-23, `sure. update
    that, then proceed with (a) and continue development`);
  - `planning/mvp-m0-plan.md` revision 2 accepted on 2026-10-23 at
    `4d129808` (`accept 4d129808, proceed with implementation using
    opus-5.5 model`, Q1 to Q13 at their defaults), authorizing M0
    implementation, work packages M0-1 to M0-6, on `beryllium/mvp-m0`
    with `claude-opus-5.5`, ending in one result review packet;
  - plan revisions M0-A (2026-10-23), M0-B (2026-10-24, `accept A`), and
    M0-C (2026-10-25, `proceed with A`), each implemented and presented
    for acceptance with M0's result packet, and the 2026-10-25 lock
    refresh (`refresh the lock`), after which `mvp check` and `mvp
    evaluate` pass;
  - M0-5 RAM-only kexec board runs on the COM260 with human resets: the
    first campaign (2026-10-24) passed its probes and ended at stop
    condition 6, and the second is in progress, waiting on the human's
    board resets;
  - `beryllium/mvp-m0` and `beryllium/mvp-m0-plan` pushed to the private
    `origin` on 2026-10-24 (`push, I will work on this later when k3 is
    available`), with any merge into the development branch needing its
    own instruction; and
  - the revision, acceptance, and M0-plan sessions run on
    `claude-fable-5.1` after the responsible human switched the model, with
    the model pin unchanged.
  No MVP milestone result is accepted. These are component-side records,
  not Project Manager gates, hardware validation, or SOP changes; K3
  hardware remains `NOT RUN` in Project Manager records, and the
  workstation each session used is not stated. Earlier, maintained
  inspection on `lx2` at 2026-10-23T03:15Z, after the
  relocation recorded by `PMD-20261023-001`, observed clean local branch
  `beryllium/s3-mvp-plan` checked out at `882868b9` ("docs: present the S3
  MVP plan for review and record the development-branch push"), with no
  upstream, over S3 proposal `06c35f48` ("planning: propose the S3 MVP
  plan"); both are on that branch only. Development branch
  `beryllium/single-hart-runtime-r0` is at `0096de3e` ("docs: record
  acceptance of security model v1"), 0 behind / 0 ahead of last-fetched
  `origin`, which therefore also holds S1 revision `fd670dcd`, RP-2
  `95ef0f6c`, RP-3 `1ac7080f`, their acceptance record `0eb37570`, the S2
  plan `5ce7827f`, and security model v1 `0e3eec8b`. Local
  `beryllium/s1-synthesis` (`fd670dcd`), `beryllium/project-review-20261017`
  (`0eb37570`), and `beryllium/s2-security-model` (`0096de3e`) have no
  upstream. No owner-session writer lock is held. The instructions at
  `882868b9` record, component-side:
  - S1 accepted as of 2026-10-18 at `fd670dcd` (owner-recorded `I accept
    RP-1 RP-2 RP-3`), superseding first draft `0fbca0fd`; its row H59
    adopts a central declarative Type Enforcement-family policy as the
    specification and selects no runtime mechanism;
  - the 2026-10-17 project review `planning/project-review-2026-10-17.md`
    accepted at `480dab72` with revision plan
    `planning/s1-te-trigger-revision-plan.md` at `07541c59`
    (`approve 480d 07541`);
  - the S2 plan `planning/s2-security-model-plan.md` accepted at
    `5ce7827f` (2026-10-19, `accept 5ce782`), and
    `planning/security-model-v1.md` accepted at `0e3eec8b` (2026-10-22,
    `accept 0e3eec8b`), with no code, `model/`, or accepted-byte change;
  - the development branch fast-forwarded and pushed to `0eb37570`
    (2026-10-18, `fast-forward dev to 0eb37570 and push`) and to
    `0096de3e` (2026-10-22, `merge & push, start S3`), which also directed
    S3;
  - `planning/mvp-plan.md` proposed at `06c35f48`, with packet
    `planning/mvp-plan-review-summary.md`, not accepted; its acceptance
    would authorize only M0's bounded plan, and no MVP milestone is
    authorized; and
  - one session run on `claude-fable-5.1` by the responsible human's
    choice, whose research agents the hook first kept on
    `claude-opus-5.5`; on 2026-10-18 the human directed `override pinning
    and use fable 5.1 for everything, re-run the research agents, apply
    changes if any` for that session only, and the hook's required model
    was edited for that run and restored afterwards. The owner states its
    model pin is unchanged and does not state the session's span.
  These are component-side records, not Project Manager gates or SOP
  changes; the workstation each session used is not stated. Earlier,
  maintained inspection at 2026-10-16T23:38Z observed clean new local
  branch `beryllium/s1-synthesis` at `2256101c` over first S1 draft
  `0fbca0fd`, with the instruction `authorize S1, proceed` recorded, and
  at 22:46Z clean `beryllium/k3-b7-bringup` at `PMR-090` owner return
  `56e36ae11e47bb08416a44c5647aecd304fd4902` ("docs: record the PMR-090
  owner return"), over work `65df753a` ("docs: refresh status after the
  backup push; retire PMR-090 candidate"), with the development branch and
  remote-tracking `origin/beryllium/k3-b7-bringup` at the same commit after
  the owner session's 2026-10-16 fast-forward and push on owner-recorded
  responsible-human form answers. These are component-side records, not Project
  Manager gates. Earlier, maintained inspection at
  2026-10-13T18:27Z, rechecked after the backup push at 21:09Z, observed clean
  `beryllium/k3-b7-bringup` at `PMR-134` owner return
  `f6fc6c7ecd8309b7e361455b8373c287decceca5` ("docs: record the PMR-134
  owner return"), over work `e42c6c6a` ("docs: record the
  development-branch fast-forward (PMR-134)"), `PMR-133` return
  `80ef261e` and work `f0e24f1f`, `PMR-127` return `69bf8f8a` and work
  `da65b80e`, and the owner's record of its 2026-10-10 session on `l1`,
  `563cca143fe4c1362eeb799b07e1b45bcd09ee97` ("docs: record the B7
  re-check on l1"). The six commits after `563cca14` were then in
  `origin/beryllium/k3-b7-bringup`, at `f6fc6c7e`, after the responsible
  human's 2026-10-13 backup push (`"push the beryllium backup"`).
  The owner states that its off-board B7 re-check on `l1` is host-test and
  QEMU emulation only, is not hardware validation, and changes no
  acceptance. Development branch
  `beryllium/single-hart-runtime-r0` was fast-forwarded by closed
  `PMR-134` from `3bc3ef0` to `80ef261e`; after the same backup push it was
  0 behind / 0 ahead of `origin`, and on 2026-10-16 the `PMR-090` owner
  session moved and pushed it to `56e36ae1`. `PMR-127` is closed: the owner handoff names the `l1` checkout,
  seven linked-worktree registrations are repaired, and five under a former
  Copilot session-state directory are retained unrepaired; they were
  prunable on `l1`, were not prunable on `lx2`, where their directories
  existed, were prunable on `l1` again from 2026-10-25, and on `lx2` on
  2026-11-10 and on `l1` on 2026-11-15 are no longer listed by
  `git worktree list` (disposition unknown; `PMD-20261110-001`,
  `PMD-20261115-001`). On 2026-11-15 on `l1`, with a Beryllium planning
  session running there by the responsible human's answer, lock-free
  `state` shows HEAD `51179011` on `beryllium/mvp-s3d-plan` with two
  modified tracked files at 23:41Z and clean `41e99b42` by
  2026-11-16T00:03Z, and `quiescence` lists new clean worktrees
  `worktrees/beryllium-hypervisor/cheri-integration` and `release-step-6`
  beside `m10` and `m10-plan`, each dirty with one entry; reconciliation
  waits until the session ends. `PMR-133` is closed: on `beryllium/k3-b7-bringup` and, since `PMR-134`, on
  the development branch, `## Project Manager tasking` is again the first
  level-two section, and the owner reports `--tasking-contract` passing;
  the owner reports that the other 21 local branches that contain
  `2e9b5b1a` keep the earlier order. The committed
  instructions record component-side responsible-human acceptance of B0-B7;
  Project Manager gate records are not reconciled to them. On 2026-10-10 the
  Project Manager had run no state inspection, Git command, or write against
  it or its linked worktrees (one inadvertent recursive Markdown text search
  read files there; nothing from it was used). Earlier, maintained inspection at
  2026-10-06T16:03Z observed clean `beryllium/k3-b3-bringup` at
  `afa4336dc584642a7ef862535153116a75b44e5b`, 0 behind / 1 ahead of
  `origin/beryllium/k3-b3-bringup`. The responsible human then reported an
  active human session there, a coordination lock at that time; the Project
  Manager inferred nothing from the branch name. Its committed
  `.github/copilot-instructions.md` adopts an equivalent 2026-10-06 SOP (it
  cites neither CRQ-004 nor `PMD-20261006-001`) and pins `claude-opus-5.5`
  at `max` with `long_context` for all work, sub-agents, and tasks, so no
  Project Manager request is allocated. Residual wording is left to the
  owner, for example the `LLM_POLICY_ALIGNMENT.md` line 63 example
  `Assisted-by` trailer that still names `gpt-5.6-sol` and its line 194
  model-provider recheck trigger. No Project Manager gate changes:
  Beryllium is accepted through R7; R8-H0 is a committed candidate and is
  not accepted; H1-H4 are not authorized; K3 hardware is `NOT RUN` in
  Project Manager records. The component's committed instructions at
  `afa4336` report owner-local B0, B1, and B2 acceptance dated 2026-10-06,
  with markers reproduced on COM260, and B3 not accepted; Project Manager
  records hold no named responsible-human record for them, they are not
  reconciled, and their reconciliation is an open responsible-human
  question. The last recorded (104th-turn) maintained inspection observed
  clean active/default `beryllium/single-hart-runtime-r0` at documentation-only
  PMR-077 return `a8e137ebbbeeff2a5475050b047a8ec6109d22e0`, behind 0 /
  ahead 6 of last-fetched private `origin`
  `4141cf6a83e2395cf9d1b036b2c19d3e3407182b`. Maintained refs inspection at
  2026-10-06T18:16Z shows that local branch at `f213555`, behind 0 / ahead
  22 of `origin/beryllium/single-hart-runtime-r0` `4141cf6`, and `afa4336`
  1 ahead of `origin/beryllium/k3-b3-bringup` `6358ed2` and on no
  remote-tracking branch. As of the last fetch, which is not a live remote
  check, `f213555` and the six return/work/checkpoint commits `a8e137e`,
  `2313cbe0`, `55b568b4`, `93819fd9`, `1f38e699`, and `4c6acbed` are
  contained in remote-tracking `origin/beryllium/k3-b0-bringup`,
  `k3-b1-bringup`, `k3-b2-bringup`, and `k3-b3-bringup`. That containment
  grants no push, publication, or gate.
  PMR-077 return `a8e137e` is the direct child of checkpoint `93819fd9`,
  changes only `planning/HANDOFF.md`, reports the bounded external readiness
  statement and owner validation, and releases the sole observed owner-session
  claim. `PMD-20261004-001` closes PMR-077 as
  acknowledgement only: the statement is human-supplied candidate planning
  input, no external project or artifact was inspected or imported, and no
  H0/H1-H4/K3, KVM0, push, publication, or release gate changes.
  PMR-112 work `2313cbe023a1563289fd3e2aa9743f55465d3746`,
  owner return `55b568b4ed37ca5ae3ac27ee0d4c58b1e764f63a`, and checkpoint
  `93819fd9` adopt SOT-first owner startup, add bounded source-only tasking
  contract validation, correct the directly related active-checkout path, and
  release the owner session. The owner reports four work paths and one
  return/checkpoint handoff path; maintained refs confirm all commits on the
  active branch. As of the last fetch all three commits are contained in
  those remote-tracking k3 branches.
  PMR-112 is closed as acknowledgement only; no component command or
  validator was run by the Project Manager.
  Canonical coordination-only return
  `1f38e6993bd325e639d8c2d6403e89f627ac6614` enumerates the distinct
  thirteen-commit PMR-098 and fourteen-commit PMR-100 ranges, bounded
  validation, exact ref/backup/publication limits, and owner-session release;
  the checkpoint and return change only owner-stated `planning/HANDOFF.md`;
  as of the last fetch both are contained in those remote-tracking k3
  branches. Maintained refs resolve every named commit/subject. PMR-098 and
  PMR-100 are closed as acknowledgements of those returns.
  `PMD-20260926-002` still limits PMR-099
  to exact K0-A plan acceptance/K0-P. The current package remains unaccepted
  and not ready; K0-X and K0-R remain blocked. Any later writer requires
  fresh tasking and one-writer checks. No backup approval, push, publication,
  acceptance, execution, or other gate follows.
  The responsible human also moved six Beryllium linked worktrees into
  workspace-root `worktrees/` and ran `git worktree repair` on `lx2`; the
  root-relative inventory is in `../../COMPONENTS.md`. After the 2026-10-10
  transfer, `PMR-127` repaired five of them at the `l1` root on 2026-10-12;
  the sixth, `be-doc-repro-review-7cf4-20260930`, is absent. Their current flat
  placement is temporary and does not satisfy the preferred namespaced
  convention. The owner also observed six unregistered
  `worktrees/beryllium-hypervisor-*` directories whose Git admin
  directories no longer exist, and an empty `worktrees/beryllium-hypervisor/`.
  Future move/remove work remains Beryllium-owner-only.
  Last-fetched refs contain the PMR-098/100 active ranges through
  `4141cf6`. `PMR-090` is closed (2026-10-16): the responsible human
  retired candidate `6e93461`, which was never pushed and keeps local
  branch `beryllium/r8-h0-pmr-080`, and, on owner-recorded form answers
  outside `PMR-090`, the owner session backed up
  `beryllium/r8-c-h0-pmr-081-v3` to `origin`. The owner identifies its tip
  `0d53120` as the component-side acceptance record over H0/R8-C target
  `1999ee7`, not a candidate. The PMR-098 return
  reports authenticated current GitHub visibility `PRIVATE`, but the Project
  Manager performed no network operation. The responsible human selected
  `defer` for Project Manager acceptance reconciliation in
  `PMD-20260925-001`, so Project Manager state remains accepted through R7
  with R8-H0 committed but unaccepted; the 2026-10-16 backup reconciles
  nothing.

## Role

Canonical Beryllium (`Be` / `be`) implementation: restricted-C
architecture models, the bounded single-hart runtime sequence, Rocq and host
evidence, QEMU packages, documentation, exact responsible-human acceptance
records, and the retained Helium pathfinder under `pathfinder/`. The stable
`./be` wrapper coordinates the maintained workflows.

## Boundaries and conventions

- Preserve Beryllium (`Be` / `be`, `be_` / `BE_`) versus Helium (`He` / `he`,
  `he_` / `HE_`) naming and the restricted GNU C plus explicit
  assembly/platform boundary.
- Plans, implementation authorization, exact-target acceptance, validation
  evidence, push, tag, publication, and release are distinct gates. Never infer
  or record responsible-human acceptance.
- Project Manager acceptance remains bounded through R7 under
  `PMD-20260925-001`. R8-C plan target `f47ae60` is accepted as plan text.
  The component's records, read at `93819fd9` (retaining the historical
  `80345e1` reconciliation lineage) and again at `56e36ae1`, whose
  instructions call it accepted history (blocked, not exit-ready), record
  exact H0/R8-C target
  `1999ee7` as accepted, but the responsible human deferred Project Manager
  reconciliation of that claim. Project Manager records therefore keep the
  exact boundary: Beryllium is accepted through R7; R8-H0 is a committed
  candidate and is not accepted; H1-H4 are not authorized; K3 hardware is
  `NOT RUN` in Project Manager records. Older blocked candidate `6e93461`
  is retired by the responsible human's 2026-10-16 owner-session decision
  (closed `PMR-090`): it was never pushed, and its local branch stays. The
  same session's backup of `beryllium/r8-c-h0-pmr-081-v3` through
  `0d53120` to the private `origin` is a backup only.
- Prefer `./be` for maintained workflows. Do not bypass the checked launchers
  or exact accepted-revision controls with ad hoc build inputs. Authorized
  R8-H0 work uses `./tests/r8/run-make.sh r8-check` with the component's
  fresh-worktree validation requirements.
- The responsible human previously stated the repository moved to the public
  project. PMR-098's durable return records owner-authenticated current
  GitHub visibility as `PRIVATE`; the Project Manager did not repeat that
  network check, and the earlier wording is not publication approval.
  Visibility does not itself approve release. Public release, Linux
  submission, and human sign-off remain separately controlled. Automation must
  not add a human `Signed-off-by`, approve public release, or edit
  `pathfinder/publication-gate.conf`.
- `PMD-20260926-002` records responsible-human acceptance of exact KVM0 Plan
  revision K0-A target `5227266`, satisfying K0-P only. PMR-100's canonical
  return records the distinct K0-I exact-target and K0-S
  preparation/status boundaries without expanding their authority. K0-X and
  K0-R remain blocked; KVM0 and K3 remain `NOT RUN`; the development
  kernel/BSP remains `UNDECIDED`. The component's instructions, read at
  `69bf8f8a`, record that the responsible human dropped the KVM0 workstream
  and R8 stages H1-H4 on 2026-10-08 (a new accepted plan may recreate
  either). Project Manager records are not reconciled to that drop (open
  responsible-human question), and no gate changes.
- The root Makefile is an inspectable lower-level graph without a `help`
  target.

## Commands

Run these from development branch `beryllium/single-hart-runtime-r0` (at
2026-10-25T22:38Z the checkout was observed on local `beryllium/mvp-m0`;
see **Observed state** above).

```sh
npm ci
./be help
./be status
./be model-check
./be check
./be docs-check
./be evaluate
./tests/r8/run-make.sh r8-check   # R8 history: the component records R8 H1-H4 dropped (2026-10-08)
```

On the M0 line (`beryllium/mvp-m0`), the component's instructions at
`977dd4ee` document `make -C mvp check`, `./mvp/mvp evaluate`, and the
kexec rehearsal; board runs are RAM-only kexec runs with human resets.

The component's current direction also documents per-milestone bring-up
checks on each milestone branch, for example `make -C bringup/k3-b7 check`
and `make -C bringup/k3-b7 kexec-rehearsal` on `beryllium/k3-b7-bringup`
(owner-documented; the Project Manager runs none of them).

## What the Project Manager may request

`PMR-032` and `PMD-20260916-004` establish that all seven expected candidate
names are present and the inbound archive hash matches its recorded value;
the six non-archive files had expected-name verification only at that stage.
`PMR-078` is closed at owner decision `db2293b` and return `3ce96fe`: exact
Fedora 44 OCI archive SHA-256
`fcf6c595140a9dd55d6afb633ac7777162492cdae6b77cd27a59e4541c1bd1f5`
and conservative 19-path H1 / 22-path H2 baselines are selected as H0 inputs;
the physical checklist is retained only as a passive collection instrument.
They are incorporated into exact local candidate `6e93461`, which remains
unaccepted and records 80 H0 blockers. Standalone H0 and Chromium
documentation gates pass; full `make check` stops on the existing
source-policy checker treating two non-text binary sequences as retired
namespace text. `PMR-080` is closed on that blocked result. `PMR-081` is
closed at exact R8-C plan target `f47ae60`, packet `0b8fdad`, and acceptance
record `d18b1c9`; the checker remains unchanged and R8-C implementation
authorization is none. `PMR-083` is closed by final return correction
`416b2e9`, following tasking implementation `9b726c1` and bounded remediation
commits. `PMR-067` is also closed: exact resolver startup, fence-aware
contract checks, generated documentation, and explicit-Chromium docs checks
pass; full `make check` stops first on unchanged R3 Node digest drift rather
than a PMR-067 semantic failure. `PMR-090` is closed (2026-10-16) from
owner work `65df753a` and return `56e36ae1`. Its fixed scope was
active/default history through `416b2e9`, already contained in `origin`,
plus candidate `6e93461`, which the responsible human retired in the owner
session (`"for pmr-090, retire those commits"`, then form answer
`candidate_6e93461=retire-keep`): it was never pushed, and local
`beryllium/r8-h0-pmr-080` is kept. Outside that scope, on the
owner-recorded form answers `accepted_r8_branch=backup` and
`fast_forward=ff-push`, the same session fast-forwarded the development
branch to `56e36ae1` and pushed it, `beryllium/k3-b7-bringup`, and
`beryllium/r8-c-h0-pmr-081-v3` (through `0d53120`) to the private `origin`.
History: the last recorded (104th-turn) read-only inspection observed clean
documentation-only return `a8e137e`, behind 0 / ahead 6 of last-fetched
private `origin` `4141cf6`; the active history through `4141cf6` was
contained, while local `6e93461` and `0d53120` remained without
remote-tracking containment. In that record, returns/checkpoints
`1f38e699`, `4c6acbed`, `2313cbe0`, `55b568b4`, `93819fd9`, and
`a8e137e` were local-only. Maintained refs inspection at
2026-10-06T18:16Z showed those six commits remotely contained, as of the last
fetch, via remote-tracking `origin/beryllium/k3-b0-bringup` through
`k3-b3-bringup`. The six commits were outside PMR-090's fixed scope. The
2026-10-06 observation is under **Observed state** above.
The component handoff also states that local branch
`beryllium/doc-repro-option-a-20260929` is unpushed and not integrated, that
`archive/generated-docs-2026-09-30` points to `d4c5ff0`, and that K0-S target
`c6570558` is contained by the last-fetched Beryllium refs, while source
target `c1c7e254` is absent from this Beryllium object database and remains
owner-stated sibling evidence. These facts are not Project Manager
acceptance, authority, readiness, publication, or backup approval, and they
did not expand PMR-090's fixed scope.

`PMR-098` and `PMR-100` are closed from canonical return `1f38e699` and
session checkpoint `4c6acbed`. PMR-098 covers only the exact thirteen-commit
`416b2e9..80345e1` range; PMR-100 covers only the exact fourteen-commit
`80345e1..2b404ca` KVM0 range. Later source-first work
`6bb3349..4141cf6` remains observation-only for PMR-100.
`PMD-20260925-001` still defers Project Manager reconciliation of the
component-side `1999ee7` acceptance claim, so Project Manager state remains
R8-H0 committed but unaccepted. PMR-099 remains closed on exact
human-accepted K0-A target `5227266` under `PMD-20260926-002`, satisfying
only K0-P. The PMR-100 return records bounded K0-I and K0-S history; the
current package remains mutable, unaccepted, and not ready. K0-X native
execution, K0-R result acceptance, B0, development-kernel/BSP selection, B1,
a retained H0 successor, H1-H4, publication, and release remain separate
blocked gates. H1-H4 are not authorized; K3 hardware is `NOT RUN` in Project
Manager records. The component's instructions now record component-side
B0-B7 acceptance and the responsible human's 2026-10-08 drop of KVM0 and R8
H1-H4; Project Manager records are not reconciled to them (open
responsible-human question).
`PMR-112` is closed from owner work `2313cbe0`, return `55b568b4`, and
checkpoint `93819fd9`. The ordinary owner now reads current
`workspace://SOT.md` before resolving any component, sibling, or Project
Manager tasking; missing/unreadable or SHA-drifted anchors stop. The return
also records the corrected current startup path and bounded source-only
contract validation. It changes no implementation, plan, acceptance record,
ref, worktree, publication state, or closed PMR-098/100 evidence.
`PMR-127` is closed from owner work `da65b80e` and return `69bf8f8a`
(2026-10-12). The handoff's Repository state, Return-to-`l1` note, and
New-session restart launch path name the registered `l1` checkout, with
directly related validator path changes. Seven linked-worktree
registrations are repaired. Five under a former Copilot session-state
directory are retained unrepaired, unpruned, and unlocked; that directory
was absent on `l1`. On `lx2` (2026-10-23 `quiescence`) the five
directories exist, so Git does not report them prunable there, but
`git status` fails in each because its link names the former `lx2` root;
an owner-run `git worktree repair` could reconnect them. Back on `l1`
(2026-10-25 `quiescence`, `PMD-20261025-001`) the directories are absent
again and Git reports all five prunable. The owner's
worktree list puts one of them, `source-first-corrected-validation`, at
`66eaa7f7`, which no branch contains. The owner reported that, on `l1`,
default `git gc` could prune them from about 2026-12-28. Whether to have
the owner repair, lock, or release them is the responsible human's choice
(`PMD-20261023-001`); no request is allocated.
`PMR-133` is closed from owner work `f0e24f1f` and return `80ef261e`
(2026-10-12). On `beryllium/k3-b7-bringup`, `## Project Manager tasking`
is again the first level-two section of `.github/copilot-instructions.md`,
above `## Current direction: 2026-10-08 re-baseline`, so that section's
"supersedes any conflicting guidance below" no longer reaches the
SOT-first startup. The owner moved the tasking section unchanged and
changed `docs/check-links.mjs` to allow exactly one dated
`## Current direction` section between the tasking section and
`## Repository instructions`, never before it; the owner reports
`--tasking-contract` and an 8-case regression passing. Only that branch
carries the fix: the other 22 local branches that contain `2e9b5b1a`,
including development branch `beryllium/single-hart-runtime-r0`, keep the
earlier order (owner-reported), and carrying the fix to them, including any
merge, needs separate responsible-human direction.
On 2026-10-13 the responsible human gave that direction for the
development branch only: `"proceed with these in fleet mode. fast-foward."`
`PMR-134` is closed (2026-10-13) from owner work `e42c6c6a` and return
`f6fc6c7e`. One guarded compare-and-swap ref update, owner-reported,
fast-forwarded `beryllium/single-hart-runtime-r0` from exactly `3bc3ef04`
to exactly `80ef261e`, the `beryllium/k3-b7-bringup` tip that also carries
B6, B7, the 2026-10-08 step-3 roadmap re-baseline (`ecad45d8` /
`915370aa`), and `PMR-127`. It made no checkout, merge, rebase, worktree
change, or push. Maintained refs then showed the branch at `80ef261e`, 0
behind / 65 ahead of last-fetched `origin`; the responsible human's
same-day backup push made it 0/0. The work commit updates only
current-status statements that the move made stale, and no Project Manager
gate record changes; nothing is proposed for the other 21 branches.
`PMR-077` is closed from exact documentation-only owner return `a8e137e`.
The human-supplied external readiness statement is candidate planning input
only. Any COM260-informed H0 successor still requires a separately reviewed
plan, exact base and relation, and explicit responsible-human authorization;
it does not accept H0, authorize H1-H4, or count as Beryllium K3 execution or
hardware validation. `PMR-061` is closed by synchronized private backup. The
ordinary Copilot owner context now implements the exact tasking resolver
mapping whose absence caused the observed session-history fallback.

## Helium-to-Beryllium transfer input

`HET-001` (`../../analysis-workbook/outbox/helium-transfer-queue.md`) was
routed to the Beryllium owner as `PMR-016` on 2026-09-04. On 2026-09-05 the
responsible human, acting as the Beryllium owner, triaged it and told the
Project Manager "HET-001 is triaged as accepted", confirming that this maps
to the transfer-lifecycle status `recorded`: all eight candidate lessons are
recorded as planning inputs for a possible future Beryllium
security-significant seam, none is adopted as an entry criterion, design
constraint, evidence requirement, or exit criterion, and no Beryllium
authorization changes
(`../records/decisions/PMD-20260905-002-het-001-owner-triage-recorded.md`;
`PMR-016` and mirror request `PMR-019` are closed). No Beryllium-owned artifact
records the triage (read-only text search at `65f6d89`); if the owner later
writes one, a superseding Project Manager record cites it. This is not
acceptance of any Beryllium target or work.

The responsible human revised the private active GitHub home to
`beryllium-project/beryllium-hypervisor` and reported the manual push
complete (`PMD-20260915-005`). The same record selects
`beryllium/single-hart-runtime-r0` as the active branch. Owner reconciliation
commits `3221231` and `f05ccb3` restore the active checkout, default-branch
record, inactive `msft-downstream`, maintained workflow, and structured
return; `PMR-057` is closed. The active branch and both return commits through
`f05ccb3` are synchronized with private `origin`; `PMR-061` is closed.
At that historical checkpoint no workspace symlink change was directed.
The responsible human moved the canonical checkout to
`../beryllium-hypervisor/` on 2026-09-21; the former `beryllium-repo` symlink
is retired. Repository creation, history push, remote and default-branch
changes, and handoff updates remain owner actions; none changes acceptance or
authorization state.
