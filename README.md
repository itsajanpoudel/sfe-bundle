# sfe

A narrated command line and MCP server for engineers and their coding agents. It reads a team's
systems freely and changes one only when a person says yes, and it teaches the real tools while it
investigates.

This repository holds the **released binary** of sfe, for people who want to run it without its
source. The code lives elsewhere; here you get one self-contained program.

## Install

On a Mac, run:

```sh
curl -fsSL https://raw.githubusercontent.com/itsajanpoudel/sfe-bundle/main/install.sh | sh
```

That downloads the binary for your processor from the latest release, installs `sfe` and the
links `sfe-apply`, `sfe-guard` and `sfe-mcp` into `~/.local/bin`, and tells you how to put that
folder on your PATH. Then:

```sh
sfe start
```

`sfe start` sets up your own configuration on this machine: it looks at the tools and sign-ins you
already have and writes a pack for your team. Nothing about a team is baked into the binary.

## What you are running

- **One binary.** `sfe`, `sfe-apply`, `sfe-guard` and `sfe-mcp` are the same program; the link
  name picks which. It needs neither Node nor anything else installed.
- **macOS.** sfe keeps sign-ins in the macOS Keychain and asks for each change on screen through
  the macOS dialog, so it runs on a Mac.
- **Read-first.** sfe reads your systems to investigate, and makes a change only after you open
  write access and allow that change in a prompt. It never writes to a remote system on its own.
- **The binary carries its code, compiled.** Its source is not shipped here.

## Updating

Run the install command again; it fetches the latest release.

## Uninstall

```sh
rm ~/.local/bin/sfe ~/.local/bin/sfe-apply ~/.local/bin/sfe-guard ~/.local/bin/sfe-mcp
```

Your configuration lives in `~/.sfe`; remove that too if you want nothing left.
