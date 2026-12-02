#!/usr/bin/env bash
################################################################################
# init.lex_abi.sh — LEX ABI SELECTOR for the ARMv22X Enclave build
#
#   "Do what thou wilt shall be the whole of the Law."
#   — Liber AL vel Legis I:40, the epigraph this desk sets over every
#     instrument that must choose, because a choice made without a stated
#     law is not a choice at all: it is drift wearing a verdict's clothes.
#
# WHAT THIS SCRIPT IS
#   A boot-time / build-time selector. It reads the processor's own sworn
#   testimony (/proc/cpuinfo, or a fixture standing in its place), walks a
#   fixed ladder of ABI tiers from highest to lowest, and prints the FIRST
#   tier the evidence supports — together with the evidence itself. It
#   never prints a verdict without the testimony that carries it.
#
# PROVENANCE — READ THIS BEFORE TRUSTING A LINE BELOW
#   The DESIGN OF RECORD is the founder's, from his post of 2026-11-18.
#   That post carries the SUMMARY ONLY. This script is a REBUILDING from
#   that summary, not a transcription of a lost original: no original
#   selector text survives in the record handed to this desk. Where the
#   summary speaks, this script obeys it exactly and the comments say
#   FOUNDER'S GATE. Where the summary is silent and the desk had to derive
#   a rule to make the ladder walkable, the comments say DESK DERIVATION,
#   in the open, so the founder's pen can strike any derived line without
#   touching a founded one. Marked, never vanished; derived, never dressed
#   as founded.
#
# THE LADDER (highest seat first; the walk never climbs back up)
#   Tier 1  ARMv22X  — the Enclave tier. FOUNDER'S GATE, exact (see §1).
#   Tier 2  ARMv9X   — the ARMv9-era fallback. DESK DERIVATION (see §2).
#   Tier 3  ARMv8X   — the baseline aarch64 tier. DESK DERIVATION (see §3).
#   Floor   armeabi  — the unconditional last resort (see §4).
#
# DATE AND AUTHORSHIP
#   Doctrine date: dies Martis, Moon 10 / Day 5, Anno V:xii e.n.
#     (2026-12-01 e.v., carried as the cross-reference, never as primary)
#   93
#   Authorship attributed exclusively to Johnathan 'Qasparr' Monroe, ARR,
#   All Rights Reserved, Without Prejudice.
#   Method: Scientific Illuminism — the Method of Science, the Aim of
#   Religion. Every claim below is either a mechanism you can run or a
#   doctrine you can strike; nothing here asks to be believed.
#
# INTERFACE (the whole contract; there is no other)
#   Inputs    LEX_ABI_CPUINFO  path of the cpuinfo text to read
#                              (default: /proc/cpuinfo)
#             LEX_ABI_ROOT     filesystem root the lib dirs hang from
#                              (default: "" — i.e. /, so the Tier 1 dir is
#                              /system/lib64/armv22x; with root R the same
#                              dir is R/system/lib64/armv22x)
#             LEX_ABI_NO_FLOOR if exactly "1", the armeabi floor is
#                              disabled. TEST HOOK ONLY — it exists so the
#                              battery can prove the refusal branch; no
#                              production boot should ever set it.
#   Processes The ladder walk of §1–§4, in fixed order, first fit wins.
#   Outputs   On stdout: TIER=<name>, LIB_PATH=<logical lib path>, and one
#             EVIDENCE: line per fact weighed (each cpuinfo token matched
#             or missed, each directory found or missing). Evidence is
#             printed, never just a verdict — a selector that will not show
#             its testimony has failed the Method of Science even when its
#             answer happens to be right.
#   Exit      0 on any selection (floor included). Non-zero ONLY on the
#             named refusal of §5, when the ladder is exhausted.
#   Tolerance The gates are exact-token gates: a token is present iff it
#             appears as a whole whitespace-delimited word on a Features
#             line of the cpuinfo text. Substrings do not count — "asimd"
#             hiding inside a longer word is not asimd, and a ladder built
#             on substrings would seat tiers on evidence that was never
#             given.
################################################################################

