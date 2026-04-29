#!/usr/bin/env bash
# verify-onchain.sh — reproduce every on-chain claim in this repo.
#
# Read-only. Issues no signed transactions, loads no keypair material.
# Requires the Solana CLI (https://docs.solana.com/cli/install) and
# `sha256sum` on PATH.
#
# Usage:
#   ./verify-onchain.sh
#
# Expected runtime: under 60 seconds against public RPC endpoints.

set -euo pipefail

SOLANA="${SOLANA:-solana}"

BOUNTY2_PROGRAM="6qWZvUtfyShbxTQkwjCayk3LuGqTGJwBo2QfkePK5jdJ"
BOUNTY2_VAULT="DVTjorxLQvdtoTmDarSHGBox4VCUPb9QQkDjz8mSUxor"
BOUNTY2_EXPECTED_SHA="7c5b75aff1bd2a3f9ea145b63ee74a0c55d3af50922e802dac63388ef0639d1e"

V1220_PROGRAM="BCGNFw6vDinWTF9AybAbi8vr69gx5nk5w8o2vEWgpsiw"
V1220_EXPECTED_SHA="502088e9cf5e1b38cccd31bbab2df18d4958712fb9456d48669241aaddf4cc93"

V1221_PROGRAM="2SSnp35m7FQ7cRLNKGdW5UzjYFF6RBUNq7d3m5mqNByp"
V1221_EXPECTED_AUTHORITY="A3Mu2nQdjJXhJkuUDBbF2BdvgDs5KodNE9XsetXNMrCK"

WORKDIR="$(mktemp -d)"
trap 'rm -rf "$WORKDIR"' EXIT

dump_and_hash() {
    local program="$1"
    local cluster="$2"
    local label="$3"
    local out="$WORKDIR/$label.so"
    "$SOLANA" program dump "$program" "$out" -u "$cluster" >/dev/null
    local sha
    sha="$(sha256sum "$out" | cut -d' ' -f1)"
    local size
    size="$(wc -c < "$out")"
    printf '  %s  %s  %s bytes\n' "$label" "$sha" "$size" >&2
    echo "$sha"
}

show_program_compact() {
    local program="$1"
    local cluster="$2"
    "$SOLANA" program show "$program" -u "$cluster" \
        | grep -E 'Program Id|Authority|Last Deployed In Slot|Data Length' \
        | sed 's/^/    /'
}

echo "=== bounty 2 target  (mainnet) ==="
echo "  program:    $BOUNTY2_PROGRAM"
show_program_compact "$BOUNTY2_PROGRAM" m
echo "  dump SHA-256:"
sha_b2="$(dump_and_hash "$BOUNTY2_PROGRAM" m bounty2 | tail -n1)"
if [[ "$sha_b2" == "$BOUNTY2_EXPECTED_SHA" ]]; then
    echo "  match: README bpfSha256 == on-chain dump  [OK]"
else
    echo "  match: README bpfSha256 != on-chain dump  [DRIFT]"
    echo "    expected: $BOUNTY2_EXPECTED_SHA"
    echo "    observed: $sha_b2"
fi

echo
echo "=== v12.20 sunsetting  (mainnet) ==="
echo "  program:    $V1220_PROGRAM"
show_program_compact "$V1220_PROGRAM" m
echo "  dump SHA-256:"
sha_v1220="$(dump_and_hash "$V1220_PROGRAM" m v1220 | tail -n1)"
if [[ "$sha_v1220" == "$V1220_EXPECTED_SHA" ]]; then
    echo "  match: SHA recorded in this repo == on-chain dump  [OK]"
else
    echo "  match: drift since audit date 2026-04-29  [DRIFT]"
    echo "    expected: $V1220_EXPECTED_SHA"
    echo "    observed: $sha_v1220"
fi

echo
echo "=== v12.21 devnet ==="
echo "  program:    $V1221_PROGRAM"
show_program_compact "$V1221_PROGRAM" d
authority="$("$SOLANA" program show "$V1221_PROGRAM" -u d \
    | awk '/Authority:/ {print $2}')"
if [[ "$authority" == "$V1221_EXPECTED_AUTHORITY" ]]; then
    echo "  upgrade authority: $authority  [matches expected]"
else
    echo "  upgrade authority: $authority  [changed since audit]"
    echo "    expected: $V1221_EXPECTED_AUTHORITY"
fi

echo
echo "=== bounty 2 insurance vault balance ==="
echo "  vault PDA:  $BOUNTY2_VAULT"
echo -n "  balance:    "
"$SOLANA" balance "$BOUNTY2_VAULT" -u m
echo
echo "  win condition (per bounty 2 README):"
echo "    cause this balance to DECREASE below its current value"
echo "    via public calls to program $BOUNTY2_PROGRAM"

echo
echo "=== done ==="
