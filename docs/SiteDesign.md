# SiteDesign.md

## Purpose

This document captures the agreed design direction for the Corridor for All / Un corridor pour tous advocacy website so that the site can be developed consistently over time and the key decisions from early planning are not lost.

This document is intended to be stored in source control and updated deliberately as the design evolves.

---

## Approved public branding (2026-11-29)

The initiative uses these exact names and taglines:

| Language | Name | Tagline |
| --- | --- | --- |
| English | Corridor for All | High-Speed Rail. Human-Speed Trail. |
| French | Un corridor pour tous | Train à grande vitesse. Sentier à échelle humaine |

- On the current English-language pages, English branding is visually primary and French branding is secondary. The homepage English name uses a responsive 1.75–2rem (28–32px at the default root font size); the French name is 50% of that size, with a lighter weight. The English tagline uses 1–1.125rem (16–18px); the French tagline uses 0.75rem (12px) and regular weight. The header and footer use 1rem (16px) for the English name and 0.75rem (12px) for the French name to preserve legibility. Keep the hero branding vertically compact so the corridor illustration remains prominent. Use actual text and language attributes, not words baked into images. A future French-language version may reverse the visual hierarchy; it is outside this task.
- `_config.yml` holds the authoritative `brand` fields for visible names and taglines, plus the combined `title` and description used by Jekyll SEO. Keep metadata and documentation consistent if the branding changes.
- The homepage retains its descriptive proposal heading, conceptual illustration, existing copy and calls to action. Use the existing colour palette and typography; no new logo is required for this phase.
- The header retains its navigation and utility links; on wider screens the bilingual name occupies its own row above the navigation. At smaller widths the layout stacks and wraps naturally.
- Update campaign-name references in metadata and project documentation. Preserve references to Alto as the rail project and to the physical multi-use trail. Preserve existing downloadable PDFs, illustrations, email address, GitHub identity and all published URLs.
- This is a bilingual brand identity, not a full French-language translation. The existing site content and navigation remain in English.

---

## Terminology and search presentation (2026-12-09)

- Use **multi-use pathway (MUP)** for the proposed public facility, introducing the abbreviation on the homepage and the proposal page. Use **multi-use trail** or **multi-use path** where natural, especially when describing existing facilities. Use lowercase in prose and title case in headings. Use a hyphen in `multi-use`.
- Retain **multimodal transportation corridor**, **multimodal corridor** and **multimodal integration** when describing the combined rail and active transportation system. Do not imply that the pathway alone is the whole corridor.
- Keep the approved bilingual names, taglines and English-first visual hierarchy unchanged. For a future French translation, use *sentier polyvalent* for the pathway and *corridor de transport multimodal* for the combined corridor.
- Align the visible proposal heading, relevant page titles, descriptions, summaries, and descriptive image alternative text with the terminology. The existing `{% seo %}` tag in `_layouts/default.html` generates search and social metadata (including Open Graph and Twitter card data) from `_config.yml` and page front matter. Preserve canonical URLs and the default preview image path; use descriptive image alt metadata. Do not add a meta-keywords tag or duplicate manually generated SEO tags. Use natural, relevant words rather than keyword stuffing.
- Preserve direct quotations, source titles, published permalinks, GitHub repository identity, asset filenames, email address and historical change log entries. Existing binary images and PDFs are not rewritten in this phase; they may still contain legacy wording. Update living advocacy text, including the downloadable editable email template, but do not silently revise archived source documents. The example directory name in historical plans is not a migration instruction.

## Browser favicon (2026-12-09)

- Use the compact Corridor for All rail-and-pathway mark for browser tabs: `assets/images/favicon.svg` (editable vector source) and `favicon.ico` (16, 32, 48 and 64 px fallback). This is a browser icon, not a replacement for the approved bilingual wordmark or social preview image.
- Declare both icons in `_layouts/default.html`, using Jekyll's `relative_url` filter so the generated URLs include the project base URL. Keep the ICO at the project root. No change to the SEO logo, social image or stylesheet versioning is needed.
- Verify the generated icon URLs, their responses, and the browser tab on the local and published sites. An explicit icon avoids reliance on the browser's implicit host-root `/favicon.ico` request; a project site does not control the GitHub Pages host root. A cached older page or unrelated client may still request that path.

## Stylesheet cache versioning (2026-12-09)

- The shared `_layouts/default.html` layout loads `assets/css/site.css` using `relative_url` followed by `?v={{ site.time | date: '%s' }}`. Jekyll's build time supplies a Unix timestamp. This keeps the same asset path (including the project base URL) while giving normal successive builds a new stylesheet URL. It does not require a custom plugin or a manual version increment.
- This deliberately versions the stylesheet on every full build, even when CSS has not changed. A normal reload after deployment fetches the current stylesheet once the visitor receives the new HTML. It cannot invalidate a cached HTML document or a separately cached social preview; old HTML may still need to refresh. Restart Jekyll after configuration changes and use a full build rather than incremental mode for acceptance tests.
- Verify generated HTML has a numeric `v` query value, that all pages use the same value within a build, that separate builds at least one second apart produce different values, and that the versioned CSS URL returns the unchanged stylesheet locally and after deployment. See [Workflow.md](Workflow.md) for commands.

