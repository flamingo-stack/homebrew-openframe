#  Quick Start

> Homebrew Openframe (`flamingo-stack/homebrew-openframe`) is a Homebrew tap: a small Git repository of Ruby formula files that teaches the `brew` package manager how to find, download, and install OpenFrame tools on macOS (and Linux, where Homebrew is supported). This page gets you from zero to a working OpenFrame CLI install in about five minutes.

## What This Repository Is For

A Homebrew tap does not ship application code — it ships **formulas**: Ruby recipes that tell Homebrew where to fetch a release artifact, how to verify it, and how to link its binaries onto your `$PATH`. Tapping this repository adds `flamingo-stack/openframe` as a source Homebrew will search when you run `brew install`.

The repository graph currently shows no upstream dependencies or downstream consumers recorded for this tap — it is a leaf in the Flamingo ecosystem, consumed directly by end users through the `brew` command rather than by other repositories.

## Tl;Dr: 5-Minute Setup

If you already have Homebrew installed, this is the entire setup:

```bash
# 1. Add the OpenFrame tap to your local Homebrew installation
brew tap flamingo-stack/openframe

# 2. Install the OpenFrame client formula from the tap
brew install openframe

# 3. Confirm the binary is on your PATH
openframe --version
```

That's it — three commands. The sections below walk through each step, what to expect, and what to do if something does not come up as shown.

> **Note:** If you do not have Homebrew yet, install it first from [brew.sh](https://brew.sh) before running the commands above. Homebrew itself is a prerequisite of this tap, not something this repository installs for you.

## Prerequisites

Before tapping this repository, make sure you have:

| Requirement | Why You Need It |
|---|---|
| Homebrew package manager | This repository only works as a Homebrew tap; `brew` must already be installed |
| macOS or Linux shell access | `brew tap` and `brew install` run from a terminal |
| Network access to GitHub | Homebrew clones this repository and downloads release artifacts over HTTPS |

For a fuller rundown of these requirements, see [Prerequisites](./prerequisites.md).

## Step-By-Step: Hello World with OpenFrame

Think of this walkthrough as the "Hello World" of this tap: it proves the tap resolves, the formula installs cleanly, and the resulting binary runs.

### 1. Tap the Repository

```bash
brew tap flamingo-stack/openframe
```

`brew tap` clones `https://github.com/flamingo-stack/homebrew-openframe` into Homebrew's local taps directory and registers its formulas as installable. You only need to do this once per machine.

### 2. Install the Formula

```bash
brew install openframe
```

Homebrew reads the formula from this tap, downloads the referenced OpenFrame release, and links the resulting executable into your Homebrew `bin` directory (already on your `$PATH` if Homebrew itself is set up correctly).

### 3. Verify the Install

```bash
openframe --version
```

Expected output is a version string reported by the OpenFrame CLI, for example:

```text
openframe version <version>
```

The exact version depends on which release the formula currently points to. If the command is not found, double check that Homebrew's `bin` directory is on your `$PATH` — this is usually already configured by the Homebrew installer itself.

### 4. List What the Tap Provides

To see every formula this tap exposes:

```bash
brew search flamingo-stack/openframe
```

And to inspect the formula definition itself before installing:

```bash
brew info flamingo-stack/openframe/openframe
```

## Expected Results

After following the steps above, you should have:

- The tap `flamingo-stack/openframe` registered locally (confirm with `brew tap`, which lists it among your tapped repositories)
- An `openframe` binary installed and callable from any shell session
- `openframe --version` returning a version string without errors

If `brew install openframe` reports a formula error or a download failure, re-run `brew update` to refresh tap metadata, then retry the install. Persistent failures are worth reporting via [Issues](https://github.com/flamingo-stack/homebrew-openframe/issues) on this repository.

## Keeping Your Install Current

Homebrew formulas are versioned by the tap, not by your local cache. To pick up a newer OpenFrame release:

```bash
brew update
brew upgrade openframe
```

`brew update` refreshes the tap's formula definitions from `flamingo-stack/homebrew-openframe`; `brew upgrade` then reinstalls the binary at the newer pinned version.

## Uninstalling

If you need to remove OpenFrame or the tap entirely:

```bash
# Remove the installed binary
brew uninstall openframe

# Remove the tap itself
brew untap flamingo-stack/openframe
```

## Next Steps

- Walk through the dedicated how-to guide for this exact flow: [Install OpenFrame Client via Homebrew](./how-to/install-openframe-client-via-homebrew.md)
- Read the broader [Introduction](./introduction.md) to understand how this tap fits into the rest of OpenFrame
- Review [Prerequisites](./prerequisites.md) if `brew tap` or `brew install` failed for environment reasons
- Continue to [First Steps](./first-steps.md) once the CLI is installed, to start using OpenFrame day to day

If you plan to contribute formula changes back to this tap, see the [Development Overview](../development/README.md), the [Contributing Guidelines](../development/contributing/guidelines.md), and the [Environment Setup](../development/setup/environment.md) guide for how formula changes are tested before merge.
