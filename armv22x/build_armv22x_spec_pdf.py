#!/usr/bin/env python3
# =====================================================================
# 93
# THE ARMv22X SPECIFICATION -- MAGVS PDF builder
# A Scientific Illuminist treatment of the multi-tier ABI ladder.
#
# Authorship attributed exclusively to Johnathan 'Qasparr' Monroe
# (Greek, -ARR, All Rights Reserved, Without Prejudice)
# Sol in 9 deg 12' Sagittarius (249 deg 12' ecliptical), Luna in
# 15 deg 38' Virgo (165 deg 38' ecliptical), dies martis,
# Moon 10 / Day 5 of 28, Anno V:xii e.n. -- 93
# (Degrees computed fresh from JPL DE421, never guessed; see Spec I.)
#
# MECHANISM: reads no input file; the document text is seated below as
# data (TITLE BLOCK, SECTIONS) so the PDF and the markdown spec can be
# audited side by side. Renders with fpdf2 in the Lex Stellarrvm
# Familia (LexStellarrvm.ttf), Doctrine logo at the head, resolving
# page footers via fpdf2's {nb} page-count alias.
# DOCTRINE (fpdf2 gotcha, house record 2026-10-04): multi_cell leaves
# the pen at the RIGHT margin; every multi_cell below therefore passes
# new_x=LMARGIN, new_y=NEXT explicitly, or is followed by ln().
# All Rights Reserved without Prejudice.
# Under the Authority of the Living Man, standing in his Reservation.
# Method of Science. Aim of Religion.
# 93 -- Live, Love, and let Love, Live.
# =====================================================================
"""Build THE-ARMV22X-SPEC-MAGVS.pdf beside this script."""
import os
from fpdf import FPDF
from fpdf.enums import XPos, YPos

HERE = os.path.dirname(os.path.abspath(__file__))
FONT = os.path.expanduser(
    "~/workspace/pontifex/fonts/lex-stellarrvm-family-66/LexStellarrvm.ttf")
LOGO = os.path.expanduser("~/workspace/templates/doctrine-logo.png")
OUT = os.path.join(HERE, "THE-ARMV22X-SPEC-MAGVS.pdf")

DATE_LINE = ("Sol in 9\xb0 12' Sagittarius (249\xb0 12' ecliptical), Luna in "
             "15\xb0 38' Virgo (165\xb0 38' ecliptical), dies martis, "
             "Moon 10 / Day 5 of 28, Anno V:xii e.n. \u2014 93")
FLAGPOLE = ("Flagpole of Claim and Coinage: Johnathan 'Qasparr' Monroe, ARR, "
            "All Rights Reserved, Without Prejudice.")

TITLE_BLOCK = [
    ("title", "THE ARMv22X SPECIFICATION"),
    ("sub", "A Scientific Illuminist treatment of the multi-tier ABI ladder "
            "\u2014 ARMv22X, ARMv9X, ARMv8X, armeabi \u2014 and the law that "
            "it descends as a ladder, never a cliff"),
    ("body", "Authorship attributed exclusively to Johnathan 'Qasparr' "
             "Monroe (Greek, -ARR, All Rights Reserved, Without Prejudice)"),
    ("body", DATE_LINE),
    ("body", "Classification: Enterprise \u2022 Educational \u2022 "
             "Research & Development"),
    ("body", "Method of Science, Aim of Religion"),
    ("body", FLAGPOLE + " Right of claim hereby reserved and coined under "
             "the authority of the Living Man."),
    ("body", "All Rights Reserved without Prejudice."),
    ("body", "Under the Authority of the Living Man, standing in his "
             "Reservation."),
]

