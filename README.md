# percolator-bounty-2-claims-audit

An on-chain-verified audit of the public claims filed against
[`aeyakovenko/percolator-cli`](https://github.com/aeyakovenko/percolator-cli)
Mainnet Bounty 2, surfacing three structural findings about target
identity, claim distribution, and current evidentiary status.

## What this repo is

This repo does three specific things:

1. Verifies the on-chain identity of the three Percolator programs visible
   to the bounty hunter community (`6qWZvU…` bounty 2 mainnet, `BCGN…` v12.20
   sunsetting, `2SSnp…` v12.21 devnet) with reproducible SHA-256 evidence.
2. Maps each of the 12 issues filed since 2026-04-23 against those three
   programs, against execution context (local vs live), and against
   issue class (exploit / claim / build / audit).
3. Surfaces three structural observations that follow from cross-referencing
   (1) and (2) but require both to surface.

It does **not** describe new attack vectors, replicate public PoCs, or
re-derive the mechanism walks-throughs already present in the source
issues. Where the same content already exists in a closed issue, this
repo links to that issue and stops.

## Why publish it

The bounty 2 framing, per the maintainer's public statement, is to
"get insurance balance to drop at all on mainnet, not just drain it"
and to "find a bug, submit an issue to the repo." The closed-issue
stream grew from 1 to 12 over six days (2026-04-23 → 2026-04-28).
Some issues target the bounty 2 program; others target the sunsetting
v12.20 program but reference "mainnet" in a way readers may conflate.
A clean synthesis layer documents the discourse for future hunters
and reduces duplicate-claim noise.

## Author

Juan Cruz Maisu — Buenos Aires, Argentina — `juancmaisu@outlook.com` —
[github.com/asastuai](https://github.com/asastuai).

Background work:

- [Proof of Context](https://github.com/asastuai/proof-of-context) —
  attestation-as-settlement primitives for decentralized ML
- [SUR Protocol](https://github.com/asastuai/sur-protocol) —
  agent-native Solana perp DEX with A2A dark pool, MCP server tooling,
  and x402 settlement rails
- [intent-cipher](https://crates.io/crates/intent-cipher) — published
  Rust crate

Not affiliated with Eigen Labs, Anza, Solana Foundation, or the
Percolator team.

I am not currently a claimant on Bounty 2 and have no submitted issue
against `6qWZvU…`.

## Method

This audit was conducted with AI-assisted analysis (Claude). All
on-chain reads and SHA verifications are reproducible via the included
script (`reproduction/verify-onchain.sh`) and were validated end-to-end
against the public artifacts before publication. Where the AI surfaced
a reading, it was checked against the public artifact before
inclusion.

## Available on request

The audit surfaced material that, for disclosure-hygiene reasons, is
not appropriate to publish here. None of it affects the bounty 2
target's binary integrity. Communicated to the maintainer through the
channels in [`DISCLOSURE.md`](./DISCLOSURE.md) concurrent with this
repo's public release.

## Ethical limits

- White-hat scope only.
- Public chain state and public GitHub artifacts are the only sources.
- No new attack vectors are published here. If genuinely new findings
  surface during the audit, they go through `DISCLOSURE.md` first, not
  into a public commit.
- No live mainnet execution is performed against the bounty target. The
  `reproduction/verify-onchain.sh` script issues only read-only RPC
  calls.

## File index

- [`on-chain-state.md`](./on-chain-state.md) — verified SHA-256 table
  for the three programs, plus insurance-vault balance tracking.
- [`claims-matrix.md`](./claims-matrix.md) — one-row-per-issue mapping of
  the 12 closed issues to target program, execution context, and class.
- [`target-disambiguation.md`](./target-disambiguation.md) — three
  structural observations that follow from the matrix and the on-chain
  state.
- [`reproduction/verify-onchain.sh`](./reproduction/verify-onchain.sh)
  — single bash recipe to reproduce every on-chain claim in this repo
  in under 60 seconds.
- [`DISCLOSURE.md`](./DISCLOSURE.md) — channel and protocol for any
  finding that turns out to be genuinely novel.

## Provenance

Every claim in this repo is either:

- **On-chain verifiable.** A `solana program dump` / `solana balance` /
  `solana program show` invocation that anyone with the Solana CLI can
  rerun against the public RPC and obtain identical bytes.
- **Public-issue derived.** A direct link to the issue number and a
  one-line summary, never a paraphrase of the mechanism.

The audit was conducted on 2026-04-29. Where on-chain numbers are
quoted, the reading slot is recorded; later readings may differ on
the vault balance line, which is a live trading account.

## License

CC BY 4.0 for the prose. The `verify-onchain.sh` script is MIT.
