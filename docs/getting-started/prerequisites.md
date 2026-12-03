at # Prerequisites

This page lists what you need installed and configured before working with the `flamingo-stack/homebrew-openframe` repository — a Homebrew tap that distributes the OpenFrame client and related tooling to macOS (and Linux, where Homebrew supports it) users.

> **Scope:** This repository is a Homebrew **tap** (a package-definition repository), not an application codebase. Its "runtime" dependency is the Homebrew package manager itself; the formulas it contains describe how to fetch, build, and install OpenFrame components. The prerequisites below reflect that role.

## Required Software And Versions

| Software | Minimum Version | Purpose | Required For |
|---|---|---|---|
| Homebrew | 4.x (latest stable recommended) | Package manager that reads this tap and installs formulas | Installing the OpenFrame client |
| macOS | 12 (Monterey) or later | Primary supported OS for Homebrew-based installs | Running `brew` and the installed client |
| Command Line Tools for Xcode | Latest available for your macOS version | Provides `git`, compilers, and other build essentials Homebrew depends on | Homebrew installation and formula builds |
| Git | 2.x | Used by Homebrew to clone/update taps, and by contributors to work with this repository | Tapping the repository, contributing changes |
| Bash or Zsh | System default on macOS | Shell used to run `brew` commands and any formula install/post-install scripts | Running verification and install commands |

> If you are on Linux via Homebrew on Linux (Linuxbrew), ensure you meet [Homebrew's documented Linux requirements](https://docs.brew.sh/Homebrew-on-Linux) in addition to the above; this tap does not publish Linux-specific guarantees beyond what Homebrew itself supports.

## System Requirements

- **Operating system:** macOS 12 or later is the primary target. Homebrew on Linux may work but is not the primary documented path for this tap.
- **Architecture:** Apple Silicon (arm64) and Intel (x86_64) Macs are both supported by Homebrew; verify any OpenFrame client binary distributed through this tap supports your architecture before installing.
- **Disk space:** A few hundred MB free is typically sufficient for Homebrew itself plus the OpenFrame client formula and its dependencies; actual usage depends on what the formula installs.
- **Network access:** Outbound HTTPS access to GitHub (to fetch this tap and any release artifacts) and to Homebrew's own infrastructure (for `brew update`/`brew install` operations).
- **Permissions:** A user account with permission to write to Homebrew's installation prefix (typically managed automatically by Homebrew's installer) and to run `brew` commands without `sudo`.

## Account / Access Requirements

- **GitHub access:** A GitHub account is only required if you intend to contribute changes to this tap (opening issues or pull requests) rather than simply installing from it. Browsing and tapping the public repository does not require authentication.
- **Repository access:** This repository is public at `https://github.com/flamingo-stack/homebrew-openframe`; no special access is required to tap it or raise issues at `https://github.com/flamingo-stack/homebrew-openframe/issues`.
- **No cloud credentials required:** Installing the OpenFrame client through this tap does not itself require any cloud provider or OpenFrame-service account; any credentials needed to use the installed client are configured separately as part of your OpenFrame deployment (see the development environment setup documentation for your target environment).

## Environment Variables

Homebrew taps generally do not require custom environment variables for installation. The variables below are relevant to the Homebrew tooling itself and are useful to know when troubleshooting:

| Variable | Purpose | Notes |
|---|---|---|
| `$PATH` | Must include Homebrew's bin directory (for example `/opt/homebrew/bin` on Apple Silicon or `/usr/local/bin` on Intel) so the `brew` command and any installed client binaries are found | Verify with `echo $PATH` |
| `$HOMEBREW_PREFIX` | Set automatically by Homebrew; points at the install prefix Homebrew uses | Useful when locating installed files |
| `$HOMEBREW_NO_AUTO_UPDATE` | Optional; when set, skips automatic `brew update` runs before install commands | Useful in scripted/CI contexts |
| `$HOMEBREW_NO_INSTALL_CLEANUP` | Optional; when set, skips automatic cleanup of old versions after install | Useful if you want to retain previous versions during troubleshooting |

> None of these variables are specific to OpenFrame; they are standard Homebrew environment knobs. Any OpenFrame-specific configuration is applied after the client is installed, as part of your broader OpenFrame setup.

## Verification Commands

Run the following before attempting to tap or install from this repository, to confirm your environment is ready.

```bash
# Confirm Homebrew is installed and see its version
brew --version

# Confirm Homebrew's health (checks PATH, permissions, and common issues)
brew doctor

# Confirm git is available (required by Homebrew to manage taps)
git --version

# Confirm your shell can see Homebrew's bin directory on PATH
echo $PATH

# Confirm Command Line Tools for Xcode are installed (macOS only)
xcode-select -p
```

Once these succeed, you can tap this repository and inspect the formulas it provides:

```bash
# Add this tap to your local Homebrew installation
brew tap flamingo-stack/openframe https://github.com/flamingo-stack/homebrew-openframe

# List the formulas available from the tap
brew tap-info flamingo-stack/openframe --json
```

> For the actual install command and step-by-step walkthrough, see [Install OpenFrame Client via Homebrew](./how-to/install-openframe-client-via-homebrew.md).

## Next Steps

With prerequisites verified, continue to the [Introduction](./introduction.md) for an overview of what this tap provides, or go straight to the [Quick Start](./quick-start.md) to install the OpenFrame client. If you plan to contribute to the formulas in this repository rather than just install from it, review the [Development Documentation](../development/README.md) and the [Contributing Guidelines](../development/contributing/guidelines.md) first.
