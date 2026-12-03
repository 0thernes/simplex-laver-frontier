# Operations, Archival, & Offsite Mirroring (`docs/operations.md`)

## Archival & Backup Strategy
- **Primary Git Repository:** `https://github.com/0thernes/simplex-laver-frontier`
- **Master Research Archive Registration:** Registered in `0thernes-research-archive` (pinned commit SHA, frozen PDF, arXiv source tarball, SHA-256 manifest).
- **Offline Git Bundle & Offsite Mirror:** Create a self-contained portable mirror bundle at any release tag via:
  ```bash
  git bundle create dist/simplex-laver-frontier-v1.0.0.bundle --all
  ```
  and mirror snapshots to Software Heritage (`archive.softwareheritage.org`) and Zenodo upon publication.
- **Data Checksums:** `data/MANIFEST.sha256` and root `CHECKSUMS.sha256` pin SHA-256 digests of all frozen datasets, JSON receipts, and PDF/tarball deliverables.
