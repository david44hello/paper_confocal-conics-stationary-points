# Scope and proof correspondence

Version 1.00 · December 10, 2026 · Dave Goel

The source is the 29-page public v1.08 paper. The PDF MD5 is `501927852f93860fbf9567b00bf3d0dd` and the TeX MD5 is `7917f4918218c5f1b7f4bd2d40997049`. Theorem 1.1 appears at TeX lines 199–203 and the explicit rational parameters at lines 404–416. Lines 521–546 count the individual stationary pairs.

The Lean proof uses exact polynomial elimination for this particular pair. The paper uses ratios of support-function derivatives and a general upper bound. The formal proof obtains both existence and completeness for the witness directly. The endpoint tests use rational numbers and kernel reduction. PARI/GP assisted in discovering the polynomial coefficients and Bézout identities. Lean checks every identity and sign independently. OpenAI Codex authored the Lean proof.

The second ellipse has semimajor axis `axis₂` and semiminor axis `axis₂ * minor₂`. The first ellipse has semimajor axis one. Rotation into the second ellipse's axis frame and translation to its center preserve both incidences and orthogonality. `Geometry.lean` defines the two normals and both stationarity equations. `Differential.lean` computes the derivatives in the original eccentric anomalies.

The reported simplicity result concerns the one-variable eliminant. The paper also proves geometric nondegeneracy, Morse indices, perturbative persistence, and upper bounds for whole families using full local complex intersection multiplicity. Those statements and the large spatial interval certificates remain outside the checked scope.
