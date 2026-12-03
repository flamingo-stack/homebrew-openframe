# Development

## Overview

This section of the documentation collects everything related to working on the `homebrew-openframe` repository as a developer or contributor: how the repository is organized, how to validate changes, how security is handled, and how to contribute changes back.

`homebrew-openframe` is the Homebrew tap that distributes the OpenFrame client CLI for macOS (and compatible platforms where Homebrew is used). Its primary consumer-facing purpose is covered in the [Install OpenFrame Client via Homebrew](../getting-started/how-to/install-openframe-client-via-homebrew.md) guide; the pages linked from here instead cover the engineering side of maintaining that tap: formula structure, release/testing practices, and contribution rules.

> **Note**
> According to the organization's dependency graph, this repository currently publishes no package artifact that other repositories pin as a dependency, and no other repository is recorded as consuming it directly through the code graph. Coverage of that graph is partial, so this should be read as "nothing observed," not as proof that nothing depends on it — Homebrew taps are consumed by end users running `brew install`/`brew tap`, which is outside what the code graph tracks.

## Who This Section Is For

- **Contributors** who want to propose a change to the Homebrew formula, scripts, or supporting files.
- **Maintainers** who review and merge changes, and who need to understand the testing and security expectations in force for this tap.
- **New developers** who have already completed the [Quick Start](../getting-started/quick-start.md) and [First Steps](../getting-started/first-steps.md) guides and now want to go deeper into how the project itself is built and verified.

If you have not yet set up the repository locally or installed the CLI, start with [Prerequisites](../getting-started/prerequisites.md) and [Introduction](../getting-started/introduction.md) before returning here.

## What's in This Section

| Document | What It Covers |
|---|---|
| [Architecture](./architecture/README.md) | How the tap and its formula(s) are structured, and how the pieces fit together. |
| [Testing](./testing/README.md) | How changes to the formula and supporting scripts are validated before merge. |
| [Security](./security/README.md) | Security practices and considerations specific to this repository. |
| [Contributing Guidelines](./contributing/guidelines.md) | The process and conventions for submitting changes. |

## Quick Navigation

Use this guide to jump directly to what you need:

- **I want to understand how the tap is put together** → [Architecture](./architecture/README.md)
- **I want to verify my change works before opening a pull request** → [Testing](./testing/README.md)
- **I want to know about security practices for this repository** → [Security](./security/README.md)
- **I'm ready to submit a change** → [Contributing Guidelines](./contributing/guidelines.md)
- **I haven't installed the client yet and just want to use it** → [Install OpenFrame Client via Homebrew](../getting-started/how-to/install-openframe-client-via-homebrew.md)
- **I'm brand new to the project** → [Introduction](../getting-started/introduction.md), then [Prerequisites](../getting-started/prerequisites.md), then [Quick Start](../getting-started/quick-start.md)

## Typical Development Workflow

```mermaid
flowchart LR
    A["Read Introduction and Prerequisites"] --> B["Fork and Clone the Repository"]
    B --> C["Review Architecture"]
    C --> D["Make a Change to the Formula or Scripts"]
    D --> E["Run Tests Locally"]
    E --> F{"Tests Pass?"}
    F -->|No| D
    F -->|Yes| G["Follow Contributing Guidelines"]
    G --> H["Open Pull Request"]
```

To clone the repository for development:

```bash
git clone https://github.com/flamingo-stack/homebrew-openframe.git
cd homebrew-openframe
```

For the day-to-day contribution process — branching, commit conventions, and review expectations — see the [Contributing Guidelines](./contributing/guidelines.md). Issues and proposed changes are tracked at [github.com/flamingo-stack/homebrew-openframe/issues](https://github.com/flamingo-stack/homebrew-openframe/issues) and [github.com/flamingo-stack/homebrew-openframe/pulls](https://github.com/flamingo-stack/homebrew-openframe/pulls).

## How This Fits the Wider OpenFrame Project

`homebrew-openframe` is a distribution-focused repository: it packages and ships the OpenFrame client so that end users can install it with Homebrew rather than building it from source. If you are looking for details on the OpenFrame client itself rather than its packaging, those details live outside this repository. Within this repository, the [Architecture](./architecture/README.md) document is the best starting point for understanding how the tap's own files are organized and how a `brew install` request resolves to the packaged client.
