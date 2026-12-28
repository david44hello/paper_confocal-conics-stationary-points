# The Gronchi–Baù–Grassi Coplanar Conjecture Is False: Exact Stationary-Point Maxima Are 12 (Coplanar Ellipses) and 5 (Non-Obtuse Parabolas)

**Author:** Dave Goel ([ORCID 0009-0008-7568-1943](https://orcid.org/0009-0008-7568-1943))  
**Version:** `v3` (2026-12-28)  
**Permanent record:** https://mathpreprints.org/VNKFK.YDUED  
**Preprint (Zenodo, v3):** https://doi.org/10.5281/zenodo.25717010  
**All versions (Zenodo):** https://doi.org/10.5281/zenodo.25009551  
**Hexagon Math:** https://hexagonmath.org/2612.00926

## Abstract

How many stationary points can the squared distance between two orbits with a common focus have? The number matters for computing how close two orbits come. For two coplanar ellipses, Gronchi, Baù, and Grassi (2023) proved the upper bound twelve and conjectured the bound ten. We disprove the conjecture with an explicit pair that has twelve, so twelve is the maximum. For a circle and an ellipse in space, we prove the sharp bound ten by hand, independently of a recent computer proof by Mishra and Senthilkumar (2026). For two parabolas whose vertices are at most 90° apart as seen from the focus, we prove the sharp bound five with interval arithmetic. For two noncircular ellipses in space, the known upper bound is sixteen, and twelve is the conjectured maximum. We verify twelve by computer on 86.6% of the parameters.

## Lean 4 Verification

Lean 4 source: [https://github.com/david44hello/paper_confocal-conics-stationary-points/tree/main/lean](https://github.com/david44hello/paper_confocal-conics-stationary-points/tree/main/lean) (synced unchanged from public tag `v2.02`; checked with `lake comparator` using `nanoda` 0.4.32; registered on Palomar at [PALOMAR-2026-12-14-000038 v1](https://palomar-registry.org/entry?id=PALOMAR-2026-12-14-000038&version=1)). One statement is proved unconditionally, using only Lean's three standard axioms: the explicit pair of ellipses in Theorem 1.1(ii) has exactly twelve stationary pairs. The types of these twelve points, the upper bounds, and the other theorems are not formalized in Lean.

Theorem numbers as in version 3 of the paper.

Blog and proof news: https://mathpreprints.org/u/davegoel/lean/repo/paper_confocal-conics-stationary-points/

## Contents

- `paper/confocal_conics_stationary_points_v3.pdf`: the paper (v3, 44 pages).
- `paper/confocal_conics_stationary_points_v3.tex`: its LaTeX source.
- `lean/`: the Lean 4 formalization.
- `SHA256SUMS`: checksums of the files.

Earlier versions remain available at their tags.

## License

- The paper (`paper/`, `tex/`): Copyright (C) Dave Goel 2026–now. All rights reserved.
- Earlier public files (`lean/`, prior to `v3`): Copyright (C) Dave Goel 2026–now. Apache License, Version 2.0 (preserved from public tag `v2.02`; see `LICENSE-APACHE`).
- New files and revised repository documentation (added from `v3` on): Copyright (C) Dave Goel 2026–now. All rights reserved.

<!-- TIMESTAMP_PROOFS_START -->
## Cryptographic Timestamp Proofs

Independent RFC 3161 and OpenTimestamps (Bitcoin blockchain) cryptographic timestamp proofs for each public release:

- **`v1`** — [`timestamps/v1/TIMESTAMP_PROOF.md`](https://github.com/david44hello/paper_confocal-conics-stationary-points/blob/main/timestamps/v1/TIMESTAMP_PROOF.md) | signed manifest [`timestamps/v1/SHA256SUMS.txt`](https://github.com/david44hello/paper_confocal-conics-stationary-points/blob/main/timestamps/v1/SHA256SUMS.txt) (1 file: PDF) | RFC 3161 (DigiCert): `2026-12-23 12:45:16 UTC` (verified) | Bitcoin (OpenTimestamps): **Confirmed in Bitcoin block #981310** (`2026-12-23 13:40:58 UTC`)
- **`v2`** — [`timestamps/v2/TIMESTAMP_PROOF.md`](https://github.com/david44hello/paper_confocal-conics-stationary-points/blob/main/timestamps/v2/TIMESTAMP_PROOF.md) | signed manifest [`timestamps/v2/SHA256SUMS.txt`](https://github.com/david44hello/paper_confocal-conics-stationary-points/blob/main/timestamps/v2/SHA256SUMS.txt) (3 files: PDF, TeX source, source archive) | RFC 3161 (DigiCert): `2026-12-23 12:45:20 UTC` (verified) | Bitcoin (OpenTimestamps): **Confirmed in Bitcoin block #981310** (`2026-12-23 13:40:58 UTC`)
- **`v3`** — [`timestamps/v3/TIMESTAMP_PROOF.md`](https://github.com/david44hello/paper_confocal-conics-stationary-points/blob/main/timestamps/v3/TIMESTAMP_PROOF.md) | signed manifest [`timestamps/v3/SHA256SUMS.txt`](https://github.com/david44hello/paper_confocal-conics-stationary-points/blob/main/timestamps/v3/SHA256SUMS.txt) (3 files: PDF, TeX source, source archive) | RFC 3161 (DigiCert): `2026-12-28 13:25:55 UTC` (verified) | Bitcoin (OpenTimestamps): **Confirmed in Bitcoin block #982006** (`2026-12-28 13:35:03 UTC`)

Each proof certifies its own signed `timestamps/<version>/SHA256SUMS.txt` manifest (distinct from any repository root `SHA256SUMS` file), listing the exact files covered by that release timestamp.

*Verify independently:* drag any `.ots` file together with its certified file onto [opentimestamps.org](https://opentimestamps.org), or verify any `.tsr` file with `openssl ts -verify`.
<!-- TIMESTAMP_PROOFS_END -->
