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

See `scripts/check.sh`, `PrintAxioms.lean`, `CLAIM_MAP.tsv`, and `AUDIT_NOTES.md`. Independently
verified from a clean cold checkout on Lean `4.35.0` / Mathlib `v4.35.0` with zero code defects,
zero errors, and zero warnings:

- **Cold `bash scripts/check.sh`:** `FROZEN_STATEMENTS_SHA256SUMS` `3/3 OK`, `Build completed
  successfully (3252 jobs)`, `0` errors and `0` warnings across all `10` zero-sorry proof modules
  (`RegistryChallenge` `1,048` jobs with the exact `1` deliberate statement-side `sorry`
  placeholder), `Verified 29 named axiom reports`.
- **Kernel axiom audits:** `PrintAxioms.lean` (`29/29`) and an independent all-declarations axiom
  probe (`29/29` public theorems) all report strictly standard axioms
  (`[propext, Classical.choice, Quot.sound]`, zero custom axioms, zero `native_decide`).
- **Independent `leanchecker` `.olean` replay:** `8/8` leaf modules accepted
  (`Confocal.{Geometry, Chart, Count, Differential, Elimination, Factors, Multiplicity, Witness}`).
- **Sandboxed `bwrap` `lake comparator` suite (`4/4` PASS, `7/7` kernels, `Confocal.twelve_stationary`):**
  - Standard (`3,146` jobs): `Your solution is okay!` (Lean default kernel).
  - External standalone `nanoda 0.4.32`: `Your solution is okay!`.
  - Paranoid (`--paranoid`): `Your solution is okay!` across all `6/6` bundled kernels (`Lean
    paranoid`, `lean4lean` `16,838` declarations, `nanoda`, `con-leche --verified` `16,841`
    declarations, `con-ron --verified` `16,841` declarations, and `Lean default`).
  - Negative control (mutating `ncard = 12` to `ncard = 10` in `Confocal.twelve_stationary` inside
    `RegistryChallenge.lean`): rejected cleanly (`exit 1`, statement mismatch).