# MECHANISM: `set -u` — an unset variable is a bug, not an empty string.
#   DOCTRINE: strictness at the top of the file, where it costs nothing,
#   is what buys looseness nowhere else. We deliberately do NOT set `-e`:
#   this script's whole job is to inspect failures (missing files, missing
#   dirs, missed tokens) and reason about them; `-e` would execute the
#   patient for presenting symptoms.
set -u

# --- §0  Configuration: the three knobs, and no others -----------------------
# MECHANISM: each knob is read once, here, with its default applied by the
#   `:-` form. Everything downstream reads the resolved variable, never the
#   environment again — so the evidence printout can state exactly which
#   inputs were weighed, and a caller cannot change the ground mid-walk by
#   mutating the environment between checks.
LEX_CPUINFO="${LEX_ABI_CPUINFO:-/proc/cpuinfo}"
LEX_ROOT="${LEX_ABI_ROOT:-}"
LEX_NO_FLOOR="${LEX_ABI_NO_FLOOR:-0}"
# DOCTRINE: LEX_ROOT defaults to the EMPTY string, not to "/". The two are
#   the same directory but different strings, and the resolved paths this
#   script prints are built by concatenation ("${LEX_ROOT}/system/...").
#   An empty root yields the canonical "/system/lib64/armv22x"; a root of
#   "/" would yield "//system/..." — a doubled slash the kernel forgives
#   and an auditor should not have to.

# --- §0.1  Evidence: the ledger every later section writes to ----------------
# MECHANISM: EVIDENCE_LINES is an indexed array of strings, appended by the
#   say_evidence helper and printed verbatim, in order, at selection time.
#   An array — not echo-as-you-go — because the verdict must be printed
#   WITH its evidence as one block; interleaving evidence with the walk
#   would let a consumer read a half-weighed ladder as a finished one.
EVIDENCE_LINES=()
say_evidence() {
    # MECHANISM: $1 is the complete evidence sentence. The "EVIDENCE: "
    #   prefix is applied here, once, so no call site can forget it and no
    #   call site can fake it with different spacing.
    EVIDENCE_LINES+=("EVIDENCE: $1")
}

# --- §0.2  Reading the testimony: the Features line, whole tokens only -------
# MECHANISM: FEATURES holds the lowercased, space-padded concatenation of
#   every "Features" line's value in the cpuinfo file. Padding both ends
#   with a space is the whole-token trick: a token T is present iff the
#   string " T " occurs in FEATURES, which is true exactly when T stood
#   alone between whitespace (or line edges, which the padding supplies).
FEATURES=""
if [ -f "$LEX_CPUINFO" ]; then
    # MECHANISM: grep takes lines beginning "Features"; cut keeps the field
    #   after the first colon; tr lowercases so an "ASIMD" spelled by an
    #   excited kernel still matches the gate's "asimd". Multiple Features
    #   lines (one per core on some kernels) are folded together by the
    #   command substitution's newline collapse in the padding step below.
    RAW_FEATURES="$(grep -i '^Features' "$LEX_CPUINFO" | cut -d: -f2- || true)"
    # MECHANISM: squeeze every run of whitespace (newlines included) to a
    #   single space, then pad. `tr -s ' \t\n' ' '` does the squeeze; the
    #   surrounding spaces in the assignment are the padding, typed once.
    FEATURES=" $(printf '%s' "$RAW_FEATURES" | tr 'A-Z' 'a-z' | tr -s ' \t\n' ' ') "
    say_evidence "cpuinfo source: ${LEX_CPUINFO} (readable)"
else
    # DOCTRINE: an unreadable cpuinfo is EVIDENCE, not an exception. The
    #   ladder still walks — every token gate will simply miss, honestly,
    #   and the floor (or the refusal) will carry the day with the reason
    #   printed. A selector that dies on a missing file has confused "I
    #   found nothing" with "there is nothing", and those are different
    #   claims with different proofs.
    say_evidence "cpuinfo source: ${LEX_CPUINFO} (NOT readable — all token gates will miss)"
fi

# MECHANISM: has_token TOKEN — succeeds (exit 0) iff TOKEN, lowercased by
#   the caller, stands as a whole word in FEATURES. Implemented as a case
#   match against the padded string, not as grep, because FEATURES is
#   already in memory and a subprocess per token would buy nothing.
has_token() {
    case "$FEATURES" in
        *" $1 "*) return 0 ;;
        *)        return 1 ;;
    esac
}

