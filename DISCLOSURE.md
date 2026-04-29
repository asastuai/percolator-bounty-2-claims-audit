# Disclosure protocol

This audit deliberately publishes only synthesis over already-public
artifacts. Nothing in the current commits names a new attack vector,
a previously undisclosed mechanism, or a path absent from the closed
issues.

If, in the course of further work on this repo, a finding surfaces
that is genuinely new (not present in any public issue, not derivable
from #27's audit document, not implied by the matrix in
`claims-matrix.md`), it does **not** go into a public commit until
the maintainer has had a chance to triage it.

## Channel of first contact

In order:

1. The `aeyakovenko/percolator-cli` repository's `SECURITY.md` if
   one exists at the time of disclosure.
2. The contact email or DM listed by `@aeyakovenko` on the project's
   public surfaces (Twitter / Telegram / GitHub profile).
3. Failing the above, a private GitHub issue prefixed
   `[DISCLOSURE-PRIVATE]` containing only a request for a private
   contact channel — never the finding itself.

A 14-day quiet period follows first contact before any public note
about the existence of a finding is made. The finding's content
follows whatever timeline the maintainer indicates is appropriate
for that severity class.

### For the audit dated 2026-04-29

Material exists that, for disclosure-hygiene reasons, is not
published in this repo. Communicated to the maintainer via the above
channels concurrent with this repo's public release.

## Scope of "new"

For the purpose of this protocol, a finding is *new* if it is not:

- Quoted, referenced, or derivable from any of the 12 closed issues
  in `claims-matrix.md`.
- Quoted, referenced, or derivable from
  [`percolator-security-audit.md`](https://github.com/user-attachments/files/27033689/percolator-security-audit.md)
  attached to issue #27.
- Visible in the `aeyakovenko/percolator-cli` README or
  `percolator-stress/max_risk.md`.
- Surfaced by the on-chain reads in `reproduction/verify-onchain.sh`.

Anything else — including but not limited to: a path through the
deployed bytes that the listed sources do not name, a configuration
mistake the listed sources do not flag, an account-aliasing route
not enumerated in #27 — is treated as new under this protocol.

## What this repo is not

This repo is not a substitute for the maintainer's adjudication
process, is not a public scoreboard, and does not assert any of the
12 closed issues to be valid or invalid bounty winners. Whether a
local replay against a dumped binary satisfies the bounty 2 win
condition is a maintainer-side judgment call, not an audit-side one.
