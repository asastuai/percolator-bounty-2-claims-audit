# Target disambiguation — three structural findings

## Findings

1. **Issue #17 is about v12.20, not bounty 2.** The "actual on-chain
   SHA" cited in the title-grabbing provenance issue belongs to the
   deprecating market, not the active bounty target. The bounty 2
   binary's identity matches the README byte-for-byte.

2. **Of 12 closed issues, only 2 actually target the bounty 2 program
   (`6qWZvU…`).** The other 10 either describe the v12.20 sunsetting
   program, source/CLI state, or carry no on-chain identifier. Public
   discourse mixes two distinct programs deployed on the same mainnet.

3. **No closed issue attaches an on-chain transaction signature
   against `6qWZvU…`.** The two that target it (#33, #35) reproduce
   on local validators preloaded with the dumped binary. The vault
   PDA balance increased by +1.10 SOL during the audit window.

The body of this file expands each finding with sourcing. Each is
derived from cross-referencing
[`on-chain-state.md`](./on-chain-state.md) with
[`claims-matrix.md`](./claims-matrix.md), and each is sourced to
either an on-chain reading or a public-issue URL.

## §1 — Issue #17 is about v12.20, not bounty 2

[Issue #17](https://github.com/aeyakovenko/percolator-cli/issues/17)
reports that the build-provenance manifest does not match the
deployed binary or a fresh source rebuild, and surfaces three
distinct SHA-256 hashes. The natural reading of the title — *"Build
provenance manifest doesn't match deployed binary or fresh source
rebuild (3 different SHAs)"* — invites the conclusion that the bounty
2 target's identity is in doubt.

It is not. The "actual on-chain" SHA cited in #17 is
`502088e9cf5e1b38cccd31bbab2df18d4958712fb9456d48669241aaddf4cc93`
at 395,368 bytes. That is the v12.20 program (`BCGN…`), per
`solana program show BCGNFw6vDinWTF9AybAbi8vr69gx5nk5w8o2vEWgpsiw -u m`.
The bounty 2 program (`6qWZvU…`) returns
`7c5b75aff1bd2a3f9ea145b63ee74a0c55d3af50922e802dac63388ef0639d1e`
at 447,504 bytes, which matches the README claim character-for-character.

The provenance issue raised by #17 is real, but it applies to the
deprecating market, not to the active bounty target. Adjudication of
bounty 2 should not be coupled to the resolution of #17.

## §2 — Of 12 closed issues, only 2 actually target the bounty 2 program

The matrix shows that 10 of the 12 issues either describe a different
program, are not exploit claims, or do not name a target. Only
[#33](https://github.com/aeyakovenko/percolator-cli/issues/33) (`0x-SquidSol`,
2026-04-27) and
[#35](https://github.com/aeyakovenko/percolator-cli/issues/35) (`Genmin`,
2026-04-28) reference the bounty 2 commit `cc0650a` or program
`6qWZvU…` directly. Both ran as local replays against the dumped
binary; neither submitted an on-chain transaction signature against
the bounty 2 program.

Surfaced impact: a reader counting "12 closed insurance-drain issues"
may overestimate how contested the bounty 2 *target itself* is. The
public discourse mixes two distinct programs deployed on the same
mainnet, and the deprecating one (`BCGN…`) accounts for half the
issue volume.

## §3 — Win condition evidence on mainnet

The maintainer stated the bounty 2 win condition publicly as *"the
goal is to get insurance balance to drop at all on mainnet, not just
drain it."* The README adds the mechanism: *"cause
`engine.insurance_fund.balance` to decrease below its current value
via any sequence of public calls."*

Two factual observations from the matrix and the on-chain readings:

First, none of the 12 closed issues attaches an on-chain transaction
signature against `6qWZvU…`. The two issues that target it (#33, #35)
reproduce mechanisms on local validators preloaded with the dumped
binary, not on mainnet.

Second, the insurance vault PDA balance increased by +1.10 SOL over
the ~20-hour reading window captured in
[`on-chain-state.md`](./on-chain-state.md).

The first observation states what the closed issues do and do not
contain. The second states the current vault reading. Whether either
reflects on the win condition is for the maintainer to determine.

## What the three observations clarify

Combined: ten of the twelve closed issues either target a different
deployed program or are not exploit claims against any deployed
program. The bounty 2 binary's identity matches the README
byte-for-byte. The vault balance reading and the absence of attached
transaction signatures define the current evidentiary status of any
drain claim. Resolving #17 against v12.20 does not affect the bounty
2 target's binary integrity, which is independently verifiable.

This file makes no claim about whether any of the 12 mechanisms could,
if executed against the bounty 2 program with on-chain transactions,
satisfy the win condition. That assessment is left to the maintainer
and the original issue authors.
