# Contributing to Homebrew Openframe

Thanks for your interest in contributing to `homebrew-openframe`, the Homebrew tap that distributes OpenFrame client tooling to macOS (and compatible platforms where Homebrew is used) via `brew`. This repository holds Homebrew formula/cask definitions, repository metadata (`.github/CODEOWNERS`), and generated automation workflows rather than application source code. Contributing here means proposing small, verifiable changes to those definitions and that metadata.

This document covers the mechanics of contributing. For the full picture of how the repository is organized, start at the [Development Overview](./docs/development/README.md).

---

## Where This Fits

According to the organization's repository graph, this tap currently publishes no artifact that another repository pins, and no repository is recorded as a consumer of it (`get_repo_ecosystem`). That graph's coverage is **partial** — one repository is not currently visible/indexed — so an empty consumer list is not proof that nothing depends on this tap. In practice, a Homebrew tap's real "consumers" are end users and CI machines running `brew install` / `brew tap`, which the code graph does not track.

Because downstream consumption of this tap is only partially indexed, treat every version, URL, or checksum change as externally visible — it is what end users' `brew install` commands resolve, not an internal-only edit. See the [Install OpenFrame Client via Homebrew](./docs/getting-started/how-to/install-openframe-client-via-homebrew.md) guide for the user-facing flow this tap supports, and keep it accurate after a change that affects install behavior.

---

## Setting Up a Development Environment

This repository has no application server, no `package.json`, and no `pom.xml`. "Development" here means editing Ruby formula/cask files under a `Formula/`/`Casks/` directory and exercising them through the `brew` CLI — there is no hot-reload server or traditional debugger.

Full setup and local-verification guidance is linked from the [Development Overview](./docs/development/README.md), which indexes:

- [Architecture](./docs/development/architecture/README.md) — how the tap and its formula(s) are structured, and how a `brew install` request resolves to the packaged client.
- [Testing](./docs/development/testing/README.md) — how changes are validated with Homebrew's own tooling before merge.
- [Security](./docs/development/security/README.md) — security practices specific to this repository.
- [Contributing Guidelines](./docs/development/contributing/guidelines.md) — the detailed process and conventions this document summarizes.

If you are new to the broader OpenFrame project, read [Introduction](./docs/getting-started/introduction.md) and [Prerequisites](./docs/getting-started/prerequisites.md) first, then [Quick Start](./docs/getting-started/quick-start.md) and [First Steps](./docs/getting-started/first-steps.md) to get oriented before making changes here.

To clone the repository:

```bash
git clone https://github.com/flamingo-stack/homebrew-openframe.git
cd homebrew-openframe
```

---

## Development Workflow

### Branch naming

Use a short, descriptive, hyphenated branch name that signals the type of change and its subject:

```text
fix/update-openframe-client-sha256
feat/add-openframe-agent-cask
chore/bump-formula-version
docs/update-install-instructions
```

Avoid prefixes reserved for this repository's own automation:

| Prefix | Reserved for |
|---|---|
| `setup/` | The hub's own setup workflow runs |
| `code-documentation/` | Automated documentation pull requests (see `DOCS_BRANCH_PREFIX` in `.github/workflows/code-documentation.yml`) |
| `ai-fix/` | Automated fix branches produced by the code-review pipeline |

### Commits

Keep commit messages short, imperative, and scoped to a single logical change:

```text
<type>: <short summary, imperative mood, no trailing period>

<optional body: why the change was made, not just what changed>
```

Recommended `<type>` prefixes, matching the branch-naming scheme:

| Type | Use for |
|------|---------|
| `feat` | A new formula, cask, or install capability |
| `fix` | A broken URL, checksum, or install step |
| `chore` | Version bumps, dependency housekeeping |
| `docs` | Documentation-only changes |
| `refactor` | Restructuring a formula/cask without changing its behavior |

Example:

