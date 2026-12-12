# What to Read — Proof Guide

This guide explains what `lean/` proves, how its Lean statements correspond to the frozen `v1.08`
manuscript (*The Gronchi–Baù–Grassi Coplanar Conjecture Is False: Exact Stationary-Point Maxima Are
12 (Coplanar Ellipses) and 5 (Non-Obtuse Parabolas)*, Dave Goel, December 9, 2026, 29 pp.), and
how the release is verified.

## 1. Standalone Compared Theorem (`RegistryChallenge.lean` / `RegistrySolution.lean`)

The single declaration in `comparator.json` is **100% unconditional**, checked with exact
definition matching (`"definition_names": []`), and depends strictly on Mathlib and Lean's three
standard axioms (`propext`, `Classical.choice`, `Quot.sound`):

- **`Confocal.twelve_stationary`** (**Theorem 1.1**, TeX lines `199–203` and `404–546`, proved in
  `Confocal/Witness.lean`):
  - For the explicit rational coplanar confocal ellipse pair printed in Theorem 1.1
    (`ecc₁ = 39999/40001`, `minor₁ = 400/40001`, `ecc₂ = 399/401`, `minor₂ = 40/401`,
    `axis₂ = 21 * ecc₁ / (20 * ecc₂)`, `tiltCos = 4095/4097`, `tiltSin = 128/4097`), proves that
    the set of distinct real stationary pairs `{x : Plane × Plane | Stationary x.1 x.2}` on the
    product of both full orbits (including both zero-length intersection chords and nonzero
    parallel-normal chords) has exact cardinality `12`.

## 2. Supporting Unconditional Modules (`Confocal/`, `Supporting.lean`)

All `28` additional supporting theorems audited in `PrintAxioms.lean` (`29` total including
`Confocal.twelve_stationary`) are 100% unconditional:

- `Confocal/Geometry.lean` & `Confocal/Differential.lean`: `orbit_parameters` (exact
  eccentricity, minor-axis, and rotation constraints) and `stationary_iff_partials` (exact
  equivalence between `Stationary` and simultaneous vanishing of both partial derivatives of
  squared distance in the original eccentric anomalies).
- `Confocal/Elimination.lean`, `Confocal/Factors.lean`, `Confocal/Chart.lean`,
  `Confocal/Count.lean`, `Confocal/Witness.lean`: stereographic rational elimination into a
  degree-2 intersection factor and degree-10 parallel-normal factor, exclusion of the stereographic
  pole, branch disjointness, exact rational sign changes across `12` disjoint open intervals, and
  completeness (`branch_counts`, `witness_stationary`, `witness_complete`).
- `Confocal/Multiplicity.lean`: `simple_roots` (all `12` real roots of the univariate eliminant
  are simple).

## 3. Not Formalized

Recorded honestly in `CLAIM_MAP.tsv` and `AUDIT_NOTES.md`:
- Remaining clauses of **Theorem 1.1** (2D Hessian geometric nondegeneracy, Morse indices `4/2/6`,
  open perturbative persistence, universal coplanar upper bound `M ≤ 12`, and collinear maxima `6`
  and `10`);
- Non-confocal concentric coplanar ellipses (**Proposition 3.5**, `16` points), global coprimality
  and spatial capacity (**Theorem 2.2**, `M ≤ 16`), **Theorem 4.1** (circle and spatial confocal
  ellipse `M ≤ 10`), **Theorem 5.1** (non-obtuse confocal parabolas `M ≤ 5`), and **Theorem 6.1**
  (6D spatial interval-arithmetic certification).

## 4. Verification

Run `bash scripts/check.sh` in the `lean` directory to verify the frozen inputs, build the
library and challenge, and check the axiom reports. Run `lake comparator --config=comparator.json`
for the standard comparison.

### Original checks on the example

The original verification used Lean 4.35.0 and Mathlib v4.35.0 at commit `409acce6`. The
same Lean sources were included in `b3ed7a95`. This revision corrects both references
to the example in Theorem 1.1, Section 3.2, equation (11), without changing any
definition, theorem statement or proof.

The clean build completed 3,252 jobs for the library. The ten proof modules had no
errors or warnings. The challenge build completed 1,048 jobs with the expected warning
for its one statement-side `sorry`. Both `PrintAxioms.lean` and a separate audit of the
29 public theorems reported only `propext`, `Classical.choice` and `Quot.sound`.
Lean's `leanchecker` also accepted the compiled files of all eight `Confocal` modules.

The following three sandboxed Comparator runs accepted `Confocal.twelve_stationary`.

| Configuration | Checks that accepted the solution |
|---|---|
| Standard | Lean in default mode |
| External | Standalone NanoDa 0.4.32 and Lean in default mode |
| Paranoid | Lean in paranoid and default modes, lean4lean, bundled NanoDa, con-leche and con-ron |

In the paranoid run, lean4lean checked 16,838 declarations. Both con-leche and con-ron
accepted 16,841 declarations each with `--verified`. Default and paranoid are modes of
Lean. The standalone and bundled NanoDa runs used one checker implementation.

A separate negative control changed the challenge count from 12 to 10. Comparator
rejected the altered statement with exit code 1 because it differed from the solution.

### Citation correction

A separate check of the revised Lean files at `29ea0513` started with an empty build
directory. The proof library built without warnings. Only the deliberate challenge
placeholder produced a warning. The 29 axiom reports again listed only the three
standard axioms. All ten main `.olean` files matched the originals byte for byte.
The separate `Witness.olean.server` and `Witness.olean.private` files changed with
the docstring. The full declaration export matched the export reconstructed from
the retained original build byte for byte, with all 119 requested names present
in 28,117 records. The eight original module replays therefore still apply.

All three Comparator configurations in the table accepted the revised example.
The separate negative control again changed 12 to 10 and failed with the expected
statement mismatch and exit code 1.
