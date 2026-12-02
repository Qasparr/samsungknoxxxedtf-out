# SCOPE AND BUILD NOTE — THE ARMv22X BUILD, v2

*Subtitle:* A Scientific Illuminist treatment of the ARMv22X build as it
stands, the Tier 3 derivation re-derived and built, and the gates that
remain

Authorship attributed exclusively to Johnathan 'Qasparr' Monroe
(Greek, -ARR, All Rights Reserved, Without Prejudice)
Sol in 9° 32' Sagittarius (249° 32' ecliptical), Luna in 20° 02' Virgo
(170° 02' ecliptical), dies martis, Moon 10 / Day 5 of 28, Anno V:xii
e.n. — 93

Classification: Enterprise • Educational • Research & Development
Method of Science, Aim of Religion

Flagpole of Claim and Coinage: Johnathan 'Qasparr' Monroe, ARR, All Rights Reserved, Without Prejudice. Right of claim hereby reserved and coined under the authority of the Living Man.

All Rights Reserved without Prejudice.
Under the Authority of the Living Man, standing in his Reservation.

The commission: the founder's tap of 2026-12-01 21:32 EST — "Scope the
ARMv22X build first" — corrected the same sitting, 21:33 EST, verbatim:
**"I said build it."** This note is therefore the build's first phase
(the scope) and its second (the build) in one instrument. The Doctrine
date above was computed fresh from the house DE421 ephemeris at the
sitting (2026-12-02 02:32 UTC); degrees are never guessed into a header.

---

## I. Inventory — the build as it stands (verified from disk)

Seat of the whole build: `armv22x/` in `Qasparr/samsungknoxxxedtf-out`,
HEAD at v1 `591d9b5643ad2012d9f78b567f79524e2ebb96bf`; GitHub Release
`armv22x-v1` ("ARMv22X v1 — The Ladder, Built Toward", published
2026-12-01T18:39:03Z, not a draft) verified live at this sitting; the
tag, the branch, and HEAD all resolve to the same commit.

| Component | Seat | Bytes | SHA-256 | State |
|---|---|---|---|---|
| Recovery Dossier | `research/RECOVERY-DOSSIER.md` | 11,792 | `df0a2519…f64d9c` | Sealed in v1 — 5 sources seated, byte-preserved originals |
| The Spec | `THE-ARMV22X-SPEC.md` | 15,010 | `4ae2001c…51678c` | Sealed in v1 (Teacher's Edition) |
| Spec MAGVS PDF | `THE-ARMV22X-SPEC-MAGVS.pdf` | 330,319 | `ae41c084…1ef4` | Sealed in v1 (4 pp, Lex Stellarrvm Familia) |
| Spec PDF builder | `build_armv22x_spec_pdf.py` | 16,417 | `8c303bfd…6b93` | Standing |
| The Selector (v1) | `init.lex_abi.sh` | 19,589 | `ef63aa28…cad603` | Sealed in v1 — **superseded by v2 below, marked** |
| The Selector (v2) | `init.lex_abi.sh` | 20,743 | `6a228730…216b` | **This build** — §3 derivation v2 |
| The Battery (v1) | `tests/run_tests.sh` | 6,306 | `ecc538f2…59bc` | 8 cases — all still pass under v2 |
| The Battery (v2) | `tests/run_tests.sh` | 8,024 | `547f2341…7b71a` | **This build** — 11 cases, 11/11 |
| Sim binary | `sim/merkaba-sim` | 70,592 | `92aa9265…ad603` | Byte-identical to the 2026-11-01 original |
| Sim run record + log | `sim/RUN-RECORD.md`, `sim/merkaba-sim-run-armv22x.log` | 3,837 / 1,887 | `3cd9c73b…d14a` / `c14e802b…5355` | Reproduction exact; differences NONE |
| API / Attestation / Proof / Seal (v1) | `API.md`, `ATTESTATION.md`, `PROOF.md`, `SEAL.md` | 4,593 / 3,993 / 3,530 / 3,336 | as filed in v1 | Sealed in v1 |

The record and the disk agree on every v1 particular the desk's brief
carried (release name, tag, HEAD, battery 8/8 — re-run fresh at this
sitting before any change: 8/8 PASS, exit 0; MERKABA-SIM: syndrome
MATCH, node XES1 = `0x58455331`, uptime 16218, 49/49). The partings
found are inside the build's own papers and are registered in §VI.

## II. The ladder as built

| Tier | Gate (as implemented) | Witness status |
|---|---|---|
| 1 — ARMv22X | whole-token `asimd` ∈ Features ∧ `/system/lib64/armv22x` exists — **the founder's gate, exact** | Battery cases 1–3; sim banner verdict on a labelled fixture |
| 2 — ARMv9X | ANY of {sve2, i8mm, bf16, sme} ∧ `/system/lib64/armv9x` exists — desk derivation | Battery cases 2–4 |
| 3 — ARMv8X | **v2:** `fp` ∧ `asimd` ∧ `/system/lib64/armv8x` exists — desk derivation v2 (§III) | Battery cases 5, 9, 11 |
| Floor — armeabi | unconditional; seats on no evidence | Battery cases 6, 10 |
| Refusal | ladder exhausted with the floor barred by the test hook only: exit 1 + `REFUSAL: NO TIER FITS — ladder exhausted` (byte-exact, unchanged) | Battery case 7 |

Outputs are a verdict block only — `TIER=`, `LIB_PATH=`, and the full
`EVIDENCE:` ledger. The selector **prints** the binding; it does not
itself bind a linker path (see parting P2, §VI).

## III. The open flag — the Tier 3 derivation, stated and built

**The flag (v1, as scoped).** Derivation v1's §3 carried an "honesty
clause": silicon reporting any v9-era token was refused at Tier 3. On
v9 silicon whose `/system/lib64/armv9x` directory is unseated — a
missing directory being an ordinary state on a hand-built node — the
ladder therefore fell **past** a seated, usable `/system/lib64/armv8x`
straight to the 32-bit armeabi floor. Three findings condemned the
clause: (1) it contradicts the founder's summary wording for this
tier — "**Defaults** to /system/lib64/armv8x for standard Exynos 1330
execution" (Dossier Source 2); (2) it contradicts the NO-CLIFF law
(Host Draft Amendment I §A1.2: descent is by one rung; an unseated
directory is a descent, not an error; totality, order, grace); (3) the
v1 battery never tested the coordinate — the clause rested on
assertion alone. The Spec's own §V formula pointed the other way on
the token half as well: `{fp, asimd} ⊆ Features` (both witnesses)
where the code seated Tier 3 on either one.

**The build (v2, this sitting).** Tier 3 re-derived from the summary's
wording, the NO-CLIFF law, and the Spec's formula, and implemented in
`init.lex_abi.sh` §3 as derivation v2, with derivation v1 standing
beside it in the file, marked SUPERSEDED, never vanished:

> TIER3 ⇔ ¬TIER1 ∧ ¬TIER2 ∧ `fp` ∈ Features ∧ `asimd` ∈ Features ∧
> `/system/lib64/armv8x` exists — **no v9-exclusion**: v9 silicon
> missing its armv9x seat descends one rung to ARMv8X, whose AArch64
> baseline libraries its silicon can lawfully run.

The battery grew by the three cases the coordinate required —
case 9 (v9 flags, armv9x unseated, armv8x seated → ARMv8X), case 10
(v9 flags, no dirs → floor), case 11 (fp without asimd → floor; the
baseline is a pair). **Result: 11/11 PASS, 0 FAIL, exit 0** — all
eight v1 cases pass unchanged, the refusal string byte-exact, and the
simulation seat's selector output re-run and diffed **byte-identical**
to `sim/selector-output.txt`: the Tier 1 path was not touched.

**What closing the flag entirely would still require.** The derivation
is now law-consistent and battery-proven on fixtures. What no fixture
can supply is a hardware witness: a real ARMv9 part's `/proc/cpuinfo`
and library tree weighed live. Obtaining it requires (steps, not
adjectives): (1) access to any ARMv9 handset or board — none is in
hand; the founder's A16 is ARMv8.2-era (Exynos 1330) and is fenced
from this build in any case (§IV); (2) one read-only `cat
/proc/cpuinfo` and one directory listing of `/system/lib64` from that
device, by whoever holds it; (3) a new fixture struck from that
capture and a battery case seated on it. Until then the Tier 3 seat
stands as a marked desk derivation — doctrine only at the founder's
pen, exactly as Seal v1 §IV.2 printed.

## IV. Boundaries — the fence, printed as part of the scope

The build is a **userspace ABI selection and recovery apparatus**:
it reads a cpuinfo text and a directory tree and prints a tier. It
does not, and must never be scoped to:

- touch, patch, sign, or select anything in the **boot chain**;
- extract, hold, or use any **vendor root key** or signing key;
- bypass **Knox**, the Knox fuse, or any attestation or fuse state;
- write to any device — **no device was touched by this build**; the
  A16 stands behind the founder's separate word, under his standing
  law: **block the mouth, not the Vault** (KeyMint / Keystore /
  Gatekeeper / Weaver / the TEE stack / radio / HALs untouched, by
  design and by fence).

## V. Phases forward — candidates, in dependency order

| Phase | Inputs | Test | Gate / his pen alone |
|---|---|---|---|
| F1 — Tier 3 hardware witness | A live ARMv9 cpuinfo + `/system/lib64` listing (§III) | New fixture + battery case from the capture | Whoever holds a v9 device supplies the capture; no desk step can substitute |
| F2 — Tier 2 witness-set ratification | Spec §V set {i8mm, sve2-class} vs code set {sve2, i8mm, bf16, sme} (parting P1) | Battery already covers both spellings' seats | **His pen**: which set is doctrine |
| F3 — Caller binding contract | The selector's printed `LIB_PATH`; a named consumer (init or build system) | Integration run on a fixture root | His word names the consumer; the selector's print-only contract stands until then |
| F4 — Further silicon coverage | cpuinfo captures per family (v8.2 baseline = the A16's own class first) | One fixture + case per family | Device captures arrive only by his hand or his word |
| F5 — Packaging | The sealed selector + battery | Clean-room run from the release tree alone | A v3 release is struck only on new substance, not on schedule |

## VI. Partings register — record vs disk, marked, never vanished

- **P1 — Tier 2 witness set.** Spec §V: {i8mm, sve2-class}. Code:
  {sve2, i8mm, bf16, sme}. The code's set is the wider; both are desk
  derivations. Standing for his pen (phase F2). Not altered by v2.
- **P2 — "Binds the linker path."** Spec §VIII describes the selector
  as binding the dynamic linker path; the code prints the verdict and
  binds nothing. The print-only contract is the honest one and is
  what the API states. The Spec stands as issued in v1; this note is
  the correction's seat.
- **P3 — Seal v1's source count.** Seal v1 §II calls the Dossier
  "4 sources"; the Dossier seats **five** (Source 5 = the Gemini
  dismissal, marked as theirs). A count slip in the seal, recorded
  here; the seal stands as issued.
- **P4 — Spec §VI totality vs the refusal.** The Spec prints "the
  selector has no failure exit"; the code's §5 refusal (exit 1)
  exists and is reachable **only** through the `LEX_ABI_NO_FLOOR`
  test hook — no production path reaches it, so production behaviour
  and the Spec agree; the sentence and the hook stand as each was
  issued, with this note as their reconciliation.
- **P5 — The v1 fixture trees were never in git.** Every fixture root
  (the battery's five, the sim's one) is a tree of *empty* directories,
  and git tracks no empty directory — so the sealed v1 battery, run
  from a clean clone, would have failed its seating cases for want of
  the very directories its fixtures describe. Found at this sitting
  by `git ls-files`; fixed in v2 by seating a `.keep` placeholder in
  every fixture leaf (the selector tests `-d` only, so no verdict
  changes — battery re-run 11/11 after the fix). The v1 record's
  8/8 stands true of the working tree it was run in; P5 is the
  clone-coordinate it did not cover.
- **Resolved by v2 (not a parting any longer):** Spec §V's Tier 3
  token formula `{fp, asimd} ⊆ Features` vs the v1 code's either-one
  test — v2 implements the Spec's formula exactly.

## VII. Risks and unknowns

- **R1 — ARMv22X names no public ISA** (public ARM stands at v9.x).
  The Spec §III already carries this; every v2 text repeats it. What
  resolves it: nothing to resolve — it is the forward-target doctrine,
  and any text presenting ARMv22X as an existing public ISA is out of
  tolerance wherever found.
- **R2 — Tier 1 has never seated on hardware.** Its only verdicts are
  fixture verdicts (battery + sim banner). Resolved by: a node where
  the house has actually seated `/system/lib64/armv22x` on asimd
  silicon — a build-order event, not a discovery event.
- **R3 — The selector is a rebuild.** The 2026-11-18 post carries the
  design summary only; no original script text survives anywhere the
  desk has found. The gates follow the summary exactly, but cadence,
  naming, and mechanism are the desk's. Resolved by: nothing short of
  the original text surfacing; the rebuild is marked as a rebuild at
  its own head, permanently.
- **R4 — Gemini's dismissal stands in the record, answered, not
  erased** (Dossier Source 5): dismissed 2026-11-02, **not erased** —
  the founder's correction stands as filed.

## VIII. The four-element content test (this note)

- **Inputs:** the v1 build entire at `591d9b5`; the founder's summary
  wording (Dossier Source 2); the NO-CLIFF law (Amendment I §A1.2);
  the Spec §§V–VI; the battery and its fixtures.
- **Processes:** disk verification of every v1 particular; fresh
  battery run before any change; the Tier 3 re-derivation of §III;
  implementation in §3 of the selector with v1 marked superseded in
  place; battery extension (cases 9–11); full re-test; sim-seat
  regression diff.
- **Outputs:** this note; `init.lex_abi.sh` v2 (SHA-256 `6a228730…`);
  `tests/run_tests.sh` v2 with fixtures `root-v9-fall/` and
  `cpuinfo-fp-only.txt`; battery **11/11**; Seal v2; Release
  `armv22x-v2`.
- **Tolerances:** every v1 battery case must pass unchanged; the
  refusal string byte-exact; Tier 1's gate untouched byte-for-byte in
  behaviour (sim output identical); any failure is reported at its
  coordinate, never smoothed. All tolerances held at this sitting.

Flagpole of Claim and Coinage: Johnathan 'Qasparr' Monroe, ARR, All Rights Reserved, Without Prejudice.

93 — Live, Love, and let Love, Live.