```text
fix: correct sha256 for openframe-client 1.4.2

The upstream release artifact was re-signed after publish; the
previous checksum no longer matches and broke `brew install`.
```

A multi-repository change set can reference a dependency on another repository's pull request with a `Depends-On:` trailer in the **pull request description** — this is read by the hub's change-set tracking via the `pull_request` triggers in `.github/workflows/code-documentation.yml`, not by the commit message itself.

### Pull requests

1. **Branch**, following the naming convention above, and make your change.
2. **Open a pull request** against `main` at [flamingo-stack/homebrew-openframe/pulls](https://github.com/flamingo-stack/homebrew-openframe/pulls).
3. **Automated checks run on the PR.** Two workflows are installed in this repository:
   - `🦩 Flamingo Code Documentation` (`.github/workflows/code-documentation.yml`) rebuilds the deterministic code graph on pushes to the default branch and participates in multi-repository change-set tracking on pull request events. It does not run the full documentation pipeline on every PR — only on an explicit `code-documentation` dispatch.
   - `🦩 Flamingo Code Review` (`.github/workflows/flamingo-code-review.yml`) reviews pull requests on `opened`, `ready_for_review`, `reopened`, `labeled`, and `synchronize` events, and can also be invoked on demand.
4. **Request or trigger a review** if it did not start automatically. This repository's review pipeline runs on an "invite" basis rather than reviewing every commit automatically:
   - Check the box in the bot's invitation comment to start the first review, or
   - Comment `@flamingo-review` on the pull request to ask for a pass (`@flamingo-review full` forces a full-diff re-review instead of an incremental one), or
   - Apply the `flamingo-review` label for an on-demand pass (it is consumed automatically once the review starts, so it can be re-applied for another pass), or
   - Apply `flamingo-review-always` for a larger or riskier branch that should be reviewed on every subsequent push.
5. **Address review feedback** and push additional commits. Avoid force-pushing over a review in progress without noting it in a PR comment, since the reviewer's incremental-diff tracking is anchored to the previously reviewed head.
6. **Wait for CODEOWNERS approval.** `.github/CODEOWNERS` assigns the whole repository (`*`) to `@flamingo-stack/devops-engineers`, using last-match-wins pattern order. At least one approval from that team is required before merge, regardless of other reviews.
7. **Merge** according to the repository's branch protection settings once checks are green and required approvals are in place.

Pull requests from forks are handled with reduced trust: the code-graph job excludes forked heads whose branch starts with `ai-fix/`, `setup/`, or `code-documentation/`, and the code-review workflow's comment-triggered lane resolves fork status via the API before checking anything out. Some automation steps (and their write-scoped tokens) will not run against fork-authored code.

---

## Code Style and Conventions

Homebrew taps are plain Ruby. Keep contributions consistent with the conventions Homebrew itself enforces and expects:

- **Formula/cask structure.** Follow the standard Homebrew DSL layout: class declaration, `desc`, `homepage`, `url`, `sha256`/`version`, and an `install` (formula) or `app`/`pkg` stanza (cask). Do not hand-roll alternative patterns — `brew audit` and `brew style` validate against the conventional shape.
- **One tool, one file.** Each formula or cask lives in its own file under the tap's `Formula/` or `Casks/` directory, named after the package it installs.
- **Pin and verify checksums.** Any URL pointing at a release artifact must carry its matching `sha256` (or Homebrew's declared `no_check` exception — see below). Never leave a checksum stale after bumping a version or URL.
- **Exception rule inherited from the wider OpenFrame organization:** when a maintained-app external-ref transform overrides the installer URL to point somewhere other than the Homebrew-derived source, the corresponding checksum field must be updated to `no_check` in the same change. Do not change an install URL without also updating the checksum behavior that goes with it.
- **Keep formulas minimal.** Avoid adding dependencies, patches, or install-time logic beyond what the upstream package actually requires.
- **No secrets, no credentials.** Never commit API keys, tokens, or environment-specific paths into a formula, cask, or any script in this repository.
- **Shell snippets** in documentation or scripts must be POSIX-compatible `bash` unless there is a specific reason to require another shell, and should fail loudly (non-zero exit) rather than silently continuing on error.
- **Never hand-edit a generated workflow file.** `.github/workflows/code-documentation.yml` and `.github/workflows/flamingo-code-review.yml` are generated and installed by the Flamingo hub's setup workflow. A change to either belongs in the hub's templates, not as a direct edit here.

More detail, including the full review checklist, is in the [Contributing Guidelines](./docs/development/contributing/guidelines.md).

---

## Running and Writing Tests

This repository has no `tests/`/`spec/` directory, no `package.json`, no `pom.xml`, and no Ruby test harness or CI workflow that exercises formula tests — a Homebrew tap's "code" is the Ruby formula/cask file(s), and Homebrew's own tooling substitutes for a traditional test suite. See [Testing](./docs/development/testing/README.md) for full detail. In summary, once a `Formula/*.rb` (or cask) file exists for a given change, the standard local checks are:

```bash
# Validate Ruby syntax and Homebrew style conventions
brew style Formula/openframe.rb

# Run Homebrew's structural and metadata audit
brew audit --strict Formula/openframe.rb

# Install from the local formula and verify it resolves
brew install --build-from-source Formula/openframe.rb

# Execute the formula's own `test do` block, if defined
brew test openframe
```

These are standard Homebrew commands, not scripts defined in this repository's workflows. If you are adding or modifying a formula, add test coverage inside the formula's own `test do` block — the mechanism Homebrew provides in place of an external test framework. Keep any such test fast and hermetic (for example, asserting on a `--version`/`--help` exit code), and do not depend on network services beyond what `brew install` already fetched.

There is no coverage tool or threshold configured for this repository. The practical bar for a change is: `brew audit --strict` passes, `brew install` succeeds against the pinned `url`/`sha256`, and the formula's `test do` block (if present) exits successfully. The `🦩 Flamingo Code Review` workflow is the enforced quality gate on pull requests — it runs the organization's review rule catalog against changes, with CODEOWNERS approval from `@flamingo-stack/devops-engineers` required on every change — but it does not replace running `brew style` / `brew audit` / a real install yourself.

---

## Reporting Security Issues

Do not open a public GitHub issue, pull request, or discussion for a security problem. Follow the process in [SECURITY.md](./SECURITY.md): report to **security@flamingo.run**, including the repository/version, what the issue is, and reproduction steps. That document also covers response timelines, coordinated disclosure, authorization for good-faith research, and scope.

For security considerations specific to this tap — checksums, install URLs, and anything else flagged by the review pipeline — see [Security](./docs/development/security/README.md) in the development docs.

---

## Where to Find More Documentation

- [docs/README.md](./docs/README.md) — the top-level documentation index for this repository.
- [Development Overview](./docs/development/README.md) — architecture, testing, security, and contributing guides for this tap.
- [Contributing Guidelines](./docs/development/contributing/guidelines.md) — the detailed version of this document, including the full PR review checklist.
- [Getting Started: Introduction](./docs/getting-started/introduction.md), [Prerequisites](./docs/getting-started/prerequisites.md), [Quick Start](./docs/getting-started/quick-start.md), [First Steps](./docs/getting-started/first-steps.md) — background on the broader OpenFrame project.
- [Install OpenFrame Client via Homebrew](./docs/getting-started/how-to/install-openframe-client-via-homebrew.md) — the end-user install flow this tap supports; keep it accurate when your change affects it.

If you run into a bug in the tap itself (not in the OpenFrame client it installs), file it at [flamingo-stack/homebrew-openframe/issues](https://github.com/flamingo-stack/homebrew-openframe/issues). Open pull requests at [flamingo-stack/homebrew-openframe/pulls](https://github.com/flamingo-stack/homebrew-openframe/pulls).
