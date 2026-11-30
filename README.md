# Corridor for All / Un corridor pour tous

High-Speed Rail. Human-Speed Trail.

Train à grande vitesse. Sentier à échelle humaine

Static advocacy website for a multimodal pathway alongside the proposed Alto high-speed rail corridor. The public branding requirements are recorded in [docs/SiteDesign.md](docs/SiteDesign.md).

## Stack

- GitHub Pages
- Jekyll
- Markdown content pages
- Shared layouts/includes
- Custom CSS

## Local development

1. Install Ruby and Bundler.
2. Run `bundle install`.
3. Run `bundle exec jekyll serve`.
4. Open the local server URL shown in the terminal.

## Collaboration workflow

See [docs/Workflow.md](docs/Workflow.md) for the current Git/ChatGPT export, import, review and publishing process. Use a clean Git clone, not an extracted GitHub ZIP, for local development.

- `scripts/Export-Repository.ps1`: export a committed source snapshot.
- `scripts/Import-Repository.ps1`: check and apply a returned change package on a review branch.
- [ChangeLog.md](ChangeLog.md): append-only collaboration change history.

## Key documentation

- `docs/SiteDesign.md`
- `docs/ImplementationPlan.md`
- `docs/ContentPlan.md`

## Current implementation scope

This repo currently implements:

- Phase 0 — foundation and site shell
- Phase 1 — MVP information architecture and core pages

Phase 2+ pages remain to be added once the MVP content is stable.
