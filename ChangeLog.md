# Change log

Append new dated entries at the end. Do not overwrite, reorder or remove existing entries.
Record scope, files changed, tests actually run, and known limitations. Git history remains the authoritative record of earlier changes.

## 2026-11-29 — Collaboration workflow setup

- Added PowerShell export and import scripts, a documented review-branch workflow, and local exchange-directory exclusions.
- Updated README and environment setup references. Preserved previous workflow guidance as historical context.
- No advocacy copy, branding, navigation, images or URL changes in this task.
- Bootstrap patch checked and applied in fresh temporary Git checkouts (including CRLF); Git archive contents and base commit comment verified; Windows PowerShell and local Jekyll acceptance testing still required.

## 2026-11-29 — Collaboration workflow acceptance test

- Verified the exported source ZIP, including its original base commit, source files, images and PDFs; no Git history, generated site or exchange directory included.
- Compared the export with the original source snapshot: only the intended eight workflow files changed, excluding line-ending differences.
- This append-only entry is the documentation-only import test. Local PowerShell import, rejection checks and Jekyll preview remain to be confirmed by the maintainer.
