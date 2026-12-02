#!/usr/bin/env bash
################################################################################
# run_tests.sh — BATTERY for init.lex_abi.sh (lighter annotation, same house)
#
#   "Do what thou wilt shall be the whole of the Law." — Liber AL I:40
#
# Doctrine date: dies Martis, Moon 10 / Day 5, Anno V:xii e.n.
#   (2026-12-01 e.v. as cross-reference only)
# 93
# Authorship attributed exclusively to Johnathan 'Qasparr' Monroe, ARR,
# All Rights Reserved, Without Prejudice.
# Method: Scientific Illuminism.
#
# MECHANISM: every case runs the REAL selector against fixture cpuinfo
#   files and fixture root trees under fixtures/ — pure bash, no qemu, no
#   ARM hardware, so the battery runs green (or red) on this x86 host.
# DOCTRINE: a case passes only on the FULL claim — expected tier AND
#   expected lib path AND expected exit code — never on the tier alone,
#   because a right tier reached by a wrong road is a wrong selector.
#   Each case prints PASS or FAIL with its number and name; the battery
#   prints a total count and exits non-zero if any case failed.
#
#   93 — Live, Love, and let Love, Live.
################################################################################

set -u

# MECHANISM: paths resolve from THIS script's own directory, so the
#   battery can be invoked from any working directory and still weigh the
#   fixtures that live beside it.
TESTS_DIR="$(cd "$(dirname "$0")" && pwd)"
SELECTOR="$(cd "$TESTS_DIR/.." && pwd)/init.lex_abi.sh"
FIX="$TESTS_DIR/fixtures"

PASS_COUNT=0
FAIL_COUNT=0

# MECHANISM: report VERDICT CASE-NAME — one line per case, counters kept
#   here so no case body can forget to count itself.
report() {
    if [ "$1" = "PASS" ]; then PASS_COUNT=$((PASS_COUNT + 1)); else FAIL_COUNT=$((FAIL_COUNT + 1)); fi
    printf '%s: %s\n' "$1" "$2"
}

# MECHANISM: run_selector CPUINFO ROOT [NO_FLOOR] — runs the selector with
#   the testability env overrides, captures combined output in OUT and the
#   exit code in RC. NO_FLOOR, when given as "1", sets the test hook.
run_selector() {
    if [ "${3:-0}" = "1" ]; then
        OUT="$(LEX_ABI_CPUINFO="$1" LEX_ABI_ROOT="$2" LEX_ABI_NO_FLOOR=1 bash "$SELECTOR" 2>&1)"
        RC=$?
    else
        OUT="$(LEX_ABI_CPUINFO="$1" LEX_ABI_ROOT="$2" bash "$SELECTOR" 2>&1)"
        RC=$?
    fi
}

# MECHANISM: expect_tier CASE-NAME EXPECTED-TIER EXPECTED-LIB — the shared
#   assertion for every seating case: exit 0, exact TIER line, exact
#   LIB_PATH line, and at least one EVIDENCE line (a verdict without
#   evidence fails even when the verdict is right — the selector's own
#   doctrine, enforced by its own battery).
expect_tier() {
    if [ "$RC" -eq 0 ] \
        && printf '%s\n' "$OUT" | grep -qx "TIER=$2" \
        && printf '%s\n' "$OUT" | grep -qx "LIB_PATH=$3" \
        && printf '%s\n' "$OUT" | grep -q '^EVIDENCE: '; then
        report PASS "$1"
    else
        report FAIL "$1 (rc=$RC; wanted TIER=$2 LIB_PATH=$3)"
        printf '%s\n' "$OUT" | sed 's/^/    | /'
    fi
}

# --- Case 1: Tier 1 pass — asimd present AND armv22x dir present -------------
run_selector "$FIX/cpuinfo-v22x.txt" "$FIX/root-tier1"
expect_tier "case 1: Tier 1 pass (asimd + armv22x dir) -> ARMv22X" "ARMv22X" "/system/lib64/armv22x"

# --- Case 2: asimd present, armv22x dir MISSING -> fall through to Tier 2 ----
# DOCTRINE: the founder's gate is a conjunction; one witness alone seats
#   nothing. The v9 flags in this fixture carry it to the correct lower
#   tier, ARMv9X — not to the floor, and never to ARMv22X.
run_selector "$FIX/cpuinfo-v22x.txt" "$FIX/root-no-v22x"
expect_tier "case 2: asimd without armv22x dir -> falls to ARMv9X" "ARMv9X" "/system/lib64/armv9x"

