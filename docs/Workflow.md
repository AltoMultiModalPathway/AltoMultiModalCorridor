# Workflow

## Current workflow — collaborating with ChatGPT (November 2026)

This is the authoritative workflow for source exchange and publication. GitHub and the local Git clone remain the source of truth. ChatGPT works on snapshots; the maintainer reviews, commits and publishes. Do not supply passwords, tokens, private stakeholder information or other secrets in a source archive. This repository is public.

### One-time setup

1. Open the existing **Git clone** in VS Code (File > Open Folder). Do not use the unzipped GitHub download as a replacement for the clone; it has no `.git` history. If there is no clone, use `git clone https://github.com/AltoMultiModalPathway/AltoMultiModalCorridor.git` in a suitable parent directory.
2. In a PowerShell terminal at the repository root run `git status`, `git remote -v`, `git branch --show-current` and `git rev-parse HEAD`. Preserve any local work before changing branches or pulling. On a clean `main`, run `git pull --ff-only origin main`.
3. Install the initial collaboration files using the supplied bootstrap patch on a new review branch. The supplied snapshot's original base is `2cdf1169d9df046f0424bc6197b6aef620b240fc`. If HEAD differs, request a fresh bootstrap patch instead of forcing it. Save `Alto-workflow-bootstrap.patch` in Downloads. From the repository root, after verifying the clean matching base, run `git switch -c work/workflow-setup`, then `git apply --index --check -- "$HOME/Downloads/Alto-workflow-bootstrap.patch"`. Only if that succeeds, run `git apply --index -- "$HOME/Downloads/Alto-workflow-bootstrap.patch"`. Review `git diff --cached` and preview Jekyll before committing. If the setup branch already exists, inspect it and choose a fresh branch instead of overwriting it. Once reviewed and tested, commit and merge the setup using the publication procedure below (substitute `work/workflow-setup` for `work/branding`).
4. Check the existing environment with `ruby -v`, `gem -v`, `bundle -v`, and `git --version`. Follow [environment_setup.md](environment_setup.md) if something is missing. Run `bundle check`; if dependencies are missing, use `bundle install` and review any resulting lockfile changes separately.
5. Confirm the scripts exist and the repository is clean after committing the setup. Use Windows PowerShell 5.1 or PowerShell 7. No additional ZIP utility is required. If local execution policy blocks a trusted, reviewed script, use a process-scoped invocation such as `powershell.exe -NoProfile -ExecutionPolicy RemoteSigned -File .\scripts\Export-Repository.ps1`; do not change machine-wide policy. If organizational policy still blocks it, stop and investigate.

### Repeat for each task

**1. Prepare a baseline.** Start on a clean `main`, pull fast-forward only, and create a named review branch (example: `git switch -c work/branding`). A branch is local until pushed. Commit or otherwise preserve existing edits before export; do not discard work just to get a clean status.

**2. Export the source.** From the root in PowerShell:

```powershell
.\scripts\Export-Repository.ps1
```

The script writes a timestamped ZIP in `.exchange/` and prints its full path and base commit. It uses `git archive HEAD`, which captures committed tracked source and assets, not the `.git` directory, ignored build output or uncommitted edits. The ZIP comment records the full base commit; the filename includes its short form. The assistant should read and preserve that base. If the archive lacks the comment, provide `git rev-parse HEAD` separately. Review the archive before uploading. `.exchange/` is ignored by Git and excluded from Jekyll.

**3. Send a task.** Upload the ZIP and describe the requested changes and acceptance criteria. The assistant must freshly extract it, read README, this workflow and the relevant design/content docs, and stay within scope. Keep all unrelated files byte-identical when possible; preserve filenames, URLs, existing source references and binary assets unless authorized. Append to `ChangeLog.md` (never clobber). Do not claim tests were run unless they actually were. State any deviations, assumptions or remaining tests.

**4. Receive a change package.** The assistant returns a ZIP containing exactly these two root files:

- `base-commit.txt`: the original exported full Git commit ID, one line.
- `changes.patch`: a Git-compatible patch including additions, modifications and explicit deletions, with binary changes encoded if necessary (`git diff --cached --binary --full-index --no-renames`).

To generate the patch without access to the real Git history, the assistant may initialize a temporary Git repository from the extracted snapshot, commit the baseline locally, make edits, stage all intended changes and generate the diff against that temporary baseline. Do not substitute the temporary commit ID for the actual exported base. Test the patch against a fresh copy of the input snapshot. A complete modified source ZIP may also be supplied for inspection, but must not be blindly copied over the live clone. Never include `.git`, generated files or secrets. The delivery should list changed files and tests.

**5. Check and import.** Save the returned change-package ZIP into `.exchange/` (or another local directory). On the same clean review branch and base commit, run:

```powershell
.\scripts\Import-Repository.ps1 -PackagePath '.\.exchange\returned-changes.zip' -CheckOnly
.\scripts\Import-Repository.ps1 -PackagePath '.\.exchange\returned-changes.zip'
```

Replace `returned-changes.zip` with the actual name. The script checks the package structure, branch, clean working tree, exact base commit and `git apply --index --check`. It shows a change summary and requires typing `YES` before applying and staging. It does not automatically commit or push, does not extract the archive into the repository, and uses Git's default path safety checks. If the base differs or any check fails, stop, inspect `git status`, and request a new package from a fresh export. Do not use force flags. Review returned code before running it.

**6. Review and preview.** Run:

```powershell
git status
git diff --cached --stat
git diff --cached
bundle exec jekyll serve
```

Open http://127.0.0.1:4000/AltoMultiModalCorridor/ (or the URL Jekyll prints). Check desktop/mobile, navigation, breadcrumbs, images and affected content. Restart Jekyll after `_config.yml` changes. Stop with Ctrl+C. Review any unstaged changes as well (`git diff`). Do not publish if checks fail. To abandon an import, first preserve any subsequent work you want to keep; only then, if you intend to discard ALL staged and tracked working-tree edits on this review branch, run `git restore --source=HEAD --staged --worktree -- .` from the root. It does not remove unrelated untracked files; inspect those separately. No forced resets or cleans.

**6a. Verify stylesheet versioning and SEO when affected.** Stop any running Jekyll server before the following two full builds. Run in PowerShell at the repository root:

```powershell
bundle exec jekyll build
Select-String -Path .\_site\index.html -Pattern 'site\.css\?v=\d+','<title>','name="description"','og:title','og:description','og:image','twitter:card'
Start-Sleep -Seconds 2
bundle exec jekyll build
Select-String -Path .\_site\index.html -Pattern 'site\.css\?v=\d+'
```

Stop if either build fails. Compare the numeric version values (they should differ across the two builds); check the new title and descriptions include the intended terminology. Inspect an interior page too. Start Jekyll again, open the website, and confirm the versioned CSS request succeeds and the layout is unchanged. After deployment, use Firefox View Page Source (Ctrl+U) or Network tools to inspect the current HTML and stylesheet request; compare the live version to the previous deployed version, not to the local build timestamp. Check social previews with the platform's preview/refresh tools as needed. Browser cache versioning does not refresh a social platform's own cached preview.

**7. Commit and publish.** When satisfied, stage any additional approved edits explicitly and commit with a descriptive message. On clean `main`, pull latest changes, merge the review branch (fast-forward only; if it fails, stop and reconcile rather than force), and push `main`. Example:

```powershell
git commit -m "Update website branding"
git switch main
git pull --ff-only origin main
git merge --ff-only work/branding
git push origin main
```

Verify GitHub Pages deployment in GitHub and visit the public website. The maintainer alone decides when to publish. If deployment is configured differently, follow the actual repository settings. Keep the URL and repository name unchanged unless a separate migration is approved.

### Acceptance test for the new workflow