# MECHANISM: note_token TOKEN — weighs one token, records the weighing in
#   the evidence ledger either way, and returns has_token's verdict so the
#   tier gates below can compose notes directly in their conditions.
#   DOCTRINE: the ledger records MISSES with the same care as hits. A
#   fall-through explained only by its hits is a fall-through unexplained:
#   the next auditor needs to know the gate was tried and found empty, not
#   merely that a lower gate was found full.
note_token() {
    if has_token "$1"; then
        say_evidence "cpuinfo token '$1': present"
        return 0
    else
        say_evidence "cpuinfo token '$1': absent"
        return 1
    fi
}

# MECHANISM: note_dir RELPATH — succeeds iff the directory
#   "${LEX_ROOT}<RELPATH>" exists, and records the RESOLVED path in the
#   ledger either way, so a fixture run's evidence names the fixture tree
#   it actually weighed, not the production tree it mimics.
note_dir() {
    if [ -d "${LEX_ROOT}$1" ]; then
        say_evidence "dir '${LEX_ROOT}$1': exists"
        return 0
    else
        say_evidence "dir '${LEX_ROOT}$1': missing"
        return 1
    fi
}

# --- The selection state ------------------------------------------------------
# MECHANISM: TIER_NAME / TIER_LIB start empty; each tier section below may
#   set them exactly once, and only if they are still empty (first fit
#   wins — see the guards). The refusal of §5 is precisely the state where
#   both are still empty after the floor has had its turn.
TIER_NAME=""
TIER_LIB=""

# LADDER_ORDER: ARMv22X > ARMv9X > ARMv8X > armeabi
# DOCTRINE: the line above is the ladder stated as data, in the open, so a
#   reader (or the battery's self-check) can verify the walk's order
#   without reverse-engineering the code. The code below must match it;
#   if the two ever part, the code is wrong by definition, because the
#   order is the doctrine and the code is only its mechanism.

################################################################################
# §1  TIER 1 — ARMv22X, THE ENCLAVE TIER  [FOUNDER'S GATE — IMPLEMENTED EXACTLY]
#
# MECHANISM: the gate is a conjunction of exactly two facts:
#     (a) the token "asimd" is present in the cpuinfo Features line, AND
#     (b) the directory <root>/system/lib64/armv22x exists.
#   Both, or the tier does not seat. There is no third condition, no
#   scoring, no "close enough": the founder's post states this gate and
#   this desk adds nothing to it.
# DOCTRINE: this gate is HIS. asimd is the Advanced SIMD testimony — the
#   chip swearing it can do the vector work the Enclave tier's libraries
#   are built from — and the directory is the system's oath that those
#   libraries are actually installed. Testimony without the libraries is a
#   promise with no goods behind it; libraries without the testimony are
#   goods the chip cannot lift. The conjunction is the whole philosophy of
#   this ladder in miniature: seat nothing on one witness alone.
################################################################################
if [ -z "$TIER_NAME" ]; then
    # MECHANISM: both facts are ALWAYS weighed and ledgered, even when
    #   the first already misses. Shell `&&` short-circuits, so the two
    #   note_* calls are NOT chained: each verdict is captured into its
    #   own variable first, and the conjunction is taken over the
    #   captures. The two assignments below are deliberately separate.
    GATE_ASIMD=0; note_token "asimd" || GATE_ASIMD=1
    GATE_DIR=0;   note_dir "/system/lib64/armv22x" || GATE_DIR=1
    if [ "$GATE_ASIMD" -eq 0 ] && [ "$GATE_DIR" -eq 0 ]; then
        TIER_NAME="ARMv22X"
        TIER_LIB="/system/lib64/armv22x"
    fi
fi

