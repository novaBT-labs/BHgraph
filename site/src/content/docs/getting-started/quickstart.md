---
title: Get Started
description: Get up and running with BHGraph in seconds.
---

Get up and running with BHGraph in seconds.

## 1. Install the CLI

No Node.js required — one command grabs the right build for your OS:

```bash
# macOS / Linux
curl -fsSL https://raw.githubusercontent.com/BharanitharanKR/BHgraph/main/install.sh | sh

# Windows (PowerShell)
irm https://raw.githubusercontent.com/BharanitharanKR/BHgraph/main/install.ps1 | iex
```

Already have Node? `npm i -g bhgraph` works on any version. BHGraph bundles its own runtime — nothing to compile, no native build, works the same everywhere. The installer puts `bhgraph` on your `PATH` but doesn't change your current shell — open a new terminal before the next step.

## 2. Wire up your agent(s)

```bash
bhgraph install
```

Auto-detects and configures Claude Code, Cursor, Codex CLI, opencode, Hermes Agent, Gemini CLI, Antigravity IDE, and Kiro — wiring the BHGraph MCP server into each. This step connects your agents only; it does **not** index any code. (Shortcut: `npx bhgraph` downloads and runs the installer in one go.)

## 3. Initialize each project

```bash
cd your-project
bhgraph init
```

`bhgraph init` creates the local `.bhgraph/` directory and builds the full graph in the same step — one command, done. Your agent will use BHGraph tools automatically when a `.bhgraph/` directory exists.

Next: build [Your First Graph](/bhgraph/getting-started/your-first-graph/), or see the full [Installation](/bhgraph/getting-started/installation/) options.