# --- Case 3: armv22x dir present, asimd ABSENT -> fall through to Tier 2 -----
# DOCTRINE: the mirror of case 2 — installed goods without the chip's
#   testimony seat nothing at Tier 1 either.
run_selector "$FIX/cpuinfo-no-asimd.txt" "$FIX/root-tier1"
expect_tier "case 3: armv22x dir without asimd -> falls to ARMv9X" "ARMv9X" "/system/lib64/armv9x"

# --- Case 4: Tier 2 — v9 flags + armv9x dir, no armv22x dir ------------------
run_selector "$FIX/cpuinfo-v9.txt" "$FIX/root-v9"
expect_tier "case 4: Tier 2 pass (v9 flags + armv9x dir) -> ARMv9X" "ARMv9X" "/system/lib64/armv9x"

# --- Case 5: Tier 3 — asimd/fp only + armv8x dir ------------------------------
run_selector "$FIX/cpuinfo-v8.txt" "$FIX/root-v8"
expect_tier "case 5: Tier 3 pass (asimd/fp only + armv8x dir) -> ARMv8X" "ARMv8X" "/system/lib64/armv8x"

# --- Case 6: the floor — bare cpuinfo, no lib dirs at all ---------------------
run_selector "$FIX/cpuinfo-bare.txt" "$FIX/root-bare"
expect_tier "case 6: armeabi floor (bare cpuinfo, no dirs) -> armeabi" "armeabi" "/system/lib/armeabi"

# --- Case 7: no-fit refusal — floor disabled by the test hook -----------------
# MECHANISM: asserts BOTH halves of the refusal contract: non-zero exit
#   AND the named refusal string, byte-for-byte.
run_selector "$FIX/cpuinfo-bare.txt" "$FIX/root-bare" 1
if [ "$RC" -ne 0 ] && printf '%s\n' "$OUT" | grep -qF "REFUSAL: NO TIER FITS — ladder exhausted"; then
    report PASS "case 7: no-fit refusal (floor disabled) -> non-zero + named refusal"
else
    report FAIL "case 7: no-fit refusal (rc=$RC; wanted non-zero + named refusal)"
    printf '%s\n' "$OUT" | sed 's/^/    | /'
fi

# --- Case 8: ladder-order self-check ------------------------------------------
# MECHANISM: extract the selector's cascade in file order — the lines
#   TIER_NAME="<tier>" are the seating assignments, one per tier, in walk
#   order — and compare the sequence to the doctrine's ladder. If a future
#   edit reorders the cascade, this case turns red before the reordered
#   selector can seat a wrong tier in silence.
ORDER="$(grep -E 'TIER_NAME="[A-Za-z]' "$SELECTOR" | sed 's/.*TIER_NAME="//; s/".*//' | paste -sd, -)"
if [ "$ORDER" = "ARMv22X,ARMv9X,ARMv8X,armeabi" ]; then
    report PASS "case 8: ladder order = ARMv22X, ARMv9X, ARMv8X, armeabi"
else
    report FAIL "case 8: ladder order (got: $ORDER)"
fi

# --- Cases 9–11: the v2 build (2026-12-01) — the Tier 3 flag coordinate ------
# DOCTRINE: these cases exist because the v1 battery never weighed the
#   coordinate the v2 scope flagged: v9-flagged silicon whose armv9x
#   directory is unseated. Derivation v1's honesty clause dropped it to
#   the floor untested; derivation v2 seats it one rung down, under the
#   founder's "Defaults" wording and the NO-CLIFF law. The battery now
#   proves the seat, the further descent, and the baseline's pair.

# --- Case 9: v9 flags + armv9x dir MISSING + armv8x dir present -> ARMv8X ----
# MECHANISM: cpuinfo-v9 carries sve2/bf16/i8mm; root-v9-fall seats ONLY
#   armv8x. Tier 2 misses on its directory; Tier 3 (v2) binds.
run_selector "$FIX/cpuinfo-v9.txt" "$FIX/root-v9-fall"
expect_tier "case 9: v9 flags, armv9x unseated, armv8x seated -> ARMv8X (one-rung descent)" "ARMv8X" "/system/lib64/armv8x"

# --- Case 10: v9 flags + NO lib dirs at all -> armeabi floor ------------------
# DOCTRINE: descent continues past every unseated directory to the
#   floor; totality holds even for v9 testimony with no goods behind it.
run_selector "$FIX/cpuinfo-v9.txt" "$FIX/root-bare"
expect_tier "case 10: v9 flags, no dirs -> armeabi floor" "armeabi" "/system/lib/armeabi"