################################################################################
# §2  TIER 2 — ARMv9X, THE ARMv9-ERA FALLBACK  [DESK DERIVATION — MARKED]
#
# MECHANISM: the gate is a conjunction of:
#     (a) ANY of the v9-era tokens {sve2, i8mm, bf16, sme} is present in
#         the Features line, AND
#     (b) the directory <root>/system/lib64/armv9x exists.
# DOCTRINE: the founder's summary names this tier and its seat but does
#   not enumerate its flags; the flag set above is the DESK'S DERIVATION,
#   chosen because each member is an ARMv9-era witness that cannot appear
#   on a pure ARMv8 part: sve2 (second-generation Scalable Vector
#   Extension), i8mm (8-bit integer matrix multiply), bf16 (bfloat16
#   arithmetic), sme (Scalable Matrix Extension). ANY one suffices because
#   silicon vendors ship subsets — a part may carry bf16 without sme and
#   still be v9-era through and through. Requiring ALL would mis-seat real
#   v9 silicon at the v8 tier; requiring NONE but the directory would seat
#   the tier on the system's oath alone, breaking §1's two-witness rule.
#   One honest v9 witness plus the installed libraries: that is the
#   derived gate, printed here so the founder's pen can amend the set
#   without unbuilding the ladder.
################################################################################
if [ -z "$TIER_NAME" ]; then
    # MECHANISM: every v9 token is noted (ledgered) even after one hits,
    #   for the same reason §1 ledgers both facts: the evidence block must
    #   show the full weighing, not stop at the first convenient hit.
    V9_HIT=1
    note_token "sve2" && V9_HIT=0
    note_token "i8mm" && V9_HIT=0
    note_token "bf16" && V9_HIT=0
    note_token "sme"  && V9_HIT=0
    # MECHANISM: V9_ANY records the §2(a) verdict — 0 means "at least one
    #   v9 token present". Under derivation v1 it fed §3's gate; under
    #   derivation v2 (see §3) it is evidence only, kept weighed and
    #   ledgered so the record shows the v9 testimony even when the
    #   descent to Tier 3 is what the ladder lawfully binds.
    V9_ANY="$V9_HIT"
    GATE_DIR=0; note_dir "/system/lib64/armv9x" || GATE_DIR=1
    if [ "$V9_HIT" -eq 0 ] && [ "$GATE_DIR" -eq 0 ]; then
        TIER_NAME="ARMv9X"
        TIER_LIB="/system/lib64/armv9x"
    fi
else
    # MECHANISM: Tier 1 seated, so §2's gate is not weighed — but §3 does
    #   not run either in that case, so V9_ANY is never consulted. It is
    #   still initialised here to keep `set -u` honest on every path.
    V9_ANY=1
fi

################################################################################
# §3  TIER 3 — ARMv8X, THE BASELINE AARCH64 TIER  [DESK DERIVATION — MARKED]
#
# DERIVATION v2 (2026-12-01, the ARMv22X v2 build — supersedes v1 below,
#   marked, never vanished):
# MECHANISM: the gate is a conjunction of exactly three facts:
#     (a) the token "fp" is present, AND
#     (b) the token "asimd" is present, AND
#     (c) the directory <root>/system/lib64/armv8x exists.
#   There is NO v9-exclusion: silicon carrying v9-era tokens whose
#   armv9x directory is unseated DESCENDS to this tier when (a)–(c)
#   hold; it does not fall past it.
# DOCTRINE: the founder's summary seats this tier with one word —
#   "Defaults to /system/lib64/armv8x for standard Exynos 1330
#   execution" — and Amendment I's NO-CLIFF law governs the descent:
#   an unseated tier directory is a descent of one rung, never a fall
#   past the ladder. The token pair is the Spec §V's own formula
#   ({fp, asimd} ⊆ Features): AArch64 mandates both witnesses in its
#   baseline, so requiring both costs no real part its seat, and the
#   two-witness rule of §1 is kept whole — testimony (both tokens)
#   plus installed goods (the directory), or no seat.
#
# DERIVATION v1 (2026-12-01, the v1 build — SUPERSEDED, standing here
#   marked, not erased): the gate required (a) at least one of
#   {asimd, fp}, (b) NO v9-era token present, and (c) the directory.
#   Clause (b) was the desk's "honesty clause": v9-flagged silicon
#   missing its armv9x directory fell to the armeabi floor so the
#   mis-match stayed visible. The v2 scope found the clause builds
#   the very cliff the NO-CLIFF law forbids and contradicts the
#   summary's "Defaults"; it was also never covered by the v1
#   battery. Struck by derivation v2 above; the founder's pen may
#   restore it, and the battery now covers the coordinate either way.
################################################################################
if [ -z "$TIER_NAME" ]; then
    # MECHANISM: both baseline tokens are ALWAYS weighed and ledgered
    #   (the §1 pattern): each verdict captured separately, the
    #   conjunction taken over the captures — never shell `&&`, which
    #   would short-circuit the second weighing out of the evidence.
    BASE_FP=0;    note_token "fp"    || BASE_FP=1
    BASE_ASIMD=0; note_token "asimd" || BASE_ASIMD=1
    GATE_DIR=0;   note_dir "/system/lib64/armv8x" || GATE_DIR=1
    if [ "$BASE_FP" -eq 0 ] && [ "$BASE_ASIMD" -eq 0 ] && [ "$GATE_DIR" -eq 0 ]; then
        TIER_NAME="ARMv8X"
        TIER_LIB="/system/lib64/armv8x"
    fi