---

## Design goals

The site should:

- explain the multi-use trail concept clearly and credibly
- support advocacy for considering a multi-use trail alongside the proposed Alto high-speed rail project
- help different audiences quickly find the information they need
- present evidence, concerns, and tradeoffs honestly
- convert interest into concrete action
- remain simple enough to launch as a maintainable GitHub Pages static site

---

## Core design principles

### 1. Organize by user questions, not content type
The site should be organized around what visitors are trying to understand or do, not around internal document types like reports, letters, visuals, or PDFs.

### 2. Keep the hierarchy shallow
The site should use a shallow, topic-based hierarchy that is easy to scan and navigate.

### 3. Treat concerns seriously
The site must not read like pure promotion. It should acknowledge legitimate concerns and distinguish between what is known, what is plausible, and what still requires study.

### 4. Separate persuasion from proof
The persuasive case should be readable and accessible, while detailed evidence and downloadable materials should live in dedicated support sections.

### 5. Build for an MVP first
The design should support a lean launch first, then expand later as content volume and campaign needs grow.

### 6. Embed visuals where they do explanatory work
Maps, figures, and visuals should generally be embedded into relevant pages rather than presented as a standalone top-level section.

### 7. Use plain-language labels
Navigation labels should be concise, readable, and audience-centered.

---

## The six core personas

The site design is based on six primary personas.

### 1. Public Decision-Maker
A federal, municipal, agency, or institutional actor who can influence whether the trail concept is considered, studied, supported, or integrated.

### 2. Technical Implementer
A planner, engineer, project development staffer, transportation official, environmental reviewer, or similar professional evaluating feasibility and interfaces.

### 3. Corridor Community Member
A resident, neighbourhood stakeholder, parent, nearby business owner, local trail user, or community association member affected by or interested in the corridor.

### 4. Supportive Advocate
An active transportation advocate, trail/cycling group member, environmental advocate, coalition partner, or civic supporter looking to advance the idea.

### 5. Skeptical Stakeholder
A concerned resident, cautious official, critic, property-rights oriented observer, or journalist pressure-testing the idea.

### 6. Media / Research Intermediary
A journalist, policy analyst, academic, public-interest researcher, or partner organization preparing a summary, briefing, or presentation.

---

## Persona matrix

| Persona | Role in the Alto ecosystem | Top questions | Top tasks | Needed content | Desired action |
|---|---|---|---|---|---|
| Public Decision-Maker | Can influence whether the trail concept is considered, studied, supported, or integrated | What is proposed? Why is it in the public interest? Is it credible enough to merit study? Does it help address broader project concerns? | Review quickly, assess credibility, brief others, compare with policy goals | Executive summary, one-pager, benefits case, issues-and-solutions framing, precedent summaries, clear asks | Support further study, request briefing, share internally |
| Technical Implementer | Evaluates feasibility, constraints, interfaces, and study paths | What is the physical concept? How might it interface with the corridor? What constraints are acknowledged? What still needs study? | Evaluate feasibility, test assumptions, identify gaps, compare examples | Scope diagrams, design principles, tradeoffs, case studies, corridor context, technical FAQ | Treat the proposal as credible input and engage on design/study questions |
| Corridor Community Member | Lives near, uses, or is affected by the corridor | What does this mean for my area? What are the benefits? What are the risks? How can I have a say? | Understand impacts, check local relevance, follow updates, decide whether to support | Plain-language explainer, local benefits, concerns page, timeline, engagement info, FAQ | Stay informed, attend events, contact officials, support or share |
| Supportive Advocate | Helps amplify, organize, and legitimize support | What is the strongest argument? What evidence can I cite? What can I share? What is the ask? | Reuse messaging, recruit support, brief others, circulate materials | Talking points, evidence summaries, downloadable briefs, action info, partner resources | Amplify, organize, advocate, recruit allies |
| Skeptical Stakeholder | Tests whether the proposal is overstated or incomplete | Is this spin? What does it not solve? What are the downsides? Are claims sourced? Are uncertainties acknowledged? | Pressure-test claims, verify facts, assess balance and honesty | Concerns page, tradeoffs/open questions, cited evidence, precise language | Move from dismissal to cautious engagement, or at least view the proposal as serious |
| Media / Research Intermediary | Translates the proposal for broader audiences | What is the proposal? What is Alto context? Who supports it? What are the key facts and dates? | Pull facts, cite sources, build summaries, find assets and contacts | Timeline, fact sheet, evidence library, downloadable assets, media kit, contact info | Cover it accurately, brief others, request interview/comment |

