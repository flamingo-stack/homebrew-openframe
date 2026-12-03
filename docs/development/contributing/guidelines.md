
# Contributing Guidelines

This document describes how to propose, format, and submit changes to the `homebrew-openframe` tap — the Homebrew formula/cask repository that lets users install OpenFrame client tooling with `brew`. It also documents the workflows that validate and review every change before it reaches `main`.

> This repository is a Homebrew tap. It does not publish a library artifact and does not declare consumers in the organization's code graph (see `get_repo_ecosystem`: coverage is `partial`, and no repository is currently recorded as depending on this one). Its sole function is to serve `brew install`/`brew tap` requests from end users and CI machines, so changes here are judged by whether `brew` can still resolve and install the tap cleanly — not by downstream library consumers.

## Before You Start

- Read `../README.md` and `../architecture/README.md` under `docs/development/` for how this repository fits the broader OpenFrame OSS Tenant project.
- Review `../setup/environment.md` and `../setup/local-development.md` if your change touches how the tap is exercised locally.
- If your change affects how end users install the OpenFrame client, check `../../getting-started/how-to/install-openframe-client-via-homebrew.md` for the existing documented flow, and keep that document accurate after your change merges.
- Every repository in the OpenFrame organization carries the same CODEOWNERS policy. In this repository, `.github/CODEOWNERS` assigns `@flamingo-stack/devops-engineers` as the owner for the entire tree (`*`), using last-match-wins pattern order. Any pull request will require their review/approval before merge.

## Code Style And Conventions

Homebrew taps are plain Ruby. Keep contributions consistent with the conventions Homebrew itself enforces and expects:

