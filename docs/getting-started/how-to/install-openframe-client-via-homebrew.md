# How to Install Openframe Client via Homebrew

This tutorial shows a macOS user how to install the OpenFrame Client agent on their Mac using Homebrew and the `flamingo-stack/homebrew-openframe` tap, then confirm the client is installed and ready to enroll with OpenFrame.

## Prerequisites

- A Mac running macOS, with Terminal access.
- Homebrew installed on the Mac. Check this by opening Terminal and running `brew --version`; if the command is not found, install Homebrew first from the official Homebrew site before continuing.
- Administrator rights on the Mac, since installing and running an agent may prompt for your password.
- An internet connection, since Homebrew needs to reach GitHub to fetch the tap and the OpenFrame Client package.
- The OpenFrame enrollment details (such as the server address or enrollment token) that your OpenFrame administrator provides, if your organization requires enrollment immediately after installation. The material available for this tutorial does not show the exact enrollment command or fields, so check with your administrator for that step.

## Steps

1. Open **Terminal** on your Mac.
2. Add the OpenFrame Homebrew tap by running `brew tap flamingo-stack/homebrew-openframe`.
3. Install the OpenFrame Client by running `brew install openframe-client` (the exact formula name to use is whatever `brew tap` reports as available after step 2; if Homebrew reports it cannot find a formula by that name, run `brew search openframe` in Terminal to see the exact formula name published in the tap).
4. Wait for Homebrew to download and install the package, watching the Terminal output for a completion message.
5. Verify the installation by running `brew list | grep openframe` in Terminal to confirm the package appears in your list of installed Homebrew packages.
6. Confirm the client program runs by running the client's version or help command in Terminal; the material available for this tutorial does not show the exact binary name or command-line flags the OpenFrame Client exposes, so check the output of `brew info` for the installed formula, or your organization's OpenFrame documentation, for the exact command.

## Expected Result

Terminal shows Homebrew's standard install-completion output after step 4 (a summary listing the installed files and the formula name/version). Running `brew list | grep openframe` afterward prints the installed package's name, confirming OpenFrame Client is present on your Mac. The material available for this tutorial does not show a specific "client running" confirmation screen, so use your organization's OpenFrame documentation to confirm the client has successfully enrolled or connected.

## Troubleshooting

- **`brew: command not found`** — Homebrew is not installed on this Mac. Install Homebrew before repeating step 2.
- **`Error: No available formula with the name "openframe-client"`** (or similar "no formula" message) — the tap was not added successfully, or the formula name differs from what you typed. Re-run `brew tap flamingo-stack/homebrew-openframe` and check the exact formula name with `brew search openframe` before retrying the install command.
- **`Error: flamingo-stack/homebrew-openframe is not a valid tap name`** — check that you typed the tap name exactly as `flamingo-stack/homebrew-openframe`, with no extra spaces or characters.
- **No internet connection / timeout while tapping or installing** — confirm your Mac is online and that Terminal can reach GitHub, then retry the `brew tap` or `brew install` command.
