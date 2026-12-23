# Cryptographic Timestamp Proof — paper_confocal-conics-stationary-points (v2)

This document certifies the exact cryptographic SHA-256 fingerprint(s) of the artifact(s) listed below
at the stated UTC time(s), using zero-trust, independently verifiable third-party timestamping protocols.
Only 32-byte SHA-256 hashes left the author's workstation to obtain these proofs.

## Timestamp Status at a Glance
- **Certified Artifact / Version:** `paper_confocal-conics-stationary-points (v2)`
- **Proof Package Generated:** `2026-12-23 12:45:22 UTC`
- **Manifest (`SHA256SUMS.txt`) SHA-256:** `8de9712e670ee4867b941d25574b580b175eadfac502527dd588e53ba05bcff3`
- **RFC 3161 Trusted Timestamp (Instant UTC):** **VERIFIED — 2026-12-23 12:45:20 UTC** (signed by DigiCert, serial `0x321D7AA23BDA103509D8CAB208C80C2B`; verified locally with OpenSSL against system CA root bundle)
- **OpenTimestamps (Bitcoin Blockchain):** **Pending Bitcoin confirmation — submitted 2026-12-23 12:45 UTC** (4 public Bitcoin calendar(s) committed; Bitcoin block inclusion typically completes in 1–2 hours; not yet Bitcoin-confirmed)

## Certified Files & Exact SHA-256 Fingerprints
| File | Size (bytes) | SHA-256 |
|---|---:|---|
| `P056_v2.pdf` | 844,894 | `4482306ebee8255add2804fa6ea23741501f4ddead9bd0d1206986c9e832d18f` |
| `P056_v2.tex` | 208,133 | `9db0f089e257e3d2f6612f6ffc825ebdcc08a930e33d34421fe205129271812e` |
| `P056_v2_source.zip` | 67,474 | `19bba4473750dcc9584e3a91c0fb68683d86f5da77935df86b7ff3e365391d69` |

## Cryptographic Proof Files in This Folder
- **RFC 3161 (`.tsr`):** `SHA256SUMS.txt.tsr` certifies `SHA256SUMS.txt` (SHA-256 `8de9712e670ee4867b941d25574b580b175eadfac502527dd588e53ba05bcff3`) at **`2026-12-23 12:45:20 UTC`** via DigiCert (`http://timestamp.digicert.com`), status: **VERIFIED**.
- **RFC 3161 (`.tsr`):** `P056_v2.pdf.tsr` certifies `P056_v2.pdf` (SHA-256 `4482306ebee8255add2804fa6ea23741501f4ddead9bd0d1206986c9e832d18f`) at **`2026-12-23 12:45:20 UTC`** via DigiCert (`http://timestamp.digicert.com`), status: **VERIFIED**.
- **OpenTimestamps (`.ots`):** `SHA256SUMS.txt.ots` certifies `SHA256SUMS.txt` (SHA-256 `8de9712e670ee4867b941d25574b580b175eadfac502527dd588e53ba05bcff3`) — **Pending Bitcoin confirmation — submitted 2026-12-23 12:45 UTC** (calendars: `https://alice.btc.calendar.opentimestamps.org`, `https://bob.btc.calendar.opentimestamps.org`, `https://btc.calendar.catallaxy.com`, `https://finney.calendar.eternitywall.com`).
- **OpenTimestamps (`.ots`):** `P056_v2.pdf.ots` certifies `P056_v2.pdf` (SHA-256 `4482306ebee8255add2804fa6ea23741501f4ddead9bd0d1206986c9e832d18f`) — **Pending Bitcoin confirmation — submitted 2026-12-23 12:45 UTC** (calendars: `https://alice.btc.calendar.opentimestamps.org`, `https://bob.btc.calendar.opentimestamps.org`, `https://btc.calendar.catallaxy.com`, `https://finney.calendar.eternitywall.com`).

## Public Links & Third-Party Web Archives
- **Zenodo:** https://doi.org/10.5281/zenodo.25565693
- **GitHub:** https://github.com/david44hello/paper_confocal-conics-stationary-points/tree/v2
- **Wayback Machine** (`https://doi.org/10.5281/zenodo.25565693`): `http_520` (Best-effort ping returned HTTP 520 (non-fatal))
- **Wayback Machine** (`https://github.com/david44hello/paper_confocal-conics-stationary-points/tree/v2`): `http_520` (Best-effort ping returned HTTP 520 (non-fatal))
- **Software Heritage** (`https://github.com/david44hello/paper_confocal-conics-stationary-points`): `accepted` -> https://archive.softwareheritage.org/browse/origin/directory/?origin_url=https%3A%2F%2Fgithub.com%2Fdavid44hello%2Fpaper_confocal-conics-stationary-points (Save request status: accepted)

## How Anyone Can Independently Verify This Proof

1. **Check that the artifact files match the signed manifest:**
   ```bash
   sha256sum -c SHA256SUMS.txt
   ```
2. **Verify the OpenTimestamps Bitcoin proof (no installation required):**
   - Drag and drop `SHA256SUMS.txt` and `SHA256SUMS.txt.ots` onto **https://opentimestamps.org**
   - Or drag and drop `P056_v2.pdf` and `P056_v2.pdf.ots` directly onto **https://opentimestamps.org**
   - Or from the command line (`opentimestamps-client`):
     ```bash
     ots verify SHA256SUMS.txt.ots
     ```
3. **Verify the instant RFC 3161 UTC timestamp with standard OpenSSL:**
   ```bash
   openssl ts -verify -in SHA256SUMS.txt.tsr -data SHA256SUMS.txt -CAfile /etc/ssl/certs/ca-certificates.crt
   openssl ts -reply -in SHA256SUMS.txt.tsr -text
   ```
