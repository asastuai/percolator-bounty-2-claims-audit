# On-chain state — three Percolator programs

Reading slot: 458,500,000-class (mainnet) / 414,000,000-class (devnet),
captured 2026-04-29 against `https://api.mainnet-beta.solana.com` and
`https://api.devnet.solana.com`. Reproducible via
[`reproduction/verify-onchain.sh`](./reproduction/verify-onchain.sh).

## Program identity table

| Program ID | SHA-256 of deployed bytes | Size (bytes) | Upgrade authority | Network | Last deploy slot | Source link |
|---|---|---|---|---|---|---|
| `6qWZvUtfyShbxTQkwjCayk3LuGqTGJwBo2QfkePK5jdJ` | `7c5b75aff1bd2a3f9ea145b63ee74a0c55d3af50922e802dac63388ef0639d1e` | 447,504 | `none` (BURNED) | mainnet | 416,034,205 | bounty 2 target ([README](https://github.com/aeyakovenko/percolator-cli/blob/master/README.md)) |
| `BCGNFw6vDinWTF9AybAbi8vr69gx5nk5w8o2vEWgpsiw` | `502088e9cf5e1b38cccd31bbab2df18d4958712fb9456d48669241aaddf4cc93` | 395,368 | `none` (BURNED) | mainnet | 414,977,364 | v12.20 (sunsetting per repo activity 2026-04-22) |
| `2SSnp35m7FQ7cRLNKGdW5UzjYFF6RBUNq7d3m5mqNByp` | `de60533d92e1446f4e65054d68afb5b79168a3e2cb6a78cb60397ebff7227734` | 447,520 | `A3Mu2nQdjJXhJkuUDBbF2BdvgDs5KodNE9XsetXNMrCK` | devnet | 458,446,487 | v12.21 (current dev target) |

The three rows describe three different deployed binaries. They share a
codebase ancestry but differ at the byte level. Confusing them is
adjudication-relevant; see [`target-disambiguation.md`](./target-disambiguation.md).

## Bounty-2 SHA confirms the README claim

The `aeyakovenko/percolator-cli` README quotes
`bpfSha256 = 7c5b75aff1bd2a3f9ea145b63ee74a0c55d3af50922e802dac63388ef0639d1e`
for the bounty 2 target. A fresh `solana program dump` on 2026-04-29
returns bytes whose SHA-256 matches that string exactly. There is no
drift between the README claim and the running binary.

This bears stating because issue
[#17](https://github.com/aeyakovenko/percolator-cli/issues/17)
("Build provenance manifest doesn't match deployed binary or fresh
source rebuild — 3 different SHAs") is sometimes referenced as
casting doubt on the bounty 2 binary's identity. That issue is *not*
about the bounty 2 target; the SHAs it cites match the v12.20
program's deployed bytes (`502088e9cf5e…`, 395,368 bytes), not the
bounty 2 program. See `target-disambiguation.md` §1.

## Insurance-vault balance — bounty 2

| Reading slot / time | Vault PDA balance | Source |
|---|---|---|
| ~2026-04-28 22:00 UTC | 5.334 SOL | Pre-existing reading recorded prior to this audit |
| ~2026-04-29 18:00 UTC | 6.438 SOL | This audit, `solana balance DVTjorxLQvdtoTmDarSHGBox4VCUPb9QQkDjz8mSUxor -u m` |
| Δ over ~20 hours | **+1.10 SOL** | active trading-fee accumulation, not a drain |

The win condition stated in the bounty 2 README is that
`engine.insurance_fund.balance` *decreases* below its current value.
Between the two readings above, the vault PDA's lamport balance
*increased*. No claim of an actual balance decrease against the bounty
2 program has been accompanied by an on-chain transaction signature
in any of the 12 closed issues (see `claims-matrix.md`).

## Reproduction

```bash
./reproduction/verify-onchain.sh
```

Reads each of the three programs, prints the SHA-256 / size /
authority lines, and the current vault balance. No write
transactions, no signed messages, no keypair material loaded.
