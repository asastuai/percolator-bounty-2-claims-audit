# Claims matrix — 12 issues mapped

All twelve issues in scope were closed at audit time (2026-04-29) with
no maintainer comment visible on any thread. Each row links to the
canonical issue; mechanism walk-throughs are not duplicated here.

The columns:

- **Target program** — the program identifier the issue actually
  examines, regardless of whether the issue body uses the word
  "mainnet" abstractly. Inferred from explicit program-ID quotes in
  the issue body.
- **Execution context** — what the issue's PoC actually ran against.
  *local* = test-validator with the dumped mainnet binary preloaded;
  *live read* = on-chain state read, no execution; *n/a* = the issue
  is not an exploit claim.
- **Class** — coarse category. *exploit* = mechanism description
  with PoC; *[CLAIM]* = formal bounty claim filed under that header;
  *static-audit* = source-code review, no on-chain reference;
  *build/abi* = code or build-time inconsistency, not exploit;
  *provenance* = SHA / manifest verification.

| # | Author | Date | Target program | Execution | Class | Issue link |
|---|---|---|---|---|---|---|
| 17 | 0x-SquidSol | 2026-04-28 | **v12.20** (`BCGN…`) | n/a | provenance | [#17](https://github.com/aeyakovenko/percolator-cli/issues/17) |
| 22 | abhay | 2026-04-27 | **v12.20** (`BCGN…`) | local | exploit | [#22](https://github.com/aeyakovenko/percolator-cli/issues/22) |
| 23 | Genmin | 2026-04-27 | **v12.20** (`BCGN…`, market `5ZamUk…`) | local sim | [CLAIM] | [#23](https://github.com/aeyakovenko/percolator-cli/issues/23) |
| 24 | moneymikebre | 2026-04-27 | **v12.20** (`BCGN…`) | live read | exploit-analysis | [#24](https://github.com/aeyakovenko/percolator-cli/issues/24) |
| 27 | ThatBoyTimiy | 2026-04-24 | source only (no on-chain ID) | n/a | static-audit | [#27](https://github.com/aeyakovenko/percolator-cli/issues/27) |
| 28 | abhay | 2026-04-27 | **v12.20** (`BCGN…`) | local | exploit | [#28](https://github.com/aeyakovenko/percolator-cli/issues/28) |
| 29 | abhay | 2026-04-27 | **v12.20** (`BCGN…`, by reference to #22) | local | safety-control | [#29](https://github.com/aeyakovenko/percolator-cli/issues/29) |
| 31 | kai-builds-ai | 2026-04-27 | n/a (CLI ↔ wrapper) | n/a | build/abi | [#31](https://github.com/aeyakovenko/percolator-cli/issues/31) |
| 32 | Joingithubstyle | 2026-04-28 | n/a (CLI commands) | n/a | code/PR-extension | [#32](https://github.com/aeyakovenko/percolator-cli/issues/32) |
| **33** | **0x-SquidSol** | 2026-04-27 | **bounty 2** (`6qWZvU…`, commit `cc0650a`) | local replay, mainnet feasibility claimed | exploit | [#33](https://github.com/aeyakovenko/percolator-cli/issues/33) |
| 34 | aiiiisol | 2026-04-27 | unspecified | unspecified | exploit (theoretical) | [#34](https://github.com/aeyakovenko/percolator-cli/issues/34) |
| **35** | **Genmin** | 2026-04-28 | **bounty 2** (`6qWZvU…`) | local replay, explicitly *not* mainnet | [CLAIM] | [#35](https://github.com/aeyakovenko/percolator-cli/issues/35) |

## Aggregate

- **Bounty 2 target (`6qWZvU…`)**: 2 issues (#33, #35). Both run as
  local replays. Neither submits an on-chain transaction signature
  against the bounty 2 program.
- **v12.20 (`BCGN…`)**: 6 issues (#17, #22, #23, #24, #28, #29). Five
  are local exploit / safety-control reproductions; #17 is a
  provenance discrepancy.
- **Source / build / CLI**: 3 issues (#27, #31, #32). None target a
  deployed program ID.
- **Unspecified**: 1 issue (#34). Theoretical mechanism, no program
  identifier in the body, no execution context.

## Two observations the matrix surfaces

1. The bounty 2 target itself has only two filed issues, both local
   replays. The other ten issues either target a different program or
   are not exploit claims against any deployed program. A reader
   skimming "12 closed issues" without disaggregating may assume far
   more competition for bounty 2 than the matrix shows.
2. No `[CLAIM]`-marked issue (#23, #35) cites an on-chain transaction
   signature against the bounty 2 program. Both #33 and #35 reproduce
   on a local validator preloaded with the dumped binary. The
   maintainer's prior treatment of
   [#62](https://github.com/aeyakovenko/percolator-cli/issues/62)
   (closed informational, with a note about litesvm-only execution)
   is publicly available context for how this class of artifact has
   been triaged before.
