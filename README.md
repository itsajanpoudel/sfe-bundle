# sfe

sfe is a command line and MCP server for engineers and their coding agents. It reads your systems
(Salesforce, Jira, AWS, GitHub, ServiceNow, a database, Microsoft 365 and others), says what it
finds and how it found it, and changes a system only when you allow that change.

This repository holds the released binary. The source is not here.

**Guide:** the [sfe wiki](https://main.d3fe7xz2kadhpz.amplifyapp.com) walks through install, setup and
everyday use one step at a time, with screenshots and a short narrated video on each page.

## 1. Install

On a Mac, run:

```sh
curl -fsSL https://raw.githubusercontent.com/itsajanpoudel/sfe-bundle/main/install.sh | sh
```

This downloads the binary for your processor from the latest release and installs `sfe` in
`~/.local/bin`, with three more names for the same program: `sfe-apply`, `sfe-guard` and `sfe-mcp`.
If that folder is not on your PATH, the installer prints the line to add.

## 2. Make your own setup

sfe has no company, team or systems built in, and there is no pack to download. You make your own
setup on your Mac:

```sh
sfe start
```

`sfe start` looks at the command line tools you already use and are signed in to, such as `sf` for
Salesforce, `gh` for GitHub and `aws` for AWS. It shows what it found and asks a few questions: a
short name for your setup, such as `acme`, and which environments are production. It saves your
answers as your pack in `~/.sfe/packs/<name>`, asks you to turn the pack on, connects your coding
agents and gives a short tour.

Everything sfe knows about your systems comes from that pack. Two people who run `sfe start` on
their own Macs get two different setups, each from their own tools and sign-ins.

## 3. Use it

```sh
sfe status                 # what is connected, and where each system points
sfe investigate "<issue>"  # a plan for an issue, step by step
sfe search "<words>"       # look in every system at once
sfe doctor                 # what is set up and what is missing
```

Every command takes `--json`, and `sfe help <command>` explains it. In a coding agent the same
commands are tools.

## What you are running

- One binary. `sfe`, `sfe-apply`, `sfe-guard` and `sfe-mcp` are the same program, and the name
  you start it by picks which part runs. It needs no Node and nothing else installed.
- macOS only. sfe keeps sign-ins in the macOS Keychain and asks about each change in a macOS
  dialog.
- Read first. sfe reads freely. A change runs only after you open write access for that system and
  click Allow on the prompt. sfe never writes to a system on its own.
- The binary holds sfe's code, compiled. The source is not shipped here.

## Updating

Run the install line again. It fetches the latest release.

## Uninstall

```sh
rm ~/.local/bin/sfe ~/.local/bin/sfe-apply ~/.local/bin/sfe-guard ~/.local/bin/sfe-mcp
```

Your pack and settings are in `~/.sfe`. Remove that folder too if you want nothing left.