# --- Case 11: fp WITHOUT asimd + armv8x dir -> floor (baseline is a pair) -----
# DOCTRINE: derivation v2 seats the Spec §V formula {fp, asimd} ⊆
#   Features — both witnesses, as §1's two-witness rule requires. One
#   witness alone seats nothing above the floor.
run_selector "$FIX/cpuinfo-fp-only.txt" "$FIX/root-v8"
expect_tier "case 11: fp only, no asimd, armv8x seated -> armeabi (baseline pair required)" "armeabi" "/system/lib/armeabi"

# --- Cases 12–14: the VIRTUAL WITNESS (2026-12-01, the founder's road) -------
# DOCTRINE: these cases weigh the CAPTURED TESTIMONY of a live virtual
#   device, not a hand-written fixture. cpuinfo-virtual.txt is the
#   /proc/cpuinfo of the QEMU virt guest of the Virtual Witness build,
#   cut unedited from its serial log (seat: ../witness-virtual/); the
#   root-virtual-* trees reconstruct, directory for directory, the
#   /system/lib64 trees that guest built in its own root and was judged
#   against at the selector's defaults (runs A–C of the witness). The
#   guest's own verdicts and these must agree tier for tier — if they
#   ever part, either the capture or the selector has drifted, and the
#   battery turns red at the coordinate. The founder's ruling of
#   2026-12-01 21:43 EST governs the standing of this testimony:
#   "cross platform is cross platform."

# --- Case 12: virtual testimony + full tree -> ARMv22X (guest run A) --------
run_selector "$FIX/cpuinfo-virtual.txt" "$FIX/root-virtual-full"
expect_tier "case 12: virtual witness, full tree -> ARMv22X (guest run A)" "ARMv22X" "/system/lib64/armv22x"

# --- Case 13: virtual testimony + armv22x unseated -> ARMv9X (guest run B) --
run_selector "$FIX/cpuinfo-virtual.txt" "$FIX/root-virtual-nov22x"
expect_tier "case 13: virtual witness, armv22x unseated -> ARMv9X (guest run B)" "ARMv9X" "/system/lib64/armv9x"

# --- Case 14: virtual testimony + armv9x unseated -> ARMv8X (guest run C) ---
# DOCTRINE: the Tier 3 coordinate, now weighed on presented v9 testimony
#   captured from a running device, not on a composed fixture: the
#   one-rung descent of derivation v2, witnessed.
run_selector "$FIX/cpuinfo-virtual.txt" "$FIX/root-virtual-v8only"
expect_tier "case 14: virtual witness, armv9x unseated -> ARMv8X (guest run C, the Tier 3 coordinate)" "ARMv8X" "/system/lib64/armv8x"

# --- Case 15: witness fallback sourcing (the founder's fallback ruling) -----
# DOCTRINE: the founder's ruling, 2026-12-01 21:45 EST, verbatim:
#   "Pricisely and it should fallback to either one if needed to."
#   The witness apparatus therefore sources its testimony from EITHER
#   presentation: a seated PHYSICAL capture (fixtures/cpuinfo-physical.txt)
#   supplies the testimony when one is seated; otherwise the VIRTUAL
#   capture supplies it — and the rule runs in the other direction on the
#   same terms, either presentation, whichever is in hand. Under his
#   ruling of 21:43 EST the fallback crosses no boundary of kind:
#   "cross platform is cross platform." The resolver prints its choice as
#   a WITNESS-SOURCE line, so no run's testimony is ever anonymous.
# MECHANISM: witness_cpuinfo resolves the path; today's seats hold only
#   the virtual capture, so the fallback lands there and the case pins
#   the mechanism at today's coordinate (full tree -> ARMv22X). When a
#   physical capture is seated, this same case weighs it instead, and
#   its expectation is re-pinned by whoever seats it, in the open.
witness_cpuinfo() {
    if [ -f "$FIX/cpuinfo-physical.txt" ]; then
        printf '%s\n' "$FIX/cpuinfo-physical.txt"
    else
        printf '%s\n' "$FIX/cpuinfo-virtual.txt"
    fi
}
WITNESS_CPUINFO="$(witness_cpuinfo)"
printf 'WITNESS-SOURCE: %s\n' "$WITNESS_CPUINFO"
run_selector "$WITNESS_CPUINFO" "$FIX/root-virtual-full"
expect_tier "case 15: witness fallback sourcing (physical if seated, else virtual) -> ARMv22X on the full tree" "ARMv22X" "/system/lib64/armv22x"

# --- Total ---------------------------------------------------------------------
TOTAL=$((PASS_COUNT + FAIL_COUNT))
printf 'TOTAL: %d/%d passed, %d failed\n' "$PASS_COUNT" "$TOTAL" "$FAIL_COUNT"
[ "$FAIL_COUNT" -eq 0 ]
