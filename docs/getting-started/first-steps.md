
# First Steps

This guide walks you through what to do right after you install the OpenFrame client through the `flamingo-stack/homebrew-openframe` Homebrew tap. It assumes you have already completed the installation steps described in [Quick Start](./quick-start.md); if you have not installed the client yet, follow [How to Install OpenFrame Client via Homebrew](./how-to/install-openframe-client-via-homebrew.md) first.

> **Scope note:** This repository is a Homebrew tap — it packages and distributes the OpenFrame client formula for macOS and Linuxbrew users. It does not itself run a service, expose an API, or publish a library consumed by other repositories. Everything below is about the client you install through it, not about building or modifying the tap.

## Before You Begin

Confirm you have:

- `brew` installed and on your `$PATH`.
- Completed the tap-and-install sequence from [How to Install OpenFrame Client via Homebrew](./how-to/install-openframe-client-via-homebrew.md).
- Reviewed the general requirements in [Prerequisites](./prerequisites.md) if you have not already.

If any of these are missing, go back to [Quick Start](./quick-start.md) before continuing.

## The First 5 Things To Do After Installation

### 1. Verify the Installation

Confirm Homebrew installed the formula correctly and that the binary resolves on your `$PATH`:

```bash
brew list openframe
```

```bash
which openframe
```

If `brew list openframe` does not show installed files, revisit the tap and install steps in [How to Install OpenFrame Client via Homebrew](./how-to/install-openframe-client-via-homebrew.md) before proceeding — the remaining steps assume a successful install.

### 2. Check the Installed Version

```bash
openframe --version
```

Record this output. When you ask for help or file an issue, the version string is one of the first things a maintainer will ask for.

### 3. Review Available Commands

Inspect what the client can do before configuring anything:

```bash
openframe --help
```

Read through the subcommands listed. Treat this output as the authoritative reference for your installed version — command names and flags can change between releases, and `--help` always reflects the binary actually on disk.

### 4. Locate or Create Your Configuration

Most CLI tools in the OpenFrame family read local configuration and credentials from a dotfile or config directory under your home directory. Check whether one already exists:

```bash
ls -la "$HOME" | grep -i openframe
```

If no configuration exists yet, the client typically creates one on first run of a command that needs it (for example, a login or connect command). Run the client once with `--help` on a specific subcommand to see whether it expects a config path or environment variable before you set anything manually:

```bash
openframe <subcommand> --help
```

Replace `<subcommand>` with one of the entries you saw in step 3.

### 5. Confirm Connectivity to Your OpenFrame Environment

The OpenFrame client is a thin entry point to a broader OpenFrame deployment (gateway, API, and management services). Before relying on it day to day, confirm it can actually reach your target environment — run whichever status, ping, or connect subcommand `openframe --help` surfaced for your installed version. If the command reports a connection failure, the issue is almost always environment configuration (endpoint URL, credentials, or network access) rather than the Homebrew package itself.

## Common Initial Configuration

Once the binary is confirmed working, set up the basics:

- **Shell completion.** If the client ships a completion subcommand (check `openframe --help` for `completion` or similar), enable it for your shell so subcommands and flags tab-complete.
- **Target environment.** Identify the OpenFrame deployment you intend to point the client at (hostname, URL, or environment name) — consult your own deployment's configuration rather than guessing at a default, since no default endpoint, username, or password ships with this tap.
- **Credentials.** If a subcommand requires authentication, follow the prompts it gives you interactively rather than hardcoding secrets into shell history. Store any generated config or token files only in the location the client itself reports.
- **Keeping the client current.** Since the client is distributed via Homebrew, routine upgrades are a `brew` operation:

```bash
brew update
brew upgrade openframe
```

Re-run `openframe --version` afterward to confirm the upgrade took effect.

## Exploring Key Features

With the client installed and reachable, spend time exploring what it exposes:

1. **Command tree.** Walk through each top-level subcommand from `openframe --help` and its own `--help` output. This is the fastest way to build a mental map of what the client can orchestrate against your OpenFrame environment.
2. **Status and diagnostics.** Look for any status, info, or diagnose-style subcommand — these are usually the safest commands to run first since they are read-only and help confirm the client is talking to the right environment.
3. **Environment-specific actions.** Once you're confident in connectivity, move on to the subcommands that act on your OpenFrame deployment (for example, managing resources or triggering operations exposed by your installed version). Always check `--help` on an unfamiliar subcommand before running it against anything you care about.

If you plan to go beyond using the pre-built client — for instance, contributing to the broader OpenFrame project, understanding how its pieces fit together, or running a full development environment locally — the development documentation covers that ground:

- [Development Overview](../development/README.md) — where to start if you want to build or modify OpenFrame components rather than just consume the Homebrew-packaged client.
- [Environment Setup](../development/setup/environment.md) and [Local Development](../development/setup/local-development.md) — setting up a full local OpenFrame stack.
- [Architecture Overview](../development/architecture/README.md) — how the client relates to the rest of the OpenFrame system.
- [Security Overview](../development/security/README.md) — security practices relevant to running and configuring OpenFrame components.
- [Testing Overview](../development/testing/README.md) — how changes to OpenFrame components are validated.
- [Contributing Guidelines](../development/contributing/guidelines.md) — how to propose changes, including to this Homebrew tap itself.

## Where To Get Help

- **Built-in help.** `openframe --help` and `openframe <subcommand> --help` are always the fastest, most version-accurate source of truth for what your installed client supports.
- **This tap's issue tracker.** For problems specific to installing or upgrading via Homebrew (formula failures, tap issues, version mismatches), open an issue at `https://github.com/flamingo-stack/homebrew-openframe/issues`.
- **Pull requests.** If you've found a fix for the formula or tap configuration, see [Contributing Guidelines](../development/contributing/guidelines.md) before opening a pull request at `https://github.com/flamingo-stack/homebrew-openframe/pulls`.
- **Releases.** To see what changed between client versions, check `https://github.com/flamingo-stack/homebrew-openframe/releases`.
- **Broader OpenFrame questions.** For questions about the OpenFrame platform itself (architecture, APIs, deployment) rather than the Homebrew packaging, start from [Development Overview](../development/README.md), which links out to the relevant development documentation.

## Recap

| Step | What You Did |
|---|---|
| 1 | Verified the Homebrew install and `$PATH` resolution |
| 2 | Checked the installed client version |
| 3 | Reviewed available commands via `--help` |
| 4 | Located or prepared client configuration |
| 5 | Confirmed connectivity to your OpenFrame environment |

From here, revisit [Quick Start](./quick-start.md) if you skipped any setup steps, or continue into the [Development Overview](../development/README.md) if your next goal is building against OpenFrame rather than just running the client.
