#  Introduction

## What This Project Is

`homebrew-openframe` is the **Homebrew tap** for OpenFrame — it is how macOS (and Linux-with-Homebrew) users install the OpenFrame client without building it from source. A Homebrew tap is a small repository of package "formulas" that tells the `brew` command where to fetch a piece of software, how to verify it, and how to install it on a user's machine. This repository holds the formula(s) that let anyone run:

```bash
brew install flamingo-stack/openframe/openframe
```

(or the equivalent tap-and-install sequence described in the install guide) to get the OpenFrame client onto their system, instead of cloning the OpenFrame source and compiling it manually.

OpenFrame itself integrates several upstream open-source projects — Fleet, MeshCentral and Osquery — alongside code contributed by Flamingo AI. This tap focuses narrowly on **distribution**: packaging and delivering the OpenFrame client binary/CLI through the Homebrew package manager that developers and IT operators already use every day.

## Key Features and Benefits

- **One-command install.** Homebrew handles downloading, verifying, and placing the OpenFrame client on the `$PATH`, removing the need to clone the main OpenFrame repository or manage build toolchains locally.
- **Familiar tooling.** Anyone already using Homebrew for macOS or Linux package management can adopt OpenFrame with the same workflow they use for every other CLI tool.
- **Versioned, repeatable installs.** Homebrew formulas pin specific versions and checksums, so installs are reproducible across machines.
- **Easy upgrades and removal.** Standard `brew upgrade` and `brew uninstall` commands apply, so lifecycle management follows Homebrew's conventions rather than a bespoke installer.
- **Low footprint.** This repository contains only the tap/formula definitions needed for distribution — it carries no application backend, frontend, or runtime service of its own.

## Target Audience

This repository is for:

- **End users and IT operators** who want to install the OpenFrame client on macOS or Linux quickly, without building from source.
- **Homebrew users** who prefer managing developer and operations tooling through `brew` rather than manual downloads.
- **OpenFrame administrators and evaluators** doing a first install to try the client before deeper platform integration.
- **Contributors to the OpenFrame distribution pipeline** who maintain or update the formula(s) when new OpenFrame client versions are released.

It is **not** the place to look for OpenFrame's application source code, its backend services, or its architecture — those live in the main OpenFrame repositories. This tap only concerns itself with *getting the client installed*.

## Quick Overview

```mermaid
flowchart LR
    Dev["User / Operator"] --> Brew["brew Command"]
    Brew --> Tap["homebrew-openframe Tap"]
    Tap --> Formula["OpenFrame Formula"]
    Formula --> Install["OpenFrame Client Installed Locally"]
```

As the ecosystem graph for this repository currently shows no recorded upstream dependencies or downstream consumers, `homebrew-openframe` behaves as a self-contained distribution channel: it is the entry point a user interacts with via `brew`, which resolves the formula in this tap to install the OpenFrame client.

> **Note:** Index coverage for this repository is partial — an empty list of consumers does not mean no other repository or workflow references this tap; it means the graph has not indexed that relationship yet.

## Getting Started From Here

To move from this overview into actually installing and using OpenFrame via Homebrew, continue with:

- [Prerequisites](./prerequisites.md) — what you need in place before installing.
- [Quick Start](./quick-start.md) — the fastest path to an installed, running OpenFrame client.
- [First Steps](./first-steps.md) — what to do right after installation.
- [Install OpenFrame Client via Homebrew](./how-to/install-openframe-client-via-homebrew.md) — the detailed, step-by-step Homebrew install guide specific to this tap.

For broader project context beyond installation, see the [Development Overview](../development/README.md), the [Architecture Overview](../development/architecture/README.md), [Security](../development/security/README.md), [Testing](../development/testing/README.md), and the [Contributing Guidelines](../development/contributing/guidelines.md).

## License

This repository is licensed under **The Flamingo AI Unified License v1.1**, as published in `LICENSE.md`. It covers software authored by Flamingo AI, including OpenFrame, and permits use, self-hosting, modification, and redistribution under copyleft terms described in that license — including a contribution-back obligation and a restriction against offering the software as a competing commercial managed service without a separate commercial license from Flamingo AI.

OpenFrame integrates upstream components — **Fleet** (MIT License, with documentation under CC BY-SA 4.0), **Osquery** (dual-licensed Apache-2.0 OR GPL-2.0-only), and **MeshCentral Agent** (Apache-2.0) — which remain under their own original licenses as listed in the Appendix of `LICENSE.md`. Those upstream licenses apply only to the respective upstream components, not to this tap or to Flamingo AI's own contributions.