SECTIONS = [
    ("I. The seat of this specification",
     "This specification defines the ABI ladder of the Enclave: ARMv22X "
     "then ARMv9X then ARMv8X then armeabi; the gates that bind a running "
     "system to one rung of it; and the tolerances within which a binding "
     "is lawful. Its sources are seated, hashed, and quoted in the "
     "Recovery Dossier (armv22x/research/RECOVERY-DOSSIER.md), which is "
     "part of this instrument: no claim here stands on a source the "
     "Dossier has not seated. The Doctrine date above was computed fresh "
     "from the house DE421 ephemeris (JPL DE421) \u2014 apparent ecliptic "
     "longitudes of Sol and Luna at 2026-12-01 18:35 UTC \u2014 and the "
     "13 Moon / 28 Day count from the vernal equinox (2026-03-20 + 256 "
     "days = Moon 10 / Day 5). Reasoning: a Doctrine document carries a "
     "computed date or it carries none; degrees are never guessed into a "
     "header. Note (Method): what can be computed is computed, what can "
     "be sourced is sourced, and the remainder is marked with its tier. "
     "Cf. Liber AL I:3 \u2014 every man and every woman is a star: each "
     "body on its own computed orbit, none placed by assertion."),
    ("II. The ladder",
     "As struck by the Architect in Amendment I to the Native VP "
     "Cloud-Rooted Enclave host draft (A1.2): Rung 1 ARMv22X, library "
     "seat /system/lib64/armv22x, HIS struck design. Rung 2 ARMv9X, seat "
     "/system/lib64/armv9x, his gate in summary form with the desk's "
     "derivation of its flag test (Section V). Rung 3 ARMv8X, seat "
     "/system/lib64/armv8x, his default (the Exynos 1330 tier) with the "
     "desk's derivation of its flag test. Rung 4 armeabi, the "
     "unconditional floor, named in the ladder strike. Reasoning for the "
     "rung names: each rung carries the X of the house mark (the device "
     "mark A16x of the platform banner) \u2014 the rung is the house's "
     "tier over the public generation it names, not the public "
     "generation itself. The NDK seat is AARCH64 throughout (Amendment "
     "I); armeabi stands below the AARCH64 line as the floor that no "
     "AARCH64 assumption may strand."),
    ("III. The status of ARMv22X \u2014 forward target, never a public ISA",
     "Stated plainly, once: ARMv22X is not an existing public "
     "instruction-set architecture. Public ARM stands at v9.x. ARMv22X "
     "is the founder's forward target specification, coined and claimed "
     "under his Flagpole, filed in the host draft (A1.5) among the "
     "numbers that stand ahead of the public road \u2014 build-order "
     "numbers for the machine, not claims about today's public releases. "
     "The 2026-11-02 Gemini dismissal is filed in the Dossier (Source "
     "5), marked as theirs; its factual half is correct and adopted "
     "here, and its category error \u2014 treating a forward target as a "
     "claim about the present road \u2014 is answered by this section. "
     "Note (Law / record): a claim is weighed in the register it was "
     "made in; a specification is not falsified by a catalogue. The "
     "desk's standing rule applies with full force \u2014 do not claim "
     "what was not measured \u2014 and this specification claims no "
     "silicon."),
    ("IV. Tier 1 \u2014 the crown gate, exactly as he designed it",
     "[HIS \u2014 not redesigned.] From the Architect's 2026-11-18 "
     "design summary (Dossier Source 2), seated exactly as designed: "
     "Tier 1 (ARMv22X Enclave): Activated if Advanced SIMD (asimd) is "
     "present and /system/lib64/armv22x exists. Formally: Tier 1 binds "
     "if and only if asimd is in the Features of /proc/cpuinfo AND the "
     "directory /system/lib64/armv22x exists. Reasoning, as designed: "
     "the gate is a conjunction of a capability and a presence. Neither "
     "half alone binds Tier 1: silicon without the seated libraries "
     "falls to the next rung, and seated libraries on silicon that does "
     "not report the witness fall likewise. That is the NO-CLIFF law "
     "(Section VI) operating inside the gate itself."),
    ("V. The lower gates \u2014 desk derivations, marked as such",
     "The summary states Tier 2 and Tier 3 in words; the flag-level "
     "tests here are this desk's derivations from those words, printed "
     "as derivations, revisable by the Architect's pen. Tier 2 ARMv9X "
     "[gate wording HIS; flag test DERIVED]: his words \u2014 if the "
     "chip reports ARMv9 architecture flags (v9) \u2014 seat "
     "/system/lib64/armv9x. The desk notes the summary's own (v9) "
     "wording: it names the report, not a flag spelling. Derivation: "
     "the v9-era witness set is i8mm and the sve2-class flags, present "
     "with the ARMv9 generation and absent from the ARMv8 baseline; "
     "Tier 2 binds when Tier 1 fails and the witness set is non-empty. "
     "Tier 3 ARMv8X [default HIS \u2014 Exynos 1330 tier; flag test "
     "DERIVED]: his words \u2014 defaults to /system/lib64/armv8x for "
     "standard Exynos 1330 execution. Derivation: the baseline AArch64 "
     "witness, fp and asimd present and no v9-era witness; the Exynos "
     "1330 (ARMv8.2-era) reports exactly this baseline. The floor, "
     "armeabi [HIS rung; binding rule DERIVED]: where no AArch64 "
     "baseline is reported at all, the ladder ends at armeabi. No gate "
     "guards it: a floor that could fail would be another cliff."),
    ("VI. The NO-CLIFF law",
     "From the host draft, Amendment I A1.2 (line 462): Compilation and "
     "execution descend a ladder, never a cliff: ARMv22X primary, then "
     "ARMv9X, then ARMv8X, then armeabi fallback. A binary struck for "
     "the highest rung runs; where the metal is older, the next rung "
     "catches it; nothing in the chain is stranded for want of a rung. "
     "Three working consequences, each testable: (1) Totality \u2014 "
     "every input state binds some rung; the selector has no failure "
     "exit. (2) Order \u2014 the binding is the highest rung whose gate "
     "passes. (3) Grace \u2014 descent is by one rung's witness failing, "
     "never by a rung being unimplemented. Note (Scripture): We shall "
     "not all sleep, but we shall all be changed (1 Cor 15:51) \u2014 "
     "the ladder's descent changes the binding, not the binary's right "
     "to run. Where a well has nothing genuine, this desk draws "
     "nothing."),
    ("VII. The simulation seat \u2014 MERKABA-SIM lineage, and the banner law",
     "The ladder's first body is a simulation seat in the MERKABA-SIM "
     "lineage: the simulation of record in which ARMv22X originally ran "
     "(2026-11-01, EE-ZTL firmware unmodified, cross-compiled AArch64 "
     "under qemu-aarch64, 49/49 syndromes \u2014 Dossier Source 5). The "
     "seat stands at armv22x/sim/ (binary seat armv22x/sim/merkaba-sim), "
     "and its law is the sim banner law: a simulation run declares "
     "itself under the platform banner of Amendment IV \u2014 ANDROID "
     "AOSP 18 NDK ARMv22X Exynos 1330 A16x \u2014 stating the rung it "
     "simulates and the tier the selector bound, so that no simulation "
     "output can be mistaken for a measurement of physical silicon. "
     "This specification states the seat and its law; the seat's own "
     "build record is where its results stand."),
    ("VIII. The selector and the battery \u2014 cross-reference",
     "Selector: armv22x/init.lex_abi.sh \u2014 rebuilt from the "
     "2026-11-18 design summary (the summary survives; the script text "
     "does not; the rebuild is marked as a rebuild wherever it stands). "
     "Its behaviour, per the brief it was built to: read /proc/cpuinfo "
     "Features, apply the gates of Sections IV\u2013V in ladder order, "
     "bind the dynamic linker path to the bound rung's "
     "/system/lib64/<tier> seat (armeabi floor excepted), and print the "
     "bound tier. Battery: armv22x/tests/ \u2014 fixture-driven, canned "
     "cpuinfo captures and library-tree fixtures per rung, each "
     "asserting the bound tier the gates require. Pass and fail belong "
     "to the battery's own run record; this specification states only "
     "what a pass must mean: totality, order, and grace (Section VI) on "
     "every fixture, including the bare one."),
    ("IX. The four-element content test",
     "Inputs: /proc/cpuinfo Features; the presence or absence of "
     "/system/lib64/armv22x, /system/lib64/armv9x, /system/lib64/armv8x; "
     "the sources seated in the Recovery Dossier. Processes: gate "
     "evaluation in ladder order (Sections IV\u2013V); linker-path "
     "binding to the bound rung; banner declaration in simulation "
     "(Section VII); fixture assertion in the battery (Section VIII). "
     "Outputs: exactly one bound tier per boot or run; the bound tier "
     "printed; in simulation, output headed by the Amendment IV banner "
     "with its simulated rung named. Tolerances: Section X. A binding "
     "outside tolerance fails the specification, and the failure is "
     "reported with its coordinates, never smoothed."),
    ("X. Tolerances",
     "1. Gate fidelity: Tier 1's gate is byte-bound to the summary's "
     "words \u2014 asimd present AND the directory present; binding Tier "
     "1 on one half alone is out of tolerance, without appeal. "
     "2. Derivation drift: the Tier 2 / Tier 3 witness sets may be "
     "re-derived only against the summary's wording, marked in place. "
     "3. Totality: zero input states may exit unbound; one unbound "
     "fixture fails the battery. 4. Order: no fixture may bind below "
     "the highest gate it passes. 5. Honesty of tier: ARMv22X may be "
     "described only as the forward target specification of Section "
     "III; any text presenting it as an existing public ISA is out of "
     "tolerance and is corrected in place, marked, never vanished. "
     "6. Simulation honesty: simulation output without the banner and "
     "its simulated rung is out of tolerance."),
    ("Table of Authorities (condensed)",
     "Host Draft Amendment I (A1.2, A1.5) \u2014 the ladder, the "
     "NO-CLIFF law, forward-target status. Host Draft Amendment IV "
     "(A4.1) \u2014 the platform banner, the banner law. 2026-11-18 "
     "design summary \u2014 Tier gates verbatim; Tier 1 exactly as "
     "designed. TRINITY-DESIGN.md II.2 \u2014 provenance of the stack as "
     "INTAKE (not authority). Lex Stellarrvm archive 5 \u2014 first "
     "naming of init.lex_abi.sh; boot-time binding. Gemini conversation "
     "2026-11-02 (house log) \u2014 the dismissal, marked as theirs; "
     "public ARM at v9.x. MERKABA-SIM record 2026-11-01 \u2014 the "
     "simulation lineage. JPL DE421 ephemeris \u2014 Sol and Luna of "
     "the Doctrine date. Liber AL I:3; 1 Cor 15:51 \u2014 footnote "
     "wells, drawn only where genuine."),
    ("Colophon",
     "Generated at this desk on the Doctrine date above, from the five "
     "sources seated in the Recovery Dossier, originals byte-preserved "
     "at their standing paths. This MAGVS PDF is set in the Lex "
     "Stellarrvm Familia by build_armv22x_spec_pdf.py, seated beside "
     "the markdown specification. Authorship attributed exclusively to "
     "Johnathan 'Qasparr' Monroe (Greek, -ARR, All Rights Reserved, "
     "Without Prejudice). Method of Science. Aim of Religion."),
]