On a clean review branch after committing the bootstrap files: export a ZIP, verify that it contains source and assets but not `.git`, `.exchange`, or `_site`; ask the assistant for a harmless documentation-only test patch against that base; run `-CheckOnly` and verify no change; import, inspect the staged diff, then commit or deliberately discard the test. Try re-importing with staged changes (must refuse) and with a different base (must refuse). Finally preview Jekyll. Windows execution and these round-trip checks must be confirmed by the maintainer before treating the workflow as operational.

---

## Historical guidance — original MVP implementation

The following is the original workflow retained for reference. Its immediate next steps refer to the initial website build, not current outstanding work.

## Immediate next steps

### 1. Open the local site in your browser

After `bundle exec jekyll serve`, Jekyll usually prints a local URL in the terminal, typically:

```text
http://127.0.0.1:4000/
```

Open that and click through the main pages:

- Home
- The Case
- Issues & Solutions
- Evidence
- Updates
- Get Involved
- FAQ
- Contact
- Privacy

What you are checking right now is:

- header renders
- footer renders
- navigation links work
- breadcrumbs appear on interior pages
- no broken layouts
- no missing assets/CSS

### 2. Fix any obvious skeleton issues first

Before writing a lot of content, confirm:

- nav labels are correct
- URLs are correct
- page titles look right
- Markdown content is rendering properly
- spacing/typography is acceptable for a first pass

If anything is broken, fix the shell now while the site is still small.

## After the skeleton is verified

### 3. Start implementing the MVP content in the agreed order

Use the build order from `ContentPlan.md` and `ImplementationPlan.md`.

Go in this sequence:

1. `index.md`
2. `the-case/index.md`
3. `the-case/what-is-proposed.md`
4. `the-case/why-it-matters.md`
5. `issues-and-solutions/index.md`
6. `issues-and-solutions/concerns.md`
7. `issues-and-solutions/how-the-trail-helps.md`
8. `evidence/index.md`
9. `evidence/research.md`
10. `updates/index.md`
11. `updates/timeline.md`
12. `get-involved/index.md`
13. `get-involved/take-action.md`
14. `faq.md`
15. `contact.md`
16. `privacy.md`

That gives you a usable MVP without waiting for every page to be perfect.

## Recommended working pattern in VS Code

For each page:

### A. Open the corresponding entry in `ContentPlan.md`

Use that as the brief:

- purpose
- primary persona
- key messages
- required content blocks
- CTA
- dependencies

### B. Draft the page in Markdown

Start with:

- page title
- short summary/standfirst
- 3–5 major sections
- CTA at the bottom

### C. Refresh browser and inspect

Look for:

- scanability
- heading structure
- link clarity
- whether the page actually serves its persona

### D. Commit page-by-page or section-by-section

That will keep source control clean.

## What I would do first

Start with these three pages before anything else:

1. **Home**  
   Because it sets the tone and validates the overall IA.

2. **What Is Proposed?**  
   Because that is the core explanatory page and will reduce ambiguity everywhere else.

3. **Why It Matters**  
   Because it begins to make the case and will likely feed copy into several other pages.

## Practical checkpoint after that first trio

Once those three pages are drafted, review:

- Does the proposition feel clear?
- Does the tone feel credible rather than over-advocacy-heavy?
- Is the navigation still the right shape?
- Are you happy with the visual hierarchy?

That is your first meaningful design/content milestone.

## Suggested source-control approach

At this stage, make commits like:

- `Initialize Jekyll site skeleton`
- `Draft homepage MVP content`
- `Draft The Case landing page`
- `Draft What Is Proposed page`
- `Draft Why It Matters page`

That will make rollback and review much easier.

## My recommendation for your very next action

Open `index.md` and start drafting the homepage using the content brief from `ContentPlan.md`.

A good practical sequence is:

1. draft homepage headline + subhead
2. add the homepage section headings
3. fill each section with placeholder or first-pass copy
4. preview in browser
5. refine structure before polishing wording
