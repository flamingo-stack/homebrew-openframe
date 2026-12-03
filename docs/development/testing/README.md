# Testing

This repository, `flamingo-stack/homebrew-openframe`, is the Homebrew tap that distributes the OpenFrame client to macOS and Linux users via `brew install`. Unlike the main OpenFrame application repositories (Java backend services, the Rust agent, the frontend), this repository holds **no application source code, package manifest, or test suite** of its own — no `package.json`, no `pom.xml`, no Ruby test harness, and no CI workflow that exercises formula tests were found in the material available for this document.

> **Note:** No `Formula/*.rb` files, `Brewfile`, `Rakefile`, or RSpec/Homebrew test scaffolding were present in the indexed material for this repository at the time this document was generated. The guidance below reflects what a Homebrew tap of this kind is expected to contain and how to validate it, grounded in what the repository graph and code-review configuration actually confirm.

## What This Repository Actually Contains

The repository graph (`get_repo_ecosystem`) records this repository's role as **unknown**, with no published artifact, no upstream dependency pinned by this repository, and no downstream consumer recorded in the graph. Coverage is `partial`, meaning the absence of recorded consumers is not proof that nothing installs from this tap — it only means the graph has no fresh snapshot to confirm it either way.

The only concrete, verifiable files surfaced for this repository are:

- `.github/workflows/code-documentation.yml` — the Flamingo documentation pipeline installed into this repository by the hub. It builds a deterministic code graph and generates documentation; it does not run functional tests against the tap.
- `.github/workflows/flamingo-code-review.yml` — the Flamingo code review workflow, triggered on pull requests, comments, and manual dispatch. It performs AI-assisted review of changes, not test execution.
- `.github/CODEOWNERS` — assigns review ownership of the entire repository (`*`) to `@flamingo-stack/devops-engineers`.

No `codewiki/`, `apps/`, or `clients/` source trees — the kind that hold unit tests, Rust `cargo test` suites, or Python `pytest` suites in sibling OpenFrame repositories — exist in this repository. A Homebrew tap's "code" is the Ruby formula file(s) under a `Formula/` directory, and no such file was found in the material inlined for this document.

## Test Structure And Organization

Because this repository carries no application code, there is no conventional `tests/` or `spec/` directory to document here. For a Homebrew tap repository in general, the structure Homebrew itself expects — and that should be adopted here once formula files are added — looks like this:

```text
homebrew-openframe/
├── Formula/
│   └── openframe.rb       # the installable formula (not yet present in this repo)
└── .github/
    └── workflows/
        ├── code-documentation.yml
        └── flamingo-code-review.yml
```

Homebrew's own tooling (`brew audit`, `brew style`, `brew test`) is what substitutes for a traditional test suite in a tap: it lints the formula's Ruby syntax and metadata, and runs any `test do ... end` block defined inside the formula. Until a `Formula/*.rb` file exists in this repository, none of these commands have anything to check.

```mermaid
flowchart LR
    Dev[Developer Change] --> PR[Pull Request]
    PR --> Review[Flamingo Code Review Workflow]
    PR --> Docs[Flamingo Code Documentation Workflow]
    Review --> Merge[Merge to Main]
    Merge --> Tap[brew tap flamingo-stack/openframe]
    Tap --> Install["brew install openframe (end user)"]
```

## Running Tests

There is no test command defined in this repository's manifests (none was found — no `package.json`, no `pom.xml`, no `Rakefile`). If and when a `Formula/openframe.rb` is added, the standard Homebrew validation commands a contributor would run locally are:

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

These commands are standard Homebrew tooling, not scripts defined in this repository — none of `brew style`, `brew audit`, or `brew test` is wired into a workflow file found here. The only automated checks confirmed to run against pull requests in this repository are the two GitHub Actions workflows under `.github/workflows/`:

- `flamingo-code-review.yml` reviews the diff on pull request events (`opened`, `ready_for_review`, `reopened`, `labeled`, `synchronize`) and on-demand via a `@flamingo-review` comment. It performs an AI-assisted code review, not a test run, and posts findings as a check and PR comment.
- `code-documentation.yml` rebuilds the code graph on pushes to the default branch and, on dispatch from the hub, regenerates this documentation set. It also does not execute functional tests.

Because the repository's CODEOWNERS routes every path (`*`) to `@flamingo-stack/devops-engineers`, any change to a formula file — including a future test block — will require review from that team before merging.

## Writing New Tests

If you are adding or modifying a formula in this repository, the practical way to add test coverage is inside the formula's own `test do` block, which is the mechanism Homebrew provides in place of an external test framework. A minimal pattern looks like:

```ruby
class Openframe < Formula
  desc "OpenFrame client"
  homepage "https://github.com/flamingo-stack/homebrew-openframe"
  url "https://github.com/flamingo-stack/openframe/releases/download/vX.Y.Z/openframe-client.tar.gz"
  sha256 "REPLACE_WITH_ACTUAL_SHA256"

  def install
    bin.install "openframe"
  end

  test do
    system "#{bin}/openframe", "--version"
  end
end
```

> The formula contents above are illustrative only — no such file currently exists in this repository. Replace the `url`, `sha256`, and binary name with the actual release artifact and verify them against the real OpenFrame client release before committing.

Guidelines for any test block added here:

- Keep it fast and hermetic — `brew test` runs in CI-like sandboxes and should not depend on network services beyond what `brew install` already fetched.
- Assert on observable, stable behavior (for example, a `--version` or `--help` exit code), not on internals of the OpenFrame client binary itself — those are tested in the client's own repository, not here.
- Any change to `Formula/*.rb` will go through `flamingo-code-review.yml` automatically on the pull request events it listens for; expect review feedback there in addition to CODEOWNERS sign-off.

For anything beyond formula-level smoke testing — unit tests of the OpenFrame client binary, the backend services, or the frontend — those suites live in their own repositories and are out of scope for this tap. This repository's job is solely to make a working binary installable via `brew install`; end-to-end behavior of the client itself should be exercised where that code lives, not here.

## Coverage Requirements

No coverage tool, coverage threshold, or coverage-reporting workflow was found configured in this repository. There is no `package.json` `test` script, no `pom.xml` Surefire/Jacoco configuration, and no coverage gate declared in either `.github/workflows/code-documentation.yml` or `.github/workflows/flamingo-code-review.yml`.

In practice, the correctness bar for a Homebrew tap is binary, not percentage-based:

- `brew audit --strict` passing (formula metadata, checksum, style conventions).
- `brew install` succeeding against the pinned `url`/`sha256`.
- The formula's `test do` block (if present) exiting successfully.

Flamingo Code Review (`flamingo-code-review.yml`) is the enforced quality gate on pull requests in this repository — it runs the organization's review rule catalog against changes, with CODEOWNERS (`@flamingo-stack/devops-engineers`) required to approve every change. There is no separate numeric coverage requirement enforced here; treat "does `brew install` succeed and does the client it installs actually run" as the de facto bar for any change to the formula.

For broader development setup — cloning the related OpenFrame repositories, running their own test suites, and local environment configuration — refer to the [Development Overview](../README.md), [Environment Setup](../setup/environment.md), and [Local Development](../setup/local-development.md) guides. End users installing the client through this tap should follow [Install OpenFrame Client via Homebrew](../../getting-started/how-to/install-openframe-client-via-homebrew.md).
