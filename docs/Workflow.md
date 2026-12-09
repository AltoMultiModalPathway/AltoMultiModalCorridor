# Website development workflow

This is the recurring workflow for maintaining the Corridor for All website with ChatGPT. The existing Git clone and GitHub are the source of truth. For environment installation or recovery, consult [environment_setup.md](environment_setup.md). See [ChangeLog.md](../ChangeLog.md) at the repository root for development history.

Run all commands in the VS Code PowerShell terminal at the repository root. The current local preview URL is http://127.0.0.1:4000/AltoMultiModalCorridor/. The public site is https://altomultimodalpathway.github.io/AltoMultiModalCorridor/.

## 1. Start a new task (maintainer)

Stop any running Jekyll server with Ctrl+C. Check the repository:

```powershell
git status
```

If the working tree is not clean, stop and review the changes; commit or otherwise preserve intended work before proceeding. Do not discard work to obtain a clean status. If another task is in progress, finish or explicitly preserve it first.

On a clean repository, run these commands in sequence, stopping if any fails:

```powershell
git switch main
git pull --ff-only origin main
git branch -vv
git branch --no-merged main
```

Review any unmerged branches. A clean working tree does not mean the last task was published. If a previously approved task is listed, inspect its commits and complete its merge and publication (step 7) before starting a new task. Do not merge unfinished or abandoned work automatically.

Check the previous approved review branch explicitly, substituting its actual name:

```powershell
$previous = 'work/previous-task'
git log --oneline "main..$previous"
```

No output means no commits on that branch remain outside `main`. If the branch was intentionally deleted, verify the last approved commit using `git log` and the deployment history instead. Then check the baseline and create a review branch:

```powershell
git rev-parse main
git rev-parse origin/main
$branch = 'work/new-task'
git switch -c $branch
git rev-parse HEAD
git status
```

The three commit IDs must match and the working tree must be clean. Replace the example branch name with a unique name describing the new task. If the branch already exists, inspect it or choose another name; do not overwrite it. A branch is local until pushed. Keep a note of its name for publication.

## 2. Export and send the task (maintainer)

```powershell
.\scripts\Export-Repository.ps1
```

Verify the printed base commit matches `git rev-parse HEAD` and the approved baseline. Upload the ZIP named in the script output to ChatGPT, together with the change requirements and any supporting files. The ZIP is in `.exchange/`, which is excluded from Git and Jekyll. Review its contents before sharing. The export captures committed tracked files only and records the full baseline commit in the ZIP comment. Never include passwords, credentials or private stakeholder information; the repository is public.

## 3. Implement and return the change package (assistant)

Freshly extract the supplied snapshot; verify its ZIP integrity, original commit and presence of previously approved changes. Stop on a baseline discrepancy rather than reapplying earlier work. Read README, this workflow and relevant design/content documents. Record the scope and acceptance criteria, preserve unrelated files, URLs, branding, source references and binary assets unless authorized, and append to `ChangeLog.md` without altering previous entries. Distinguish tests performed from tests pending. Report assumptions, blockers and out-of-scope issues.

### Development checklist (assistant)

Apply the following checks for every task, marking each item passed, pending, failed or not applicable with reasons:

- [ ] Confirm the current exported baseline and previously approved changes; read the relevant project documentation and agree the scope.
- [ ] Preserve user-authored wording, captions, credits, image alt text, source links, existing assets and URLs unless changes are explicitly authorized. Layout changes must not rewrite content. Report unsolicited editorial issues separately.
- [ ] For new evidence, retain the original captions and credits from the supplied material. Verify new or changed source URLs for both successful retrieval and direct relevance to the specific claim or exact photograph. Flag unverified or inaccessible sources without inventing replacements. Do not rewrite existing approved sources without authorization.
- [ ] Use HTML anchors inside HTML figure captions; audit affected markup and verify links render as links. Reuse existing responsive layout classes and preserve image aspect ratios.
- [ ] Verify affected internal paths, shared navigation, branding, accessibility, metadata, favicon and CSS cache versioning as applicable. Check rendered desktop and narrow mobile layouts where possible. Distinguish source checks, actual build/browser checks and live HTTP checks; never claim a test passed if it was not performed.
- [ ] Update relevant design/workflow documentation and append to `ChangeLog.md`; preserve earlier entries.
- [ ] Review the exact diff, check whitespace, validate binary assets if changed, test patch application (including Windows checkout line endings) and return the package with any limitations and acceptance commands.
- [ ] After maintainer import and acceptance, confirm the approved commit was merged and pushed, and verify the deployment and live site separately. No publication without maintainer approval.

Return an import ZIP with exactly two files at its root:

- `base-commit.txt`: the full original exported commit ID on one line (not a temporary repository commit ID).
- `changes.patch`: Git-compatible additions, modifications and explicit deletions, including binary changes if needed (`git diff --cached --binary --full-index --no-renames`).

If necessary, initialize a temporary Git repository from the extracted snapshot, commit that baseline, stage the intended changes and generate the patch. Check the patch against a fresh copy of the source, including applicable Windows line-ending behavior. Never include `.git`, generated site files or secrets. Report changed files, verification results and local acceptance instructions. Do not publish or directly overwrite the live clone.

## 4. Check and import (maintainer)

Download the returned ZIP into `.exchange/`. Do not unzip it. If a trusted script is blocked by execution policy, consult `environment_setup.md`; do not weaken machine-wide policy. Set `$package` to its actual filename, replacing the example below. Confirm you are still on the same clean review branch and baseline:

```powershell
git status
git rev-parse HEAD
$package = '.\.exchange\returned-changes.zip'
.\scripts\Import-Repository.ps1 -PackagePath $package -CheckOnly
```

Only when the check reports `Check passed. No changes applied.` run:

```powershell
.\scripts\Import-Repository.ps1 -PackagePath $package
```

Type `YES` to accept the staged changes. The script checks the exact baseline, branch, clean working tree and patch; it does not commit or push. If the check fails, stop. Send the error and `git status` to ChatGPT; do not force the import. If HEAD has changed, export a fresh baseline instead.

## 5. Review and preview (maintainer)

```powershell
git status
git diff --cached --stat
git diff --cached --check
git diff --cached
git diff
bundle exec jekyll serve
```

Review the staged and unstaged changes by opening the website locally at:

```
http://127.0.0.1:4000/AltoMultiModalCorridor/
```

Stop if an unexpected file or whitespace error is reported. Open the local preview URL above (or the URL printed by Jekyll). Review the requested changes, affected internal links, images, documents, navigation, desktop/mobile layout and browser titles. Click repaired links from their source pages and verify the destination; check new source links and photo credits on evidence pages. For a full link audit, check all public page permalinks, shared navigation and breadcrumbs, links, image/download paths, anchors and generated HTML (including the project base URL). Record any tests that cannot be run. Restart Jekyll after `_config.yml` changes. Stop the server with Ctrl+C when finished. Do not publish until the task passes acceptance.

For favicon changes, stop Jekyll and build, then check the generated icon declarations and files:

```powershell
bundle exec jekyll build
Select-String -Path .\_site\index.html -Pattern 'rel="icon"'
Get-Item .\_site\favicon.ico, .\_site\assets\images\favicon.svg
```

Restart `bundle exec jekyll serve` and open both icon URLs under the project base URL. Reload a page (Ctrl+F5 if cached); verify the tab icon and Network responses. An implicit host-root `/favicon.ico` request is different from the explicit project icon URL. Check the server log for failures of the declared icon requests. For responsive figure changes, compare a desktop viewport (e.g. 1024px) and a narrow mobile viewport (e.g. 375px) using Firefox Responsive Design Mode (Ctrl+Shift+M); verify the pictures, original captions, aspect ratios and absence of horizontal overflow.

For changes affecting SEO or CSS, stop Jekyll and run two builds:

```powershell
bundle exec jekyll build
Select-String -Path .\_site\index.html -Pattern 'site\.css\?v=\d+','<title>','name="description"','og:title','og:description','og:image','twitter:card'
Start-Sleep -Seconds 2
bundle exec jekyll build
Select-String -Path .\_site\index.html -Pattern 'site\.css\?v=\d+'
```

Stop if either build fails. Verify metadata on the affected pages, and verify that the stylesheet version changes between builds. Start Jekyll again if needed and verify the versioned CSS request succeeds.

## 6. Refine or approve (maintainer)

If more changes are needed, stop Jekyll. Review the imported changes and commit the current intended work locally on the SAME review branch before exporting again. Do not merge or push. For example:

```powershell
git status
git diff --cached --check
git commit -m "Record first implementation for refinement"
git status
.\scripts\Export-Repository.ps1
```

The working tree must be clean before exporting; explicitly stage any additional intended edits before committing. If all intended edits are already committed, skip the commit. Upload the new ZIP with feedback and repeat steps 3–5. The new package must target the new baseline. Local commits are not publication. If you do not want to keep an import, preserve any valuable work first and discuss how to discard only the intended changes; never force-reset or clean the repository indiscriminately.

## 7. Commit, merge and publish (maintainer)

Only when satisfied and all required acceptance checks pass, stop Jekyll and run:

```powershell
git status
git diff --cached --check
git branch --show-current
```

Confirm the branch and stage any additional approved edits explicitly. Commit staged changes with a descriptive message (skip the commit if all approved changes were already committed):

```powershell
git commit -m "Update evidence and development workflow"
git status
```

With the review branch clean, set `$branch` to its actual name (the example below must match your task). Run each command only if the preceding one succeeded:

```powershell
$branch = 'work/new-task'
$approved = git rev-parse HEAD
git switch main
git pull --ff-only origin main
git merge --ff-only $branch
git status
git rev-parse HEAD
```

If the fast-forward merge fails, stop and reconcile instead of forcing it. Confirm the working tree is clean and HEAD equals `$approved`. If main has moved beyond the reviewed commit, stop and review the resulting baseline rather than publishing unreviewed changes. Then publish:

```powershell
git push origin main
```

Verify the push and the final repository state (a successful local commit is not a deployment):

```powershell
git fetch origin
git rev-parse main
git rev-parse origin/main
git log -1 --oneline
git log --oneline "main..$branch"
git status
```

Both commit IDs must equal `$approved`; the branch log must be empty and `main` must be clean. If not, stop and investigate. Only the maintainer authorizes publication.

## 8. Verify the live site (maintainer)

Check the latest Pages deployment at https://github.com/AltoMultiModalPathway/AltoMultiModalCorridor/actions and confirm it corresponds to the published commit. Visit the public website and review the affected pages, links and assets. Refresh normally first; Ctrl+F5 can help diagnose stale browser content. Use Firefox View Page Source (Ctrl+U) or Network tools to inspect the generated metadata and stylesheet URL if needed. Compare the live CSS version with the previous deployed version, not the local timestamp. Verify social previews separately when relevant; social platforms have their own caches. Report the approved commit ID, successful push, matching deployment and public-site verification separately. Send terminal output to ChatGPT; do not treat a local preview or commit as publication. Leave the local checkout on clean `main` ready for the next task.

## Daily reference

New task: clean main → pull → check previous branch merged and baseline matches origin → new review branch → export → upload.

Returned package: check-only → import → review → Jekyll preview.

Refinement: commit locally on the same review branch → export → upload again.

Approved: commit → switch main → pull → fast-forward merge → push → verify main, origin/main and approved commit match → verify deployment and live site.
