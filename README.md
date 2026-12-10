# Twelve Real Stationary Pairs on Two Coplanar Confocal Ellipses — Lean 4 Formalization

**Author:** Dave Goel  
**Paper version:** v1.08 (December 9, 2026)  
**Paper:** *The Gronchi–Baù–Grassi Coplanar Conjecture Is False: Exact Stationary-Point Maxima Are 12 (Coplanar Ellipses) and 5 (Non-Obtuse Parabolas)* (29 pp.)  
**Paper DOI:** https://doi.org/10.5281/zenodo.25009551 (v1.08: https://doi.org/10.5281/zenodo.25009552)  
**Hexagon:** https://hexagonmath.org/2612.00926

## Scope of the Lean 4 Formalization

This branch carries the pure Apache-2.0 Lean 4.35.0 formalization of the explicit rational
counterexample in **Theorem 1.1** of *The Gronchi–Baù–Grassi Coplanar Conjecture Is False: Exact
Stationary-Point Maxima Are 12 (Coplanar Ellipses) and 5 (Non-Obtuse Parabolas)* (`v1.08`),
proving unconditionally that the printed pair of distinct noncircular coplanar confocal ellipses
admits **exact cardinality 12** distinct real stationary pairs for squared distance on the full
product of both orbits (refuting the conjectured coplanar ceiling of 10):

- **Standalone Palomar Comparator target (`lean/RegistryChallenge.lean`, 47 lines, pure Mathlib,
  zero external hypotheses, `"definition_names": []`, 1 deliberate statement-side `sorry`
  placeholder):**
  - `Confocal.twelve_stationary`: `{x : Plane × Plane | Stationary x.1 x.2}.ncard = 12` for the
    explicit rational parameters `ecc₁ = 39999/40001`, `minor₁ = 400/40001`, `ecc₂ = 399/401`,
    `minor₂ = 40/401`, `axis₂ = 21 * ecc₁ / (20 * ecc₂)`, `tiltCos = 4095/4097`,
    `tiltSin = 128/4097`, counting both zero-length intersection chords and nonzero
    parallel-normal chords across both full orbits.
- **Supporting unconditional modules (`lean/Confocal/`, `lean/Supporting.lean`, `28` additional
  axiom-audited theorems = `29` total in `lean/PrintAxioms.lean`):**
  - `Confocal/Geometry.lean`, `Confocal/Differential.lean`: exact orbital constraints
    (`orbit_parameters`) and exact equivalence between the geometric normal-orthogonality
    stationarity predicate and simultaneous vanishing of both partial derivatives of squared
    distance in eccentric anomalies (`stationary_iff_partials`).
  - `Confocal/Elimination.lean`, `Confocal/Factors.lean`, `Confocal/Chart.lean`,
    `Confocal/Count.lean`, `Confocal/Witness.lean`, `Confocal/Multiplicity.lean`: stereographic
    rational elimination into degree-2 (intersection) and degree-10 (parallel-normal) factors,
    pole exclusion, branch disjointness, exact rational sign changes across 12 disjoint open
    intervals, completeness (`branch_counts`, `witness_stationary`, `witness_complete`), and
    univariate root simplicity of the eliminant (`simple_roots`).

All proof modules build with **zero errors, zero `sorry`, zero custom Lean axioms, and zero
`native_decide`**, depending strictly on Lean's three standard axioms (`propext`,
`Classical.choice`, `Quot.sound`). `lean/RegistryChallenge.lean` is statement-side Comparator
scaffolding containing strictly the `1` deliberate `sorry` placeholder.

**Not formalized in Lean:** Geometric nondegeneracy (2D Hessian), Morse indices, open perturbative
persistence, universal coplanar and collinear upper bounds in **Theorem 1.1**, non-confocal
concentric ellipses (**Proposition 3.5**), global coprimality and spatial capacity
(**Theorem 2.2**), circle-ellipse spatial bound (**Theorem 4.1**), confocal parabolas
(**Theorem 5.1**), and 6D spatial interval-arithmetic certification (**Theorem 6.1**).

## What is in this repository

- `lean/` — Lean 4.35.0 library (`Confocal/`), standalone Palomar challenge and solution
  (`RegistryChallenge.lean`, `RegistrySolution.lean`), `Supporting.lean`, `comparator.json`,
  `formalization.yaml`, `PrintAxioms.lean`, `CLAIM_MAP.tsv`, `AUDIT_NOTES.md`, `WHAT_TO_READ.md`,
  and verification script (`scripts/check.sh`).
- `.github/workflows/palomar-preflight.yml` — Palomar mechanical preflight workflow.
- `LICENSE`, `NOTICE` — Apache License, Version 2.0.

## License

Copyright (C) Dave Goel 2026--now. Licensed under the Apache License, Version 2.0. See `LICENSE` and `NOTICE`.