- **Formula/Cask structure.** Follow the standard Homebrew DSL layout: class declaration, `desc`, `homepage`, `url`, `sha256`/`version`, and an `install` (formula) or `app`/`pkg` stanza (cask). Do not hand-roll alternative patterns — `brew audit` and `brew style` validate against the conventional shape.
- **One tool, one file.** Each formula or cask lives in its own file under the tap's `Formula/` or `Casks/` directory, named after the package it installs, matching Homebrew's resolution rules.
- **Pin and verify checksums.** Any URL pointing at a release artifact must carry its matching `sha256` (or Homebrew's declared "no_check" exception, see below). Never leave a checksum stale after bumping a version or URL — a mismatched `sha256` breaks installation for every user.

> **Exception rule inherited from the wider OpenFrame organization:** when a maintained-app external-ref transform overrides the installer URL to point somewhere other than the Homebrew-derived source, the corresponding checksum field must be updated to `no_check` in the same change. Do not change an install URL without also updating the checksum behavior that goes with it — a stale checksum against a new binary will fail installation for every consumer.

- **Keep formulas minimal.** Avoid adding dependencies, patches, or install-time logic beyond what the upstream package actually requires. Minimal formulas are easier to audit and faster to review.
- **No secrets, no credentials.** Never commit API keys, tokens, or environment-specific paths into a formula, cask, or any script in this repository.
- **Shell snippets in documentation or scripts** must be POSIX-compatible `bash` unless there is a specific reason to require another shell, and should fail loudly (non-zero exit) rather than silently continuing on error.

## Branch Naming And PR Process

### Branch naming

Use a short, descriptive, hyphenated branch name that signals the type of change and its subject, for example:

```text
fix/update-openframe-client-sha256
feat/add-openframe-agent-cask
chore/bump-formula-version
docs/update-install-instructions
```

Avoid branch names that collide with the automation-reserved prefixes used by this repository's own tooling. The following prefixes are treated specially by the installed workflows and should not be used for manual feature branches:

- `setup/` — reserved for the hub's own setup workflow runs.
- `code-documentation/` — reserved for automated documentation pull requests (see `DOCS_BRANCH_PREFIX` in `.github/workflows/code-documentation.yml`).
- `ai-fix/` — reserved for automated fix branches produced by the code-review pipeline.

### Pull request process

1. **Fork or branch**, make your change on a branch following the naming convention above.
2. **Open a pull request** against `main` at `https://github.com/flamingo-stack/homebrew-openframe/pulls`.
3. **Automated checks run automatically.** Two workflows are installed in this repository and act on pull requests:
   - `🦩 Flamingo Code Documentation` (`.github/workflows/code-documentation.yml`) rebuilds the deterministic code graph on pushes to the default branch and participates in multi-repository change-set tracking on pull request events. It does not run the full documentation pipeline on every PR — only on an explicit `code-documentation` dispatch.
   - `🦩 Flamingo Code Review` (`.github/workflows/flamingo-code-review.yml`) reviews pull requests on `opened`, `ready_for_review`, `reopened`, `labeled`, and `synchronize` events, and can be invoked on demand.
4. **Request or trigger a review** if it was not run automatically. Because this repository's review pipeline runs on an "invite" basis rather than automatically reviewing every commit, you may need to:
   - Check the box in the bot's invitation comment to start the first review, or
   - Comment `@flamingo-review` on the pull request to ask for a pass (add `full` — i.e. `@flamingo-review full` — to force a full-diff re-review instead of an incremental one), or
   - Apply the `flamingo-review` label from the sidebar for an on-demand pass (the label is consumed automatically once the review starts, so it can be re-applied for another pass).
   - Apply `flamingo-review-always` if the branch is a larger or riskier change that should be reviewed on every subsequent push.
5. **Address review feedback** and push additional commits. Do not force-push over a review in progress without noting it in a PR comment, since the reviewer's incremental-diff tracking is anchored to the previously reviewed head.
6. **Wait for CODEOWNERS approval.** Because `.github/CODEOWNERS` assigns the whole repository to `@flamingo-stack/devops-engineers`, at least one approval from that team is required before merge, regardless of other reviews.
7. **Squash or merge** according to the repository's branch protection settings once checks are green and required approvals are in place.

> Pull requests from forks are handled with reduced trust by the installed workflows: for example, the code-graph job explicitly excludes forked heads whose branch starts with `ai-fix/`, `setup/`, or `code-documentation/`, and the code-review workflow's comment-triggered lane resolves fork status via the API before checking anything out. Keep this in mind if you are contributing from a fork — some automation steps (and their write-scoped tokens) will not run against fork-authored code.

## Commit Message Format

Keep commit messages short, imperative, and scoped to a single logical change:

```text
<type>: <short summary, imperative mood, no trailing period>

<optional body: why the change was made, not just what changed>
```

Recommended `<type>` prefixes, consistent with the branch-naming scheme above:

| Type | Use for |
|------|---------|
| `feat` | A new formula, cask, or install capability |
| `fix` | A broken URL, checksum, or install step |
| `chore` | Version bumps, dependency housekeeping |
| `docs` | Documentation-only changes |
| `refactor` | Restructuring a formula/cask without changing its behavior |

Examples:

```text
fix: correct sha256 for openframe-client 1.4.2

The upstream release artifact was re-signed after publish; the
previous checksum no longer matches and broke `brew install`.
```

```text
chore: bump openframe-client formula to v1.5.0
```

A multi-repository change set can reference a dependency on another repository's pull request with a `Depends-On:` trailer in the PR description — this is read by the hub's change-set tracking (see the `pull_request` trigger comments in `.github/workflows/code-documentation.yml`), not by the commit message itself, so keep that trailer in the PR description rather than inline in a commit.

## Review Checklist

Before requesting review, verify:

- [ ] The formula/cask file follows the standard Homebrew DSL shape (`desc`, `homepage`, `url`, `sha256`/`version`, install stanza).
- [ ] Every `url` pointing at a binary artifact has a matching, freshly-verified `sha256` — or, if the URL was deliberately overridden away from the Homebrew-derived source, the checksum field was updated to `no_check` in the same change rather than left stale.
- [ ] No credentials, tokens, or machine-specific paths were introduced anywhere in the diff.
- [ ] The branch name follows the `type/short-description` convention and does not collide with the reserved automation prefixes (`setup/`, `code-documentation/`, `ai-fix/`).
- [ ] The commit message(s) follow the `type: summary` format and explain *why*, not just *what*, when the change is non-trivial.
- [ ] If the change affects the documented install flow, `../../getting-started/how-to/install-openframe-client-via-homebrew.md` was checked for accuracy and updated if needed.
- [ ] The pull request has been reviewed by (or a review explicitly requested of) `@flamingo-stack/devops-engineers`, since CODEOWNERS covers the entire repository.
- [ ] Any automated review findings from `🦩 Flamingo Code Review` have been addressed or consciously dismissed with a comment explaining why.
- [ ] If you expect the change to trigger a documentation rebuild, you understand that the documentation pipeline (`🦩 Flamingo Code Documentation`) only runs its full stages on an explicit dispatch, not on every push — do not assume docs will regenerate automatically from an ordinary commit.

## Getting Help

If you are new to this repository, start with `../../getting-started/introduction.md` and `../../getting-started/prerequisites.md` for background on the broader OpenFrame project, then `../../getting-started/quick-start.md` and `../../getting-started/first-steps.md` to get oriented before making changes here. For local verification workflows, see `../setup/local-development.md`. For security-sensitive changes (for example, anything touching checksums or install URLs), also read `../security/README.md`. For testing expectations across the OpenFrame organization, see `../testing/README.md`.