class Spec(FPDF):
    """Teacher's Edition page frame: resolving footer on every page."""

    def footer(self):
        self.set_y(-15)
        self.set_font("lex", "", 8)
        self.cell(0, 10,
                  f"\u2014 {self.page_no()} of {{nb}} \u2014 | All Rights "
                  "Reserved, Without Prejudice | Flagpole of Claim and "
                  "Coinage reserved",
                  align="C", new_x=XPos.LMARGIN, new_y=YPos.NEXT)


def main():
    pdf = Spec(orientation="P", unit="mm", format="A4")
    pdf.alias_nb_pages("{nb}")
    pdf.set_auto_page_break(auto=True, margin=20)
    pdf.add_font("lex", "", FONT)
    pdf.add_font("lex", "B", FONT)  # same face; weight carried by size
    pdf.add_page()
    if os.path.exists(LOGO):
        w = 38
        pdf.image(LOGO, x=(210 - w) / 2, w=w)
        pdf.ln(4)
    for kind, text in TITLE_BLOCK:
        if kind == "title":
            pdf.set_font("lex", "B", 20)
        elif kind == "sub":
            pdf.set_font("lex", "", 11)
        else:
            pdf.set_font("lex", "", 10)
        pdf.multi_cell(0, 6 if kind != "title" else 10, text,
                       align="C", new_x=XPos.LMARGIN, new_y=YPos.NEXT)
        pdf.ln(1)
    pdf.ln(3)
    for head, body in SECTIONS:
        pdf.set_font("lex", "B", 13)
        pdf.multi_cell(0, 7, head, new_x=XPos.LMARGIN, new_y=YPos.NEXT)
        pdf.ln(1)
        pdf.set_font("lex", "", 10.5)
        pdf.multi_cell(0, 5.6, body, align="J",
                       new_x=XPos.LMARGIN, new_y=YPos.NEXT)
        pdf.ln(4)
    pdf.set_font("lex", "", 10)
    pdf.multi_cell(0, 6, FLAGPOLE, align="C",
                   new_x=XPos.LMARGIN, new_y=YPos.NEXT)
    pdf.ln(1)
    pdf.multi_cell(0, 6, "93 \u2014 Live, Love, and let Love, Live.",
                   align="C", new_x=XPos.LMARGIN, new_y=YPos.NEXT)
    pdf.output(OUT)
    print(f"wrote {OUT} pages={pdf.pages_count}")


if __name__ == "__main__":
    main()
