# Cryptographic Timestamp Proof — paper_confocal-conics-stationary-points (v1)

This document certifies the exact cryptographic SHA-256 fingerprint(s) of the artifact(s) listed below
at the stated UTC time(s), using zero-trust, independently verifiable third-party timestamping protocols.
Only 32-byte SHA-256 hashes left the author's workstation to obtain these proofs.

## Timestamp Status at a Glance
- **Certified Artifact / Version:** `paper_confocal-conics-stationary-points (v1)`
- **Proof Package Generated:** `2026-12-23 12:45:17 UTC`
- **Manifest (`SHA256SUMS.txt`) SHA-256:** `67ee37704539f1d1435c8d71b76dcd3f8aa9955453521644aba52290d96898fb`
- **RFC 3161 Trusted Timestamp (Instant UTC):** **VERIFIED — 2026-12-23 12:45:16 UTC** (signed by DigiCert, serial `0x83000B2081BA3CD277715B89B4C8BAC2`; verified locally with OpenSSL against system CA root bundle)
- **OpenTimestamps (Bitcoin Blockchain):** **Pending Bitcoin confirmation — submitted 2026-12-23 12:45 UTC** (4 public Bitcoin calendar(s) committed; Bitcoin block inclusion typically completes in 1–2 hours; not yet Bitcoin-confirmed)

## Certified Files & Exact SHA-256 Fingerprints
| File | Size (bytes) | SHA-256 |
|---|---:|---|
| `v108_public.pdf` | 875,861 | `c19beb6ca49491b1360100651b4474a6e4bb6c490372290e57695a52ae3ec389` |

## Cryptographic Proof Files in This Folder
- **RFC 3161 (`.tsr`):** `SHA256SUMS.txt.tsr` certifies `SHA256SUMS.txt` (SHA-256 `67ee37704539f1d1435c8d71b76dcd3f8aa9955453521644aba52290d96898fb`) at **`2026-12-23 12:45:16 UTC`** via DigiCert (`http://timestamp.digicert.com`), status: **VERIFIED**.
- **RFC 3161 (`.tsr`):** `v108_public.pdf.tsr` certifies `v108_public.pdf` (SHA-256 `c19beb6ca49491b1360100651b4474a6e4bb6c490372290e57695a52ae3ec389`) at **`2026-12-23 12:45:16 UTC`** via DigiCert (`http://timestamp.digicert.com`), status: **VERIFIED**.
- **OpenTimestamps (`.ots`):** `SHA256SUMS.txt.ots` certifies `SHA256SUMS.txt` (SHA-256 `67ee37704539f1d1435c8d71b76dcd3f8aa9955453521644aba52290d96898fb`) — **Pending Bitcoin confirmation — submitted 2026-12-23 12:45 UTC** (calendars: `https://alice.btc.calendar.opentimestamps.org`, `https://bob.btc.calendar.opentimestamps.org`, `https://btc.calendar.catallaxy.com`, `https://finney.calendar.eternitywall.com`).
- **OpenTimestamps (`.ots`):** `v108_public.pdf.ots` certifies `v108_public.pdf` (SHA-256 `c19beb6ca49491b1360100651b4474a6e4bb6c490372290e57695a52ae3ec389`) — **Pending Bitcoin confirmation — submitted 2026-12-23 12:45 UTC** (calendars: `https://alice.btc.calendar.opentimestamps.org`, `https://bob.btc.calendar.opentimestamps.org`, `https://btc.calendar.catallaxy.com`, `https://finney.calendar.eternitywall.com`).

## Public Links & Third-Party Web Archives
- **Zenodo:** https://doi.org/10.5281/zenodo.25009552
- **GitHub:** https://github.com/david44hello/paper_confocal-conics-stationary-points/tree/v1.08
- **Wayback Machine** (`https://doi.org/10.5281/zenodo.25009552`): `http_520` (Best-effort ping returned HTTP 520 (non-fatal))
- **Wayback Machine** (`https://github.com/david44hello/paper_confocal-conics-stationary-points/tree/v1.08`): `http_520` (Best-effort ping returned HTTP 520 (non-fatal))
- **Software Heritage** (`https://github.com/david44hello/paper_confocal-conics-stationary-points`): `accepted` -> https://archive.softwareheritage.org/browse/origin/directory/?origin_url=https%3A%2F%2Fgithub.com%2Fdavid44hello%2Fpaper_confocal-conics-stationary-points (Save request status: accepted)

## How Anyone Can Independently Verify This Proof

1. **Check that the artifact files match the signed manifest:**
   ```bash
   sha256sum -c SHA256SUMS.txt
   ```
2. **Verify the OpenTimestamps Bitcoin proof (no installation required):**
   - Drag and drop `SHA256SUMS.txt` and `SHA256SUMS.txt.ots` onto **https://opentimestamps.org**
   - Or drag and drop `v108_public.pdf` and `v108_public.pdf.ots` directly onto **https://opentimestamps.org**
   - Or from the command line (`opentimestamps-client`):
     ```bash
     ots verify SHA256SUMS.txt.ots
     ```
3. **Verify the instant RFC 3161 UTC timestamp with standard OpenSSL:**
   ```bash
   openssl ts -verify -in SHA256SUMS.txt.tsr -data SHA256SUMS.txt -CAfile /etc/ssl/certs/ca-certificates.crt
   openssl ts -reply -in SHA256SUMS.txt.tsr -text
   ```
