# MERKABA-SIM — ARMv22X LADDER RUN RECORD

Worker C (the Simulation Seat), 2026-12-01. Re-run of MERKABA-SIM under the
ARMv22X ladder banner. No device action; founder's firmware source
unmodified; original 2026-11-01 run log untouched.

## Toolchain (found in place — nothing installed, nothing restored)

| Tool | Path | Version |
|---|---|---|
| AArch64 cross compiler | `/usr/bin/aarch64-linux-gnu-gcc` | gcc (Ubuntu 13.3.0-6ubuntu2~24.04.1) 13.3.0 |
| User-mode emulator | `/usr/bin/qemu-aarch64` | QEMU 8.2.2 (Debian 1:8.2.2+ds-0ubuntu1.18) |
| qemu sysroot | `/usr/aarch64-linux-gnu` (passed via `-L`) | system cross sysroot |

## Build

- Source: `~/workspace/lab/merkaba-sim/merkaba-sim.c`
  (SHA-256 `01167ef11027c85bf7785142692660eb80949bf7c2ff285ee9ee674df5593f27`)
- Firmware under simulation (included, UNMODIFIED):
  `~/workspace/goals/pentest-sovereign-enclave/files/ee-ztl_bee-hhyve-enclave-xelite.c`
  SHA-256 before build = after build =
  `6dfa167eb17fb1297ff97d0c8b067d0ad4bef48fa42ee3ac3e1bf8177682c4ad`
- Command: `aarch64-linux-gnu-gcc -O2 -Wall -o sim/merkaba-sim merkaba-sim.c`
  (no warnings)
- Rebuilt binary: `sim/merkaba-sim`, SHA-256
  `92aa9265cf9bb9825c1692f911cad5e6f7a6a928575bb4a3cf9a65241fcad603` —
  **byte-identical to the original 2026-11-01 binary** (same SHA-256,
  same BuildID `65d7784b0e4f611fea6e10aac9ed332c01af074a`).

## Fixture (labelled FIXTURE — simulated environment only, never hardware)

- cpuinfo fixture: `sim/fixtures/cpuinfo-aarch64-fixture.txt` — aarch64
  cpuinfo text whose Features line carries `fp asimd evtstrm aes pmull
  sha1 sha2 crc32 atomics fphp asimdhp cpuid asimdrdm lrcpc dcpop
  asimddp` (contains the whole token `asimd`; no ARMv9-era tokens).
- fixture root: `sim/fixtures/root-tier1-fixture/` containing
  `system/lib64/armv22x/` (empty directory — the Tier 1 directory witness).

## Selector verdict (the ladder banner)

Selector: `~/workspace/samsungknoxxxedtf-out/armv22x/init.lex_abi.sh`,
invoked with `LEX_ABI_CPUINFO=<fixture cpuinfo>` and
`LEX_ABI_ROOT=<fixture root>`. Exit 0. Verdict (full output in
`sim/selector-output.txt`, also seated at the head of the run log):

```
TIER=ARMv22X
LIB_PATH=/system/lib64/armv22x
EVIDENCE: cpuinfo token 'asimd': present
EVIDENCE: dir '<fixture root>/system/lib64/armv22x': exists
```

Tier 1 is claimed **for the simulated environment only, via this fixture
gate** — it is a fixture verdict, not a hardware claim.

## Run

Command: `qemu-aarch64 -L /usr/aarch64-linux-gnu sim/merkaba-sim`, exit 0.
Run log: `sim/merkaba-sim-run-armv22x.log` (banner line first, then the
selector evidence block, then the daemon + engine phases verbatim).

## Proof numbers — side by side

| Proof | Original (2026-11-01) | This run (2026-12-01) |
|---|---|---|
| `initialize_xelite_enclave()` return | 0 | 0 |
| node_id | 0x58455331 ("XES1") | 0x58455331 ("XES1") |
| qec syndrome vs Tridecagram mask 0x9220FF5A | MATCH | MATCH |
| Audit flag 1: diagnostic_state NUL terminator (50-char truncation) | ABSENT (bytes 50..63 = 0xAA fill) | ABSENT (bytes 50..63 = 0xAA fill) |
| Audit flag 2: uptime_ticks after init | 0xAAAAAAAAAAAAAAAA (untouched pattern) | 0xAAAAAAAAAAAAAAAA (untouched pattern) |
| uptime_ticks pattern | adopted + zeroed by daemon | adopted + zeroed by daemon |
| Engine ticks / harmonics | 49 ticks, alternating 234/432 | 49 ticks, alternating 234/432 |
| Engine syndromes | 49/49 OK | 49/49 OK |
| Final uptime_ticks | 16218 (25×234 + 24×432) | 16218 (25×234 + 24×432) |

## Differences vs the original

**NONE.** The daemon+engine stdout of this run is byte-identical to the
original `merkaba-sim-run.log` (verified with `diff`, exit 0). The only
additions in the new run log are the ARMv22X ladder banner line and the
selector evidence block printed before the daemon phase, as ordered.
