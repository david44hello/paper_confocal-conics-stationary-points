# Cryptographic Timestamp Proof — paper_confocal-conics-stationary-points (v3)

This document certifies the exact cryptographic SHA-256 fingerprint(s) of the artifact(s) listed below
at the stated UTC time(s), using zero-trust, independently verifiable third-party timestamping protocols.
Only 32-byte SHA-256 hashes left the author's workstation to obtain these proofs.

## Timestamp Status at a Glance
- **Certified Artifact / Version:** `paper_confocal-conics-stationary-points (v3)`
- **Proof Package Generated:** `2026-12-28 13:26:01 UTC`
- **Manifest (`SHA256SUMS.txt`) SHA-256:** `4f9ed9d60865f33077f59097cb53a8a7368b40073f567135ec83a95dbc2e9658`
- **RFC 3161 Trusted Timestamp (Instant UTC):** **VERIFIED — 2026-12-28 13:25:55 UTC** (signed by DigiCert, serial `0x8010C7F1C97D15417FFCD5AD7798116D`; verified locally with OpenSSL against system CA root bundle)
- **OpenTimestamps (Bitcoin Blockchain):** **Pending Bitcoin confirmation — submitted 2026-12-28 13:25 UTC** (4 public Bitcoin calendar(s) committed; Bitcoin block inclusion typically completes in 1–2 hours; not yet Bitcoin-confirmed)

## Certified Files & Exact SHA-256 Fingerprints
| File | Size (bytes) | SHA-256 |
|---|---:|---|
| `confocal_conics_stationary_points_v3.pdf` | 868,904 | `b51eb34ed5911918252bd56547e4f1842c91e35bcba24842291a9e222b45cf07` |
| `confocal_conics_stationary_points_v3.tex` | 208,495 | `b001acea0b715cb0e5fcab6baf39cc35d32c410d7210766d1d8ab5e4680196ee` |
| `confocal_conics_stationary_points_v3_source.zip` | 67,630 | `a51dfc43799a842fbbcf62a95a457d9e3ad843ae6caf12d1983c0d53723b9d5f` |

## Cryptographic Proof Files in This Folder
- **RFC 3161 (`.tsr`):** `SHA256SUMS.txt.tsr` certifies `SHA256SUMS.txt` (SHA-256 `4f9ed9d60865f33077f59097cb53a8a7368b40073f567135ec83a95dbc2e9658`) at **`2026-12-28 13:25:55 UTC`** via DigiCert (`http://timestamp.digicert.com`), status: **VERIFIED**.
- **RFC 3161 (`.tsr`):** `confocal_conics_stationary_points_v3.pdf.tsr` certifies `confocal_conics_stationary_points_v3.pdf` (SHA-256 `b51eb34ed5911918252bd56547e4f1842c91e35bcba24842291a9e222b45cf07`) at **`2026-12-28 13:25:55 UTC`** via DigiCert (`http://timestamp.digicert.com`), status: **VERIFIED**.
- **OpenTimestamps (`.ots`):** `SHA256SUMS.txt.ots` certifies `SHA256SUMS.txt` (SHA-256 `4f9ed9d60865f33077f59097cb53a8a7368b40073f567135ec83a95dbc2e9658`) — **Pending Bitcoin confirmation — submitted 2026-12-28 13:25 UTC** (calendars: `https://alice.btc.calendar.opentimestamps.org`, `https://bob.btc.calendar.opentimestamps.org`, `https://btc.calendar.catallaxy.com`, `https://finney.calendar.eternitywall.com`).
- **OpenTimestamps (`.ots`):** `confocal_conics_stationary_points_v3.pdf.ots` certifies `confocal_conics_stationary_points_v3.pdf` (SHA-256 `b51eb34ed5911918252bd56547e4f1842c91e35bcba24842291a9e222b45cf07`) — **Pending Bitcoin confirmation — submitted 2026-12-28 13:25 UTC** (calendars: `https://alice.btc.calendar.opentimestamps.org`, `https://bob.btc.calendar.opentimestamps.org`, `https://btc.calendar.catallaxy.com`, `https://finney.calendar.eternitywall.com`).

## Public Links & Third-Party Web Archives
- **Zenodo:** https://doi.org/10.5281/zenodo.25717010
- **GitHub:** https://github.com/david44hello/paper_confocal-conics-stationary-points/tree/v3
- **Wayback Machine** (`https://doi.org/10.5281/zenodo.25717010`): `unavailable` (Best-effort ping did not complete within 6s (TimeoutError: The read operation timed out))
- **Wayback Machine** (`https://github.com/david44hello/paper_confocal-conics-stationary-points/tree/v3`): `unavailable` (Best-effort ping did not complete within 6s (TimeoutError: The read operation timed out))
- **Software Heritage** (`https://github.com/david44hello/paper_confocal-conics-stationary-points`): `accepted` -> https://archive.softwareheritage.org/browse/origin/directory/?origin_url=https%3A%2F%2Fgithub.com%2Fdavid44hello%2Fpaper_confocal-conics-stationary-points (Save request status: accepted)

## How Anyone Can Independently Verify This Proof

1. **Check that the artifact files match the signed manifest:**
   ```bash
   sha256sum -c SHA256SUMS.txt
   ```
2. **Verify the OpenTimestamps Bitcoin proof (no installation required):**
   - Drag and drop `SHA256SUMS.txt` and `SHA256SUMS.txt.ots` onto **https://opentimestamps.org**
   - Or drag and drop `confocal_conics_stationary_points_v3.pdf` and `confocal_conics_stationary_points_v3.pdf.ots` directly onto **https://opentimestamps.org**
   - Or from the command line (`opentimestamps-client`):
     ```bash
     ots verify SHA256SUMS.txt.ots
     ```
3. **Verify the instant RFC 3161 UTC timestamp with standard OpenSSL:**
   ```bash
   openssl ts -verify -in SHA256SUMS.txt.tsr -data SHA256SUMS.txt -CAfile /etc/ssl/certs/ca-certificates.crt
   openssl ts -reply -in SHA256SUMS.txt.tsr -text
   ```
