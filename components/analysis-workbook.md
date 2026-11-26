# analysis-workbook

- **Workspace entry:** `../analysis-workbook/` (ignored canonical direct
  checkout)
- **Ownership:** agent-owned; its agents write only inside that component; the
  Project Manager writes here only to carry requests under the standing carry
  authority `../records/decisions/PMD-20260904-003-standing-carry-authority.md` (class 1: status edits in `outbox/pm-queue.md`; class 3:
  Project Manager-role wording in Markdown interface, collaboration,
  research-source, and handoff documents, including `AGENT-INTERFACE.md`,
  `RESEARCH-SOURCES.md`, and `HANDOFF.md`), committing inside this component;
  nothing else
- **Agents:** `analysis-workbook` (user-invocable orchestrator),
  `analysis-workbook-owner` (hidden PM-invocable owner), and
  `analysis-evidence` (write-disabled specialist; the former
  `analysis-research` profile is absent at `4cf44d0` and refuted by the
  component's tests); skill `beryllium-analysis`. `PMR-084` is closed from
  local checkpoint `ea72522`; the responsible human explicitly released the
  bootstrap session
  on 2026-09-17. The selected Project Manager runtime registers the profile.
  Dedicated `PMR-087` passed the read-only native
  discovery/root/task-fingerprint/isolation handshake and is closed by
  `PMD-20260918-002`; the single-use `PMD-20260918-001` exception is
  consumed. Exact write-enabled `PMR-086` is closed from fixture work `efbfdb8` and
  durable return checkpoint `858a73b`. Exact housekeeping `PMR-038` is closed
  from historical work `2374115`, return `f7079fb`, and boundary checkpoint
  `5e037b1`. Exact inspection registration `PMR-004` is closed from work
  `5684317` and return checkpoint `635719e`; exact sibling inspection
  registration `PMR-050` is closed from work `231cca4` and return `692caeb`.
  Derived collaboration housekeeping `PMR-055` is closed from work `70bea16`
  and return `6d5d03d`. Root-handoff return `PMR-059` is closed from work
  `9d76048` and return `e6c8aad`. Tasking-startup request `PMR-063` is closed
  from work `62bd071` and return `8b5a301`
- **Local instructions to read first:** `.github/copilot-instructions.md`,
  `AGENT-INTERFACE.md`, `HANDOFF.md`, `RESEARCH-SOURCES.md`
- **Repository:** private `beryllium-project/analysis-workbook-private` is
  `origin` since the verified 2026-10-12 `PMR-129` split. The responsible
  human supplied `beryllium-project/analysis-workbook` on 2026-10-11; it is
  now push-disabled remote `public`, holding `main` only. Before the split,
  the responsible human's `lx2` output on 2026-10-11 showed
  `analysis/k3-a100-service-design-private` and `main` on `origin`, up to
  date from `lx2`, and the human then reported exactly `"fyi, I just made it
  private as it has a private branch, need to resolve that"`. The repository
  had been public without the decision `PMD-20260915-001` requires.
  `PMD-20261011-002` records the human's chosen split, which human-run
  `PMR-129` executed on 2026-10-12. The log is
  `scratch/owner-actions/pmr129-workbook-split-20261012T074846Z.log`, and
  maintained inspection verified the result:
  - `origin` is now the private `beryllium-project/analysis-workbook-private`,
    holding `main` `4cf44d0` and the private branch `353c431`.
  - The existing `beryllium-project/analysis-workbook` holds `main` only. It
    is remote `public`, with its push URL disabled.
  - Both local branches track `origin` at 0 behind / 0 ahead.

  The `PMR-128` audit found the existing repository private, with 17 clones
  by 12 unique cloners and no views from 2026-09-27 to 2026-10-10. Owner
  request `PMR-130`, closed 2026-10-12 at work `c9d1971` and return
  `5db4f2c`, recorded the two-repository rule. It also inventoried `main`
  in `publication-readiness/main-4cf44d0.md`, which finds `main` at
  `4cf44d0` not publication-ready as-is. Reopening the existing repository
  publicly remains a separate responsible-human decision.
  Every session package records `Distribution: private`; on `main`,
  `AWB-20260913-001`, `AWB-20260914-001`, and `AWB-20260914-002` intend
  `private`, and `AWB-20260829-001`, `AWB-20260915-001`, and
  `AWB-20260928-001` intend `public-candidate`, which is not publication
  approval. `owner-actions.sh --only push_awb` now pushes `main` to the
  private `origin`. On `l1` (2026-10-25, `PMD-20261025-001`) this
  checkout's `origin` is the private
  `beryllium-project/analysis-workbook-private`; the former `lx2` copy
  under `~/src/l1/src` is absent.
- **Observed state:** on `l1` at 2026-11-26T07:37Z (153rd turn), clean
  `integration/all-work-private` is still checked out at `2a44ecb3`, with
  no upstream, and local `main` at the same commit is 0 behind / 0 ahead
  of `origin/main`: the responsible human's `owner-actions.sh --only
  review,push_awb` run (started 2026-11-26T04:12:35Z) pushed `main`, 57
  commits `4cf44d0..2a44ecb`, to the private `origin` and verified it. No
  Copilot session was running in the checkout. The two due class-1 edits
  (`PMQ-053`, `PMQ-054`) are still not carried, because a commit on the
  checked-out branch would sit outside the backup that `push_awb` makes
  of `main`. `public-candidate/analysis-workbook-framework` stays at
  `2bf4899`, local only.
  Earlier, on `l1` at 2026-11-26T02:27Z (152nd turn),
  maintained inspection observed clean `integration/all-work-private`
  checked out at `2a44ecb3` ("docs: record the human-directed fast-forward
  of main (PMR-163)"), with no upstream; local `main` names the same
  commit and is 57 ahead of last-fetched `origin/main` `4cf44d0`. The
  responsible human's launcher session for `PMR-163` (started
  2026-11-26T01:58:03Z) merged `main` (`88b4e3a`) into this line at
  `0f8dab7`, reissued the eighteen `AWB-20261124-001` pointers append-only
  as `PMQ-140`..`PMQ-157` in `61bb7c1` (old number plus 106), recorded its
  return at `c8162ff`, and, on the human's direction "fast fwd main to
  this line", fast-forwarded `main`; owner-reported validation 438
  passed, 0 failed. The checked-out queue holds `PMQ-001`..`PMQ-157`,
  unique and contiguous; all 137 earlier workbook ledger rows match it by
  raised date and title (two ledger titles are withheld by design), and
  `pull-queues.sh check` passes with `PML-0139`..
  `PML-0158`. `PMQ-138` and `PMQ-139` come from direct-human session
  `AWB-20261118-001` (Supervisor Domains v0.9 review, `2bee820`). None of
  `2bee820`, `88b4e3a`, `0f8dab7`, `61bb7c1`, `c8162ff`, or `2a44ecb` is
  on a remote as last fetched. The session's Copilot process was still
  running at 02:27Z, so the checkout stays a coordination lock, and the
  two due class-1 edits (`PMQ-053`, `PMQ-054`) are not carried.
  `public-candidate/analysis-workbook-framework` stays at `2bf4899`, not
  read. `PMR-163` is closed.
  Earlier, on `l1` at 2026-11-25T08:25Z (151st turn;
  `PMD-20261125-003`), maintained inspection observed clean `main` checked
  out at `88b4e3ad` ("analysis: assess Copy Fail against CHERI and Linux
  VBS"), 1 ahead of and 0 behind last-fetched `origin/main` `4cf44d0`; the
  commit is on `main` only and on no remote. It adds the complete private
  direct-human session `AWB-20261124-001` (CopyFail page-cache corruption
  under purecap CHERI and Linux VBS; Q-001 at Medium confidence; analysis,
  not a decision) and eighteen `unconfirmed` queue pointers numbered
  `PMQ-034`..`PMQ-051` (`DISC-034`..`DISC-051`). Those identifiers are
  already used for other sources on the research line, last observed
  checked out on 2026-11-16 as `research/AWB-20261105-003-venue-landscape`
  at `624ce26` (0 / 0 with the private `origin`), which holds
  `PMQ-001`..`PMQ-137` as ledgered. New local branches without an
  upstream: `analysis/supervisor-domains-v09-private` and
  `integration/all-work-private`, both at `2bee8203` ("analysis: review
  Supervisor Domains v0.9 for M12 intake", which contains `624ce26`), and
  `public-candidate/analysis-workbook-framework` at `2bf48991`
  ("framework: prepare clean-history Beryllium reference candidate", which
  does not contain `4cf44d0`). The Project Manager read no file on any
  branch but `main`. `pull-queues.sh check` fails (86 ledgered rows
  absent, eighteen identifiers reused); P1 `PMR-163` asks the owner to
  resolve it, and until then no workbook queue row is triaged or edited.
  No Copilot session was running in the checkout at 08:33Z.
  Earlier, on `l1` at 2026-10-25T22:38Z (`PMD-20261025-001`),
  maintained inspection observes clean local branch
  `analysis/mpt-core-vs-extension-private` checked out at `add42644`
  ("AWB-20261023-001: record the push of the session branch to private
  origin"), 0 behind / 0 ahead of
  `origin/analysis/mpt-core-vs-extension-private`. The branch was created
  from DASICS tip `10c777a6`, so private `origin` now also holds the DASICS
  session's `c0d5fb77` and `10c777a6`; local
  `analysis/dasics-cheri-fallback-private` stays at `10c777a6` with no
  upstream. The handoff records direct-human session `AWB-20261023-001`
  (2026-10-23 to 2026-10-24), not a Project Manager-mediated owner task:
  a review of OS-security's 2026-10-23 MPT and Smmtt packets that assesses
  an MPT/Smsd-based model as Beryllium's architectural core versus a future
  extension. Its Q-001 is complete at Medium confidence and favors a
  future extension tracked against explicit triggers; Q-002 to Q-007
  follow; the package is `private` with intended `public-candidate`, which
  is not publication approval; and it queues `PMQ-049..073`. The
  responsible human's 2026-10-24 `"commit & push"` pushed the branch to
  private `origin`, not to `main` or `public`. The Project Manager ledgers
  PMQ-049..073 as `PML-0050..0074`: 21 routed (`PMR-135`, `PMR-136`, and
  `PMR-137`), PMQ-053 and PMQ-054 `duplicate` with their class-1 edits due
  but not carried (`PMD-20261025-002`), and PMQ-056 and PMQ-060 `pending`
  with the eleven DASICS CHERI notes rows; DASICS row PMQ-044 is routed by
  `PMR-135`. `pull-queues.sh check` depends on this branch, which holds
  every queued row, staying checked out.
  `analysis/k3-a100-service-design-private` stays at `5db4f2c` and `main`
  at `4cf44d0`, each 0 / 0 with `origin`, and `public/main` is at
  `4cf44d0`. Earlier, on `lx2` at 2026-10-23T03:15Z (`PMD-20261023-001`),
  maintained inspection observed clean new local branch
  `analysis/dasics-cheri-fallback-private` checked out at `10c777a6`
  ("docs: record DASICS session handoff"), with no upstream, over
  `c0d5fb77` ("analysis: assess DASICS as CHERI fallback input vs
  MicroGuards"), branched from `5db4f2c`; both commits are local-only. The
  handoff records direct-human session `AWB-20261021-001` (2026-10-21), not
  a Project Manager-mediated owner task: DASICS assessed against
  MicroGuards as an input to the CHERI-preferred Beryllium hypervisor, Q-001
  complete at Medium confidence with 109 evidence records, package
  `private` with intended `public-candidate`, and `PMQ-037..048` queued.
  It leaves the branch disposition (keep local, or push to private
  `origin`) to the responsible human. The Project Manager ledgers the
  twelve rows `pending` as `PML-0038..0049`: routing waits for that
  disposition and, for the eleven rows suggesting `cheri-riscv-notes`, for
  resolution of that checkout. While the rows exist only on this branch,
  `pull-queues.sh check` fails if the workbook checks out a tree without
  them. `analysis/k3-a100-service-design-private` stays at `5db4f2c` and
  `main` at `4cf44d0`, each 0 behind / 0 ahead of `origin`. Earlier, on
  2026-10-13, after the human-run `PMR-132` backup,
  maintained inspection observed clean `analysis/k3-a100-service-design-private`
  at return checkpoint `5db4f2c0d353ea74cc5ea5f84e033a46178f1770`, 0 behind /
  0 ahead of `origin/analysis/k3-a100-service-design-private`.
  The four commits that backup pushed are PMR-124 work `a301348`, PMR-126
  work `f0b8b35`, PMR-130 work `c9d1971`, and the return; `PMR-132` is
  closed (2026-10-13).
  `main` at `4cf44d0` tracks `origin/main` at 0 behind / 0 ahead,
  `public/main` is at `4cf44d0`, and there are no tags. After the `PMR-129`
  split and before that session, the private branch was at `353c431`, 0
  behind / 0 ahead. On 2026-10-10, before the split, the
  branch was checked out with no upstream. The component handoff records that
  the responsible human directed this local-only branch for private session
  `AWB-20261007-001` (two inquiries, 32 evidence records; owner-reported)
  "after the configured origin was observed public", and leaves its later
  disposition to the human. Project Manager records described that origin as
  private; the Project Manager performed no network check (see
  **Repository** above for the 2026-10-11 visibility report). The branch adds
  `PMQ-034..036` (suggested owner XRV), ledgered as `PML-0035..0037`. Those
  rows were pending until `PMR-130` kept them visible after the `PMR-129`
  split (`PMD-20261011-002`); `PMR-131` routed them to XRV on 2026-10-12. If the
  checked-out tree loses those rows, `pull-queues.sh check` fails. `CRQ-003`
  is now Project Manager todo `PMR-125` (P4, parked until the responsible
  human schedules it) with `routed` mirror `PMR-126` beside `PMR-124`. On 2026-10-06
  maintained inspection observed clean
  `main` at `4cf44d0bfec3b725dbcef1ca5938d619e867d932`, 0 behind / 2 ahead
  of last-fetched `origin/main`; both local commits were then unpushed, and
  since the 2026-10-12 split both are on the private `origin`. At
  `4cf44d0` the component has already applied `CRQ-004` local alignment:
  `analysis-workbook`, `analysis-workbook-owner`, and `analysis-evidence`
  pin `claude-opus-5.5`, the hidden owner records `max` / `long_context`
  invocation defaults, and `tests/validate-agent.sh` lines 785 and 799-800
  assert the owner's pin and defaults. `PMD-20261006-001` therefore routes
  only the `CRQ-004` `routed` mirror, as P3 `PMR-124` (closed 2026-10-12 at
  `a301348`). `CRQ-003` (an
  RVV investigation todo request) was `new` and not processed in the
  2026-10-06 coordination turn. Earlier, clean `main` at `3c9d2a3` was
  synchronized 0/0 with `origin/main`. Complete private session
  `AWB-20260928-001-microguards-cheri-fallback` records one medium-confidence
  architecture inquiry, 40 evidence records, 414 / 0 agent tests, and queue
  rows `PMQ-031..033`; the Project Manager routes those new pointers to the
  ask-first OS-security owner as `PML-0032..0034` / `PMR-107`. Earlier
  carries `5a646df` and `8da398d` change only `outbox/pm-queue.md`, applying
  accepted statuses for PML-0028/0029/0031 after verified XRV PMR-058 pointer
  records and PML-0008/0011 after PMR-009.
  Earlier work `62bd071` changes only the user-facing agent, repository
  instructions, interface, and agent tests; checkpoint `8b5a301` changes only
  `HANDOFF.md`. The exact fail-closed Project Manager tasking startup mapping,
  orchestrator blob pin, and deduplicated allowlist pass the expanded 410 / 0
  suite; transfer-queue, workbook, exact-scope, hidden-owner-preservation, and
  diff checks also pass. The synchronous invocation ended with no writer
  reservation. The six-request operational housekeeping line is complete;
  externally sequenced analysis `PMR-054` is
  separate. Prior-range backup `PMR-085`, PMR-086 backup `PMR-088`, and
  prospective closure-range backup `PMR-089`, and dependent carry backups
  `PMR-095` / `PMR-097` remain open pending reconciliation of the observed
  synchronized state with their review/authorization requirements.
  `PMD-20260915-001` keeps this Be-specific workbench under
  `beryllium-project` for now

## Role

Human-facing analysis workbench. A session runs in two phases: planning names
the aspect and at least one question and waits for explicit confirmation;
analysis freezes the scope, works the local corpus in the order given by
`RESEARCH-SOURCES.md`, goes outward only for recorded gaps, and produces a
report, a standalone summary, and a brief chat reply per numbered `Q-NNN`
inquiry. Durable output lives in `sessions/AWB-YYYYMMDD-NNN-*/`, indexed by
topic and chronology in the generated `WORKBOOK.md`.

## Boundaries and conventions

- Every other component is a read-only, untrusted input. No component may be
  built, tested, or executed without the user approving that exact command by
  name for the session.
- After `PMR-063`, the exact read-only Project Manager tasking resolver is a
  single startup-discovery exception outside an analysis package. It is not
  target execution and grants no other sibling command.
- `PMD-20260917-002` creates only the PM control plane. `PMR-084` added the
  hidden owner profile, and the responsible human released its bootstrap
  session. `PMD-20260918-002` verifies that the single-use first invocation
  under `PMD-20260918-001` selected the exact profile and task fingerprint,
  stayed at clean `main`
  `ea72522a7d6448dfa2f3af841c2511522d5bc228` / tree
  `e157f199636944977fb613b89efce4b559d03404`, used exactly one tool call
  containing only read-only local Git identity/status queries before and
  after, returned the admitted `progress` shape, and changed no path or Git
  metadata. The synchronous `active_session: self` ended with no reservation.
  This closes only `PMR-087`; it does not prove a write-enabled run or
  authorize `PMR-086`.
- The later exact `PMR-086` dispatch was bound to Project Manager
  `9c81f57ff981d18bcdeee324768f857a325d58ce`, request blob
  `18a5343d444ba93485d3143e78d5743b0d0b995f`, and expected clean `main`
  `ea72522a7d6448dfa2f3af841c2511522d5bc228`. It proves only that bounded
  fixture-maintenance run: work `efbfdb8`, durable return `858a73b`, 357 / 0
  contract tests, protected-path preservation, no specialist, no sibling or
  other PMR work, and no push or human gate.
- The owner profile's local-Git exception is limited to repository
  status/identity/diff inspection, staging exact PMR paths, and validated
  local work/return commits. It cannot fetch, pull, push, mutate remotes, tag,
  merge, rebase, amend, stash, reset, clean, switch/create branches or
  worktrees, or rewrite history.
- Maintained scripts only: `scripts/new-session.sh`, `scripts/new-inquiry.sh`,
  `scripts/readonly-inspect.sh`, `scripts/update-workbook.sh`,
  `scripts/validate-session.sh`, `scripts/validate-helium-transfer-queue.sh`
  (run with `--baseline <prior copy>` before recording or mirroring a
  transfer-queue change, per its `AGENT-INTERFACE.md` at `ff12f2f`), and
  `tests/validate-agent.sh`. `WORKBOOK.md` is generated; never edit it by
  hand.
- Session packages default to private; evidence, search, discovery, and
  activity records are append-only, with corrections as superseding records.
- It produces analysis, never review, acceptance, approval, sign-off,
  licensing, publication, or release.
- Its `RESEARCH-SOURCES.md` tier 4 cited the parent-root paths
  `../formal-verification/`, `../HANDOFF.md`, `../COMPONENTS.md`, and
  `../SOT.md`; at `83b97a3` (carried `PMR-004`, 2026-09-04) it cites
  `../project-manager/HANDOFF.md`, `records/`, `queue/LEDGER.md`, and
  `outbox/component-requests.md`. At `eab5f8b` (`PMR-031`) it records the
  parent `HANDOFF.md` as the remaining compatibility redirect and points
  current assurance lookup directly to `../project-manager/records/assurance/`.
  At `5684317` (`PMR-004`), `project-manager` is added to the owner-only
  `scripts/readonly-inspect.sh` registered list. At `231cca4` (`PMR-050`),
  `security-reviewer` is added immediately after it. At
  `ff12f2f` (carried `PMR-015`, 2026-09-05) its "Source-discovery reference
  set" also names `../project-manager/queue/LEDGER.md`.
- At `efde667` (the owner's session, 2026-09-04) the component emits a
  second pull-only queue, `outbox/helium-transfer-queue.md`: `HET-NNN`
  method-transfer inputs with their own lifecycle (`new`, `routed`,
  `recorded`, `deferred`, `declined`, `superseded`) and input state
  (`unaccepted`), outside the `PMQ-NNN` schema; the maintainer mirrors a
  lifecycle change only from an exact owner-side record. `HET-001` (Helium
  Tier 8 endpoint and reusable FV method; target `component://beryllium-repo`)
  was routed as `PMR-016`; on 2026-09-05 the responsible human, acting as the
  Beryllium owner, triaged it, and
  `../records/decisions/PMD-20260905-002-het-001-owner-triage-recorded.md`
  records the disposition as the lifecycle status `recorded` (planning inputs
  only; the input state stays `unaccepted`; not acceptance of any Beryllium
  work), closes `PMR-016`, and hands the maintainer the exact mirror rows as
  `PMR-019`. At `d003dec` (the maintainer's commit of 2026-09-06 through the
  human-run `../scripts/owner-actions.sh --apply-edits`, after the component's
  own `validate-helium-transfer-queue.sh --baseline` passed) the queue shows
  `HET-001` `recorded`, with `routed` and `recorded` history rows dated
  2026-09-06 citing `PMR-016` and `PMD-20260905-002`, `ACTIVITY-002`, and the
  input state still `unaccepted`. Owner commit `62ee356` aligns the handoff;
  `PMR-019` is closed.
  Since `PMD-20260905-001`, the Project Manager
  registers this queue for read-only tracking in `../queue/LEDGER.md` and
  `../scripts/pull-queues.sh`; it never edits that file because class 1
  covers only `outbox/pm-queue.md`.
- Owner commit `4c771c0` adds a third pull interface,
  `outbox/collaboration-requests.md`, and `CRQ-001` for an XRV collaboration
  protocol. Owner commit `62ee356` assigns status mirroring to the maintainer
  and mirrors `CRQ-001` as `routed`; `PMR-036` is closed. XRV owner commit
  `d618935` completes the requested interface, and the maintainer mirrored
  `CRQ-001` as `completed` at `2374115`. Return `f7079fb` removes the residual
  root-handoff wording and records the structured result; checkpoint
  `5e037b1` preserves the owner/tool boundary. `PMR-038` is closed. The prior
  "two surfaces" interface clause was already satisfied and was not changed
  by this invocation.
- Backup: the owner pushed `main` to private `origin` on 2026-09-05
  (`efde667..ff12f2f`) and 2026-09-06 (`ff12f2f..d003dec`) through the
  human-run `../scripts/owner-actions.sh`, each verified with `ls-remote` in
  its log; observed synchronized (0 behind, 0 ahead) at 2026-09-06T10:30Z.
  Owner commit `1ef1ac6` was observed synchronized on 2026-09-15; Project
  Manager carry `c7cc0fa` plus the seven PMR-084 owner commits leave the
  `PMR-085` range eight ahead of `origin/main`. PMR-086 work `efbfdb8` and
  return `858a73b` make ten ahead; separate `PMR-088` tracks those two
  commits. PMR-038 return `f7079fb` and checkpoint `5e037b1` make twelve
  ahead; PMR-004 work `5684317` / return `635719e` make fourteen ahead,
  PMR-050 work `231cca4` / return `692caeb` make sixteen ahead, and PMR-055
  work `70bea16` / return `6d5d03d` historically made eighteen ahead.
  PMR-059 work `9d76048` / return `e6c8aad` made twenty ahead, and PMR-063
  work `62bd071` / return `8b5a301` plus carries `5a646df` / `8da398d`
  historically made twenty-four ahead. `main` was later synchronized 0/0
  with `origin/main` at `3c9d2a3`. On 2026-10-06 maintained inspection
  observes clean `main` at `4cf44d0`, 0 behind / 2 ahead of that
  last-fetched tip: local `d1f2caf` (CRQ-003) and `4cf44d0` (CRQ-004) were
  then unpushed; both are on the private `origin` since the 2026-10-12 split. PMR-089 freezes the exact
  post-`858a73b` closure range at `8b5a301`; PMR-095 and PMR-097 separately
  track the two carries
  without expanding either earlier backup request.

## Outbound queue

`outbox/pm-queue.md` is a source-discovery pull interface. The component
writes rows with status `new` or `unconfirmed`; the Project Manager resolves
them to `accepted`, `duplicate`, `rejected`, or `deferred`. Since `83b97a3`
(carried `PMR-011`) the component's `AGENT-INTERFACE.md`
"Source-discovery queue" uses the same set as the queue header and explains
that `routed` is an intermediate state kept in `../queue/LEDGER.md`. The
Project Manager consumes the queue ledger-first (see `../queue/README.md`)
and applies the status edits itself as class-1 carried writes when this
component is clean (first done at `83b97a3`: fourteen rows). The separate
`outbox/helium-transfer-queue.md` is also consumed ledger-first for `HET-NNN`
tracking, but the PM never edits it; the workbook maintainer mirrors transfer
lifecycle changes from exact owner-side records.

The collaboration queue is not part of the standing class-1 carry authority.
It is read-only to the Project Manager and its maintainer mirrors exact
coordination outcomes. `PMQ-017..020` were accepted after XRV intake and the
class-1 edits were carried at `0501243`.

Owner commit `a46dba2` completes
`AWB-20260914-002-cheri-hypervisor-security-model` and adds
`PMQ-022..026`. `PML-0023`, `PML-0025..0027` are duplicates;
`PML-0024` is accepted at formal-verification commit `784be93`; all five
source statuses were applied at `b93722b`.

Owner commit `2374115` mirrors `CRQ-001` as `completed`, corrects the
`PMQ-023` triage request, and adds `CRQ-002` plus its successor-first
coordination packet. `PMD-20260915-004` pulls `CRQ-002` and routes the three
owner stages as `PMR-052..PMR-054`; `PMR-055` requests its derived `routed`
mirror and correction of the packet's stale `OPEN-001` reference to current
`OPEN-003`. `AGENT-INTERFACE.md` correctly states three pull-only interfaces.
PMR-038 return `f7079fb` and checkpoint `5e037b1` correct the remaining root
handoff state and provide the structured return; the request is closed.

Owner commit `1ef1ac6` adds `PMQ-027..030`. Ledger rows
`PML-0028`, `PML-0029`, and `PML-0031` accept the specification, QEMU series,
and corrected exact OpenSBI pointer after XRV owner work `81ba24e`,
provenance correction `40e076f`, and return `07e86ab` close PMR-058. Their
class-1 source statuses are applied at carry `5a646df`; PMR-095 separately
tracks that one later commit.
PML-0008 and PML-0011 accept the two D4-approved CHERI notes pointers after
PMR-009 work `e95922f` / return `6cb15e3`; class-1 source statuses are
applied at carry `8da398d`, tracked separately by PMR-097.
`PML-0030` rejects `PMQ-029` because `PMQ-030` supersedes it; the exact
class-1 source edit is carried at `c7cc0fa`. PMR-059's repository handoff and
structured return are closed at `e6c8aad`.

## Commands (run by the human, from `../analysis-workbook/`)

```sh
copilot --model claude-opus-5.5 --reasoning-effort max --context long_context --yolo   # PMD-20261108-003
/agent analysis-workbook                  # in Copilot CLI
bash ./tests/validate-agent.sh
bash ./scripts/validate-session.sh [--draft|--baseline <prior-copy>] sessions/AWB-YYYYMMDD-NNN-short-name
bash ./scripts/validate-helium-transfer-queue.sh [--baseline <prior-copy>]
bash ./scripts/update-workbook.sh --check
git diff --check
```

## What the Project Manager may request

Closed 2026-11-26 (152nd turn): `PMR-163` (`PMD-20261125-003`), the
queue identifier collision between `main` and the research line, resolved
by the owner at `0f8dab7` and `61bb7c1` with return `c8162ff` and
checkpoint `2a44ecb`; the reissued pointers are `PMQ-140`..`PMQ-157`.
The twenty new queue rows are routed to OS-security (`PMR-164`) and the
CHERI notes (`PMR-165`). The responsible human backed up `main` to the
private `origin` on 2026-11-26.

`PMR-147` (P3, `PMD-20261108-001`): adopt the project-wide publication gate:
a `Publication gate` instruction section, the trigger phrase `check
publication gate`, the gate command among the allowed commands, and a
contract test, returned without pushing. Housekeeping until publication is
planned; the push-disabled `public` remote stays disabled. Its
prerequisite `PMR-163` closed on 2026-11-26, so it is ready when the
workbook is idle.

A new analysis session on a named aspect and, only after `PMR-052` and
`PMR-053` return, the bounded cap-talk follow-up inquiry under `PMR-054`.
Analysis content and the collaboration queue remain request-only outside
Project Manager carry authority. Nothing treats a session as review or
acceptance. `PMR-124` (CRQ-004 `routed` mirror), `PMR-126` (CRQ-003
`routed` mirror), and `PMR-130` (two-repository rule, hosting note, and
publication-readiness inventory of `main`) closed on 2026-10-12. They closed
from work `a301348`, `f0b8b35`, and `c9d1971`, and return `5db4f2c`, all
produced in one human-started owner session. Mirroring CRQ-004 as
`completed` after verified `PMR-121..PMR-123` returns is a later, separate
request. `PMR-132`, closed on 2026-10-13, had the responsible human back up
the four local commits to the private `origin`; maintained refs verify
them there. The publication decision for `main` stays
with the responsible human; the hidden `analysis-workbook-owner` was not
dispatched.
As of 2026-10-06, `CRQ-003` remained `new`. The
operational housekeeping requests PMR-038, PMR-004, PMR-050,
PMR-055, PMR-059, and PMR-063 are complete; their evidence is retained below,
not presented as new work.
`PMR-063` is closed at work `62bd071` / return `8b5a301`: the user-facing
orchestrator maps `check Project Manager tasking` to the exact fail-closed
resolver and prohibits session-history/task-database/background-agent
fallback.
`PMR-087` is closed by `PMD-20260918-002` after the exact no-write owner
capability probe passed under `PMD-20260918-001`. `PMR-086` is closed from
verified fixture-only work `efbfdb8` and durable return `858a73b`; the queue
and every analysis/session artifact are unchanged, and the suite passes
357 / 0. `PMR-038` is closed from historical work `2374115`, HANDOFF-only
return `f7079fb`, and HANDOFF-only boundary checkpoint `5e037b1`; the
Project Manager performed the fleet todo update that the owner correctly
refused outside its repository boundary. `PMR-088` and prospective
closure-range backup `PMR-089` are separate and undispatched.
`PMR-004` is closed from exact script work `5684317` and durable return
`635719e`; PMR-050 is closed from exact script work `231cca4` and durable
return `692caeb`. PMR-055 is closed from exact three-path work `70bea16` and
durable return `6d5d03d`. PMR-059 is closed from HANDOFF-only work `9d76048`
and durable return `e6c8aad`, binding existing synchronized owner commit
`1ef1ac6` and carry `c7cc0fa` without reapplying them. PMR-063 is closed from
four-path configuration/test work `62bd071` and durable return `8b5a301`.
`PMR-019` and `PMR-036` are closed at `62ee356`. `PMR-015` (the ledger in the source-discovery reference set)
was carried at `ff12f2f` on 2026-09-05. The push of the carried `83b97a3` and
`ff12f2f` was done by the owner at 19:05Z on 2026-09-05 (see "Backup"
above).