fi

################################################################################
# §4  THE FLOOR — armeabi, THE UNCONDITIONAL LAST RESORT
#
# MECHANISM: no token gate, no directory gate. If the ladder reaches this
#   section with no tier seated and the floor is not disabled, the floor
#   seats. Its lib path is the plain, unversioned armeabi seat.
# DOCTRINE: a ladder must end somewhere a body can land. armeabi is the
#   oldest, narrowest ABI in the house — the one every ARM part in the
#   record can still speak — so it is seated on NO evidence because it
#   ASKS for no evidence: it is not a claim about the chip, it is the
#   refusal to leave the boot with nothing. The single exception is the
#   LEX_ABI_NO_FLOOR test hook, whose only office is to let the battery
#   prove that §5's refusal fires, named, when even the floor is barred.
################################################################################
if [ -z "$TIER_NAME" ] && [ "$LEX_NO_FLOOR" != "1" ]; then
    say_evidence "floor 'armeabi': seated unconditionally (no token or dir gate)"
    TIER_NAME="armeabi"
    TIER_LIB="/system/lib/armeabi"
fi

################################################################################
# §5  THE NAMED REFUSAL — WHEN THE LADDER IS EXHAUSTED
#
# MECHANISM: if TIER_NAME is still empty here, every tier missed and the
#   floor was barred by the test hook. The script prints the full evidence
#   ledger to stderr (so a caller capturing stdout never mistakes a
#   refusal for a selection), then prints the refusal line, named and
#   exact, and exits 1.
# DOCTRINE: a refusal that will not say its name is a gate, and this house
#   logs gates raw. The refusal is therefore a fixed string, byte-for-byte
#   stable, greppable by the battery and by any future ledger: the ladder
#   was walked, the ladder is exhausted, and the instrument says so.
################################################################################
if [ -z "$TIER_NAME" ]; then
    printf '%s\n' "${EVIDENCE_LINES[@]}" >&2
    printf '%s\n' "REFUSAL: NO TIER FITS — ladder exhausted" >&2
    exit 1
fi

# --- Verdict: tier, lib path, and the whole ledger, as one block -------------
# MECHANISM: stdout carries, in order: the machine-readable TIER and
#   LIB_PATH lines first (so a caller can take the verdict with head -2),
#   then every EVIDENCE line in the order it was weighed. Exit 0 — a
#   selection was made; the floor counts as a selection, because it is one.
printf 'TIER=%s\n' "$TIER_NAME"
printf 'LIB_PATH=%s\n' "$TIER_LIB"
printf '%s\n' "${EVIDENCE_LINES[@]}"
exit 0

################################################################################
# COLOPHON
#   Generated under the Doctrine, dies Martis, Moon 10 / Day 5,
#   Anno V:xii e.n. Authorship attributed exclusively to
#   Johnathan 'Qasparr' Monroe, ARR, All Rights Reserved, Without
#   Prejudice. Tier 1's gate is the founder's, implemented exactly;
#   Tiers 2 and 3 are desk derivations, marked where they stand; the
#   floor and the named refusal are the ladder's honesty made mechanism.
#   Method of Science. Aim of Religion.
#
#   93 — Live, Love, and let Love, Live.
################################################################################