---

## Persona matrix tied to site sections and page priorities

| Persona | Primary site sections | Secondary site sections | First pages they should find | Page priority / emphasis |
|---|---|---|---|---|
| Public Decision-Maker | The Case, Issues & Solutions, Evidence | Updates, Get Involved | Home, What Is Proposed?, Why It Matters, How the Trail Helps, Research | Very high on concise summaries, evidence-backed claims, and a clear ask |
| Technical Implementer | The Case, Issues & Solutions, Evidence | FAQ, Updates | What Is Proposed?, How the Trail Helps, Open Questions, Case Studies, Research | Very high on scope clarity, precedents, and acknowledged constraints |
| Corridor Community Member | Home, The Case, Issues & Solutions, Updates | Get Involved, FAQ | Home, Why It Matters, Concerns, Timeline, Events | Very high on plain language, local relevance, clarity, and trust |
| Supportive Advocate | Get Involved, Evidence, The Case | Updates, Media Kit | Take Action, Contact Decision-Makers, Why It Matters, Downloads, Statements/updates | Very high on shareable content, talking points, and downloadable materials |
| Skeptical Stakeholder | Issues & Solutions, Evidence | FAQ, The Case | Concerns, Open Questions, Research, Case Studies | Very high on honesty, citations, nuance, and non-hype language |
| Media / Research Intermediary | Updates, Evidence, Media Kit | Contact, The Case | Latest, Timeline, fact-summary content, Downloads, Media Kit, Contact | Very high on dates, sources, downloadable assets, and quick orientation |

---

## Final information architecture

### Main navigation

- Home
- The Case
- Issues & Solutions
- Evidence
- Updates
- Get Involved

### Utility links

- FAQ
- Media Kit
- Contact

### Footer-only links

- Accessibility
- Privacy

### Primary header CTA

- Take Action

---

## Final sitemap

### Home
- URL: `/`
- Purpose: orient first-time visitors, explain the idea quickly, and route users to the right next step

### The Case
- URL: `/the-case/`
- Purpose: present the persuasive public-interest case for the idea
- Subpages:
  - What Is Proposed?
  - Why It Matters
  - Benefits
  - Examples

### Issues & Solutions
- URL: `/issues-and-solutions/`
- Purpose: build credibility by addressing concerns directly and honestly
- Subpages:
  - Concerns
  - How the Trail Helps
  - Open Questions

### Evidence
- URL: `/evidence/`
- Purpose: back up the site’s claims with sources, examples, and downloadable material
- Current implementation: `/evidence/` contains both research and case studies. Link to this implemented route, not to the planned research, case-study or download subpages until those exist.
- Possible future subpages: Research, Case Studies, Downloads.

### Updates
- URL: `/updates/`
- Purpose: show the site is current and the campaign is active
- Subpages:
  - Latest
  - Timeline
  - Events

### Get Involved
- URL: `/get-involved/`
- Purpose: turn support into action
- Subpages:
  - Take Action
  - Contact Decision-Makers
  - Stay Connected

### Utility pages
- FAQ
- Media Kit
- Contact
- Accessibility
- Privacy

---

## Homepage content model

The homepage should be directional rather than encyclopedic.

### Recommended homepage sections

1. Hero
   - short statement of the proposal
   - primary CTA: Learn the Case
   - secondary CTA: Take Action

2. Why this matters
   - 3 short benefit cards or summary points

3. Concerns, taken seriously
   - short credibility block linking to Issues & Solutions

4. Evidence
   - quick links to Research, Case Studies, and Downloads

5. What’s happening now
   - latest development
   - next engagement moment
   - latest statement/brief

6. Take action
   - 2–3 concrete actions only

---

## Navigation and wayfinding guidance

### Header
- site title/logo on the left
- main nav in a consistent position
- Take Action button highlighted on the right

### Breadcrumbs
Use breadcrumbs on interior pages to show location in the hierarchy.

Example:

`Home > Issues & Solutions > How the Trail Helps`

### Section landing pages
Each major section should have a landing page with:
- a brief introduction
- summary cards to the most important subpages
- one clear CTA

---

## Content model guidance

### What belongs on persuasive pages
- plain-language explanation
- structured arguments
- embedded visuals where useful
- concise summaries and next-step links

### What belongs on evidence pages
- source-backed summaries
- case studies
- downloadable artifacts
- dates and context
- For infrastructure precedents, distinguish direct rail examples from transferable road/airport designs, give authoritative source links and a separately labelled relevance-to-Alto interpretation; qualify unverified claims. Include descriptive alternative text and photo credits, and do not assume that a precedent proves site-specific safety or feasibility.

### Content preservation and source verification (mandatory)

