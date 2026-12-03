# Homebrew Openframe

Homebrew Openframe (`flamingo-stack/homebrew-openframe`) is the **Homebrew tap** for OpenFrame — the repository that lets macOS (and Linux-with-Homebrew) users install the OpenFrame client with a single `brew` command instead of building it from source. A Homebrew tap is a small repository of package "formulas" that tells the `brew` command where to fetch a piece of software, how to verify it, and how to install it on a user's machine.

OpenFrame itself integrates several upstream open-source projects — Fleet, MeshCentral and Osquery — alongside code contributed by Flamingo AI. This tap focuses narrowly on **distribution**: packaging and delivering the OpenFrame client through the Homebrew package manager that developers and IT operators already use every day. It carries no application backend, frontend, or runtime service of its own — it is a leaf in the Flamingo ecosystem, consumed directly by end users through the `brew` command rather than by other repositories.

## Features

- **One-command install** — Homebrew handles downloading, verifying, and placing the OpenFrame client on the `$PATH`, removing the need to clone the main OpenFrame repository or manage build toolchains locally.
- **Familiar tooling** — anyone already using Homebrew for macOS or Linux package management can adopt OpenFrame with the same workflow they use for every other CLI tool.
- **Versioned, repeatable installs** — Homebrew formulas pin specific versions and checksums, so installs are reproducible across machines.
- **Easy upgrades and removal** — standard `brew upgrade` and `brew uninstall` commands apply, so lifecycle management follows Homebrew's conventions rather than a bespoke installer.
- **Low footprint** — this repository contains only the tap/formula definitions needed for distribution.

## Quick Start

If you already have Homebrew installed, this is the entire setup:

```bash
# 1. Add the OpenFrame tap to your local Homebrew installation
brew tap flamingo-stack/openframe

# 2. Install the OpenFrame client formula from the tap
brew install openframe

# 3. Confirm the binary is on your PATH
openframe --version
```

If you do not have Homebrew yet, install it first from [brew.sh](https://brew.sh) before running the commands above — Homebrew itself is a prerequisite of this tap, not something this repository installs for you.

### Prerequisites

| Requirement | Why You Need It |
|---|---|
| Homebrew package manager | This repository only works as a Homebrew tap; `brew` must already be installed |
| macOS 12+ (or Linux via Homebrew) | Primary supported OS for Homebrew-based installs |
| Command Line Tools for Xcode | Provides `git`, compilers, and other build essentials Homebrew depends on |
| Git 2.x | Used by Homebrew to clone/update taps |
| Network access to GitHub | Homebrew clones this repository and downloads release artifacts over HTTPS |

Verify your environment before tapping this repository:

```bash
brew --version
brew doctor
git --version
echo $PATH
```

### Keeping Your Install Current

```bash
brew update
brew upgrade openframe
```

### Uninstalling

```bash
# Remove the installed binary
brew uninstall openframe

# Remove the tap itself
brew untap flamingo-stack/openframe
```

## Technology Stack

This repository is a **Homebrew tap**: a Git repository of Ruby formula files that teach the `brew` package manager how to find, download, verify, and install OpenFrame tools. It defines no application runtime of its own — the formula(s) it ships describe how to fetch and build the OpenFrame client, which itself integrates upstream projects **Fleet**, **MeshCentral**, and **Osquery** alongside Flamingo AI's own contributions.

## Architecture

```mermaid
flowchart LR
    Dev["User / Operator"] --> Brew["brew Command"]
    Brew --> Tap["homebrew-openframe Tap"]
    Tap --> Formula["OpenFrame Formula"]
    Formula --> Install["OpenFrame Client Installed Locally"]
```

The repository graph currently records no upstream dependencies and no downstream consumers for this tap: it behaves as a self-contained distribution channel, resolved directly by the `brew` command rather than by other repositories in the Flamingo ecosystem. Index coverage for this relationship is partial, so an empty consumer list does not prove nothing else references this tap — it means that relationship has not been indexed yet.

## Documentation

📚 See the [Documentation](./docs/README.md) for comprehensive guides.

Getting started:
- [Introduction](./docs/getting-started/introduction.md)
- [Prerequisites](./docs/getting-started/prerequisites.md)
- [Quick Start](./docs/getting-started/quick-start.md)
- [First Steps](./docs/getting-started/first-steps.md)
- [Install OpenFrame Client via Homebrew](./docs/getting-started/how-to/install-openframe-client-via-homebrew.md)

Development:
- [Development Overview](./docs/development/README.md)
- [Architecture Overview](./docs/development/architecture/README.md)
- [Contributing Guidelines](./docs/development/contributing/guidelines.md)
- [Security Overview](./docs/development/security/README.md)
- [Testing Overview](./docs/development/testing/README.md)

## License

This repository is licensed under **The Flamingo AI Unified License v1.1**, as published in `LICENSE.md`. It covers software authored by Flamingo AI, including OpenFrame, and permits use, self-hosting, modification, and redistribution under copyleft terms — including a contribution-back obligation and a restriction against offering the software as a competing commercial managed service without a separate commercial license from Flamingo AI.

OpenFrame integrates upstream components — **Fleet** (MIT License, with documentation under CC BY-SA 4.0), **Osquery** (dual-licensed Apache-2.0 OR GPL-2.0-only), and **MeshCentral Agent** (Apache-2.0) — which remain under their own original licenses as listed in the Appendix of `LICENSE.md`.

---
<div align="center">
  Built with 💛 by the <a href="https://www.flamingo.run/about"><b>flamingo</b></a> team
</div>
