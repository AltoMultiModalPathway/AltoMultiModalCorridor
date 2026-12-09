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

## 2026-12-09 — Evidence expansion, internal link repairs and recurring workflow

- Verified the new source archive at `c81c35576fbf676894ef4ba010a86043710cc5df`; all 19 postimage hashes from the previous terminology/SEO patch match after normalizing archive line endings. Maintainer output confirms the previous change was merged, pushed and incorporated in the new review branch.
- Repaired both proposal and benefits page links to the implemented `/evidence/` page. Audited the 13 public pages and shared navigation/layout, front matter, breadcrumb routes, image/download references and sitemap reference using a source-level Liquid/Markdown approximation; 364 internal reference occurrences, 44 distinct targets, no unresolved targets, no public fragment links. Actual generated Jekyll output and deployed HTTP status remain to be checked.
- Replaced `docs/Workflow.md` with recurring, explicit PowerShell commands for starting, exporting, importing, reviewing, refining, merging, publishing and verifying tasks. Removed historical MVP/bootstrap procedures; retained environment recovery in `docs/environment_setup.md`. Added previous-branch and approved-commit verification before export and after push to prevent the observed unmerged-branch issue.
- Expanded `evidence/index.md` with six precedents from slides 13–14 of `Corridor_for_All_Alto_Meeting_Draft_v0_6.pptx`: RS1, LGV Est/Moselle, Buitenvelderttunnel, Jauntal Bridge, Monoštor Bridge and Prater Bridge. Added nine byte-exact embedded photographs under `assets/images/evidence/`, with descriptive alt text, captions and slide credits. All nine passed image integrity checks. Publication-rights verification excluded by maintainer instruction. Credits are transcribed from slide placement; independent photo authorship not verified.
- Verified supporting sources: ECF and Mülheim for RS1; La Voie Bleue and OTUA for the Moselle route and railway crossing (precise service-road sharing arrangement remains unverified and is qualified); Schiphol and the Dutch official traffic decision for the cycling tunnel (not a verified evacuation-tunnel conversion); ÖBB for Jauntal; European Commission/CINEA and construction supplier for Monoštor; City of Vienna for Prater. Distinguish direct rail precedents from transferable road/airport examples. Added source links and relevance-to-Alto explanations.
- Updated evidence description metadata and SiteDesign/ContentPlan to reflect the current evidence route and editorial standards. Existing branding, stylesheet and cache-busting expression, all page permalinks, existing binary assets and prior change log entries retained.
- Full Jekyll build is pending because required pinned gems are unavailable here (`bundle3.3 check` reports missing gems). Static browser preview attempt was blocked by the runtime browser policy; visual/HTTP testing, local import, acceptance, commit, merge, deployment and live verification remain for the maintainer. Existing third-party links were not exhaustively revalidated in this internal-link audit.

## 2026-12-09 — Favicon, O-Train figure layout and development standards

- Verified the exported baseline `bbf41e9afd69311cb39102815f2e42cf7af706d4`, including the maintainer's revised Evidence page and the previously approved bilingual branding, terminology/SEO and stylesheet versioning.
- Added an original compact rail-and-pathway favicon in `assets/images/favicon.svg` and matching multi-resolution `favicon.ico` at the project root (16, 32, 48 and 64 px). Added explicit `relative_url` icon declarations to the shared default layout. The existing SEO tag and versioned stylesheet reference are unchanged. The project does not control host-root requests on GitHub Pages.
- Wrapped only the two Ottawa O-Train figures in the existing `grid grid-2` layout. No stylesheet change; all original figure markup, prose, captions, alt text, credits, links and images retained verbatim. Removing the wrapper and separating blank line restores the original Evidence page exactly (LF-normalized). Audited all 17 figure captions on the page: no remaining literal Markdown link syntax; no caption fixes needed. Existing external URLs were preserved, not revalidated or replaced.
- Updated `docs/SiteDesign.md` and `docs/Workflow.md` with mandatory content preservation, exact photo-credit/source relevance and successful retrieval checks for new or changed references, HTML anchor syntax in figure captions, responsive component reuse, and an explicit development checklist and local favicon/layout acceptance procedure. Existing evidence spelling and formatting issues are outside this structural task and were not changed.
- Validated SVG XML, all four ICO frames, declared asset paths, evidence preservation, caption markup, scope and patch whitespace. Desktop/mobile grid behavior is supported by the existing CSS; actual rendering remains pending: pinned GitHub Pages/Jekyll gems are missing and Chromium blocked the local fixture URL with ERR_BLOCKED_BY_ADMINISTRATOR. Local build, browser asset requests, desktop/mobile acceptance, commit/merge/push and live verification remain for the maintainer.
