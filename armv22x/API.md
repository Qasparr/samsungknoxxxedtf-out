# THE ARMv22X SELECTOR — API

93 — the interface of `init.lex_abi.sh`, stated as a contract.
Sol in 9° 12' Sagittarius, Luna in 15° 38' Virgo, dies martis,
Moon 10 / Day 5 of 28, Anno V:xii e.n. (2026 e.v.)
Authorship attributed exclusively to Johnathan 'Qasparr' Monroe
(Greek, -ARR, All Rights Reserved, Without Prejudice).
Method of Science, Aim of Religion.

All Rights Reserved without Prejudice.
Under the Authority of the Living Man, standing in his Reservation.

---

## 1. The contract in one line

Given a cpuinfo source and a root prefix, the selector walks the
founder's ladder — **ARMv22X → ARMv9X → ARMv8X → armeabi**, never a
cliff — and prints the first tier whose gate passes, with the evidence
that decided it. A verdict without its evidence is not a verdict this
API issues.

## 2. Invocation

```
init.lex_abi.sh
```

No positional arguments. All configuration is by environment.

## 3. Inputs

| Input | Env var | Default | Meaning |
|---|---|---|---|
| cpuinfo source | `LEX_ABI_CPUINFO` | `/proc/cpuinfo` | File whose `Features` line(s) are weighed for feature tokens. |
| Root prefix | `LEX_ABI_ROOT` | *(empty = `/`)* | Prefix prepended to `system/lib64/<tier>` when testing directory existence. With root `R`, the Tier 1 directory weighed is `R/system/lib64/armv22x`; the printed `LIB_PATH` is always the canonical device path (`/system/lib64/armv22x`). |
| Floor switch | `LEX_ABI_NO_FLOOR` | *(unset)* | Test hook only. When `1`, the armeabi floor is disabled so the no-fit refusal branch can be exercised. Not a production setting. |

Feature tokens are matched as **whole tokens** in the cpuinfo Features
line — `asimd` matches; a substring inside another token does not.

## 4. The ladder (versioned contract, v1)

| Order | Tier | Gate | Lib path |
|---|---|---|---|
| 1 | `ARMv22X` | **HIS GATE:** token `asimd` present AND `<root>/system/lib64/armv22x` exists | `/system/lib64/armv22x` |
| 2 | `ARMv9X` | DESK DERIVATION: any of {`sve2`, `i8mm`, `bf16`, `sme`} present AND `<root>/system/lib64/armv9x` exists | `/system/lib64/armv9x` |
| 3 | `ARMv8X` | DESK DERIVATION: any of {`asimd`, `fp`} present AND **no** v9-era token present AND `<root>/system/lib64/armv8x` exists | `/system/lib64/armv8x` |
| 4 | `armeabi` | The floor: unconditional (unless disabled by the test hook) | *(none)* |

Both facts of every gate are always weighed and ledgered — the
implementation does not short-circuit: a refused Tier 1 prints why
each of its two facts failed or passed.

Desk-derivation note, printed with the contract: v9-era silicon that
lacks its `armv9x` directory does **not** fall into Tier 3 (the "no v9
flags" clause refuses it) — it falls to the armeabi floor, so the
mismatch stays visible in the evidence rather than being silently
re-branded ARMv8X.

## 5. Outputs (stdout contract)

On selection, stdout carries exactly:

```
TIER=<ARMv22X|ARMv9X|ARMv8X|armeabi>
LIB_PATH=</system/lib64/armv22x|/system/lib64/armv9x|/system/lib64/armv8x| (empty for armeabi)>
EVIDENCE: <one line per fact weighed, in ladder order>
```

Every gate fact weighed appears as an `EVIDENCE:` line — each cpuinfo
token checked (present/absent) and each directory checked
(exists/absent) — whether it decided the verdict or not. Consumers may
parse `TIER=` and `LIB_PATH=`; the `EVIDENCE:` lines are the audit
trail and are part of the contract, not decoration.

## 6. Exit codes and the named refusal

| Exit | Meaning |
|---|---|
| 0 | A tier was selected; the stdout contract above holds. |
| 1 | **Named refusal.** No tier fits. stderr carries the full evidence ledger followed by the refusal line, byte-exact: `REFUSAL: NO TIER FITS — ladder exhausted` |

The refusal is reachable in production only if the armeabi floor is
removed; with the floor standing, the ladder always lands — that is
the no-cliff law. The refusal exists so that a configuration which
breaks the law fails *by name*, never silently.

## 7. Provenance

The Tier 1 gate is the founder's design of record (his post of
2026-11-18, preserved in the Recovery Dossier): the post carries the
design summary only, and this selector is a rebuilding from it.
Tiers 2–3 gates are desk derivations, marked as such here and in the
code, awaiting the founder's pen. ARMv22X is the founder's forward
target specification under his Flagpole — ahead of the public road
(public ARM stands at v9.x), never printed as an existing public ISA.

Flagpole of Claim and Coinage: Johnathan 'Qasparr' Monroe, ARR,
All Rights Reserved, Without Prejudice.

93 — Live, Love, and let Love, Live.
