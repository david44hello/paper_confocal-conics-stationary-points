# Twelve stationary pairs on two coplanar confocal ellipses

Version 1.00 · December 10, 2026 · Dave Goel

Lean proves that one explicit pair of coplanar, noncircular ellipses with a common focus has exactly twelve distinct real stationary pairs for squared distance. This provides a counterexample to the proposed upper bound of ten. The rational orbital parameters come from the witness in Theorem 1.1 of *The Gronchi–Baù–Grassi Coplanar Conjecture Is False*, v1.08. [Public paper](https://doi.org/10.5281/zenodo.25009551)

`Confocal.twelve_stationary` counts ordered pairs consisting of a point on each orbit. The first point uses its eccentric-anomaly cosine and sine. The second uses Cartesian coordinates relative to its ellipse center. A chord perpendicular to both tangents is stationary, and this definition includes both zero-length chords at intersections. The supporting theorem `stationary_iff_partials` connects the definition directly to the two partial derivatives of squared distance.

## Proof

The first stationarity equation places the second point on the first point's normal line. On this line the second equation splits into two cases. A zero-length chord gives the intersection equation. A nonzero chord forces parallel normals and determines its signed normal displacement. Stereographic coordinates turn these two cases into polynomial equations of degrees two and ten. The proof checks that the omitted pole yields no stationary pair, that the factors have no common root, and that the denominator used to reconstruct the displacement is nonzero at each parallel-normal root.

The product changes sign across twelve disjoint rational intervals. Exact rational arithmetic and the intermediate value theorem give twelve real roots. The degree bound proves completeness, and reconstruction gives one stationary pair per root. The supporting proofs also establish two intersection roots, ten parallel-normal roots, and simplicity of all roots of the univariate eliminant.

## Verification

With the pinned Lean and Mathlib dependencies installed, run the following from this directory.

```sh
./scripts/check.sh
lake comparator --config=comparator.json
```

The standalone comparator challenge contains one intentional placeholder. The solution and supporting library use Mathlib and the three standard Lean foundations. The claim map records the scope of the paper comparison, including the geometric multiplicity and universal bounds that remain outside this formalization.