- Treat the maintainer's latest committed text, captions, credits, quotations, links and image alternative text as authoritative. Preserve them verbatim in layout-only or coding tasks. Do not make unsolicited editorial changes, even to improve wording or fix apparent errors; report such issues separately.
- When adding evidence from a supplied document or presentation, retain the original captions and attribution. Do not invent, paraphrase or substitute captions, credits or source links without explicit approval. If a caption or credit is missing or uncertain, flag it for the maintainer rather than guess.
- Verify every new or changed source link against its actual destination: it must load successfully and directly support the specific claim or photograph (not merely the same topic). For photo credits, prefer the page containing the actual photograph and credit; confirm that the photo corresponds. Record any blocked, missing, inaccessible or unverified source and do not present it as verified or silently replace it. Preserve existing approved links unless changes are authorized. Verification of publication rights is a separate task when requested.
- Keep factual evidence separate from interpretation; clearly identify unsupported claims. Do not fill gaps by generating plausible wording or citations.
- For HTML `<figure>` and `<figcaption>` blocks use HTML anchors (`<a href="URL">Link text</a>`) rather than Markdown links. Use normal Markdown links in Markdown prose. Audit the generated caption rendering and click the links when possible.
- Use the existing `.grid.grid-2` pattern to group two related figures, retaining their order, captions and image aspect ratios. It displays side by side when the available content width accommodates two 260px columns and stacks when it does not. Reuse responsive components instead of adding redundant CSS; verify desktop and narrow mobile widths, including overflow and caption legibility.

### What belongs on action pages
- clear asks
- simple instructions
- contact or sign-up pathways
- partner/support information

---

## Visual and media guidance

### Agreed decision
Do not create a standalone main section called “Maps, Figures, and Visuals.”

### Rationale
Visitors look for information by topic and task, not by media type.

### Implementation guidance
- embed maps where geographic understanding is needed
- embed figures where they explain a point
- keep reusable assets in Media Kit or Downloads where appropriate

---

## Tone and editorial guidance

The site should sound:
- credible
- calm
- civic-minded
- evidence-aware
- honest about tradeoffs
- persuasive without hype

Avoid:
- exaggeration
- overclaiming
- dismissive treatment of concerns
- vague calls to action

---

## GitHub Pages implementation guidance

### Platform choice
Use GitHub Pages with Jekyll and Markdown.

### Implementation stance
Start with a lean structure and only add complexity when content volume justifies it.

### Lean MVP structure
- Markdown content pages
- `_config.yml`
- minimal layouts/includes
- custom stylesheet
- no JavaScript unless it is clearly needed

---

## MVP repository structure (agreed lean version)

```text
alto-multimodal-trail/
├─ README.md
├─ Gemfile
├─ _config.yml
├─ index.md
├─ assets/
│  ├─ css/
│  │  └─ site.css
│  ├─ images/
│  └─ docs/
├─ _layouts/
│  ├─ default.html
│  └─ page.html
├─ _includes/
│  ├─ header.html
│  ├─ footer.html
│  └─ breadcrumbs.html
├─ the-case/
│  ├─ index.md
│  ├─ what-is-proposed.md
│  └─ why-it-matters.md
├─ issues-and-solutions/
│  ├─ index.md
│  ├─ concerns.md
│  └─ how-the-trail-helps.md
├─ evidence/
│  ├─ index.md
│  └─ research.md
├─ updates/
│  ├─ index.md
│  └─ timeline.md
├─ get-involved/
│  ├─ index.md
│  └─ take-action.md
├─ faq.md
├─ media-kit.md
├─ contact.md
├─ accessibility.md
└─ privacy.md
```

---

## Page-building priority

### Highest priority pages
1. Home
2. The Case landing page
3. What Is Proposed?
4. Why It Matters
5. Issues & Solutions landing page
6. Concerns
7. How the Trail Helps
8. Evidence landing page
9. Research
10. Updates landing page
11. Timeline
12. Get Involved landing page
13. Take Action
14. FAQ
15. Contact
16. Privacy

### Phase 2 expansion pages
- Benefits
- Examples
- Open Questions
- Case Studies
- Downloads
- Latest
- Events
- Contact Decision-Makers
- Stay Connected
- Media Kit
- Accessibility

---

## Open future documents recommended

The following documents are recommended for source control as the project grows:

- `ImplementationPlan.md` — phased implementation plan for the site
- `ContentPlan.md` — page-by-page copy plan, ownership, and status
- `StyleGuide.md` — voice, terminology, and component-level writing patterns if the site grows in complexity

---

## Change management guidance

When updating this document:
- preserve earlier decisions unless there is a deliberate reason to change them
- record why a major IA or persona decision changed
- keep this document aligned with `ImplementationPlan.md`
- update the sitemap and page priority sections when pages are added or removed

