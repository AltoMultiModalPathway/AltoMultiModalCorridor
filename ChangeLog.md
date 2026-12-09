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

## 2026-11-29 — Corridor for All bilingual website branding

- Implemented the approved English and French names and taglines in `_config.yml`, shared header/footer and homepage hero. Added responsive styles in `assets/css/site.css`, equal typographic prominence and language attributes; retained the original proposal heading, illustration and navigation.
- Updated site/home/contact/updates metadata, README, SiteDesign, ContentPlan and ImplementationPlan. SiteDesign records the exact branding and phase scope. Existing URLs, images, downloadable PDFs, email address and substantive advocacy content are unchanged. The social preview image is intentionally unchanged; metadata text is updated. No full-site French translation or new logo in this phase.
- Maintainer terminal output confirms Windows PowerShell export/import, rejection on a dirty working tree and on `main`, and successful publication of workflow tooling. Baseline mismatch rejection and fresh Jekyll preview were not explicitly shown.
- Verified YAML/front matter, exact branding text and language attributes, preserved route/asset references and CSS rendering using a static HTML approximation in Chromium at widths 320, 375, 700, 880, 1024 and 1440 pixels (no horizontal page overflow, equal font sizes per language pair, hero image loaded). Reviewed desktop/mobile screenshots. Checked Git patch application and whitespace in fresh temporary LF and CRLF checkouts.
- Full Jekyll build, generated SEO metadata, actual internal navigation and local Firefox preview remain for the maintainer; GitHub Pages gems are unavailable in the assistant environment. No publication performed by the assistant.

## 2026-11-29 — Compact English-first branding

- Refined `assets/css/site.css`: reduced the homepage English name to 28–32px and French name to half that size; English tagline 16–18px, French tagline 12px. Header and footer names use 16px English and 12px French for legibility. Reduced spacing within the hero branding. All sizes assume the default 16px root font size.
- Updated `docs/SiteDesign.md` to supersede equal visual prominence on English pages. Exact branding wording, metadata, HTML, images, navigation and URLs remain unchanged.
- Verified the supplied baseline and static Chromium rendering of the homepage markup and CSS at 320, 375, 700, 880, 1024 and 1440px; checked language font sizes, no horizontal overflow and image loading. Full Jekyll build and local visual acceptance remain for the maintainer.

## 2026-12-09 — Multi-use pathway terminology, SEO and stylesheet cache versioning

- Updated living advocacy copy, page titles/descriptions/summaries, image descriptions and the editable outreach letter to use multi-use pathway (MUP), multi-use trail or multi-use path as appropriate. Retained multimodal corridor/transportation/integration language for the combined rail and active transportation system. Preserved the exact bilingual branding, existing CSS and visual hierarchy, URLs, email address, asset filenames, historical source references, images and PDFs (including the legacy-named backgrounder).
- Updated `_config.yml` metadata and default social preview image alt text through the existing Jekyll SEO Tag integration; no extra meta-keywords tag or preview image replacement. Added automatic build-time stylesheet URL versioning in `_layouts/default.html` using `site.time` and the existing `relative_url` filter, without new dependencies.
- Documented the terminology and cache mechanism in `docs/SiteDesign.md`, editorial standard in `docs/ContentPlan.md`, acceptance steps in `docs/Workflow.md`, and updated README. Previous change log entries are intact.
- Source checks: parsed site YAML and all 13 public page front matter blocks; compared permalink and link/asset references, preserved branding and binary assets, verified the old physical-trail terminology is absent from public page copy and metadata (legacy filenames excluded), and checked the shared SEO and stylesheet expressions. Ruby timestamp formatting verified. Found two pre-existing references to `/evidence/research/` with no corresponding source page; left unchanged pending separate approval.
- Full Jekyll build and generated SEO/cache-version acceptance tests remain for the maintainer: the pinned GitHub Pages/Jekyll gems are not available in the assistant runtime. Local preview, user approval, commit, merge, deployment and live verification are pending.
