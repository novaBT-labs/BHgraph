---
title: Integrations
description: Supported agents, and manual MCP setup.
---

The interactive installer auto-detects and configures each supported agent — wiring the BHGraph MCP server into each. For the agents that use an instructions file, it also writes a short marker-fenced BHGraph section (`CLAUDE.md`, `AGENTS.md`, or `GEMINI.md`) so subagents and non-MCP harnesses learn the `bhgraph explore` command; `bhgraph uninstall` removes it.

## Supported agents

- **Claude Code**
- **Cursor**
- **Codex CLI**
- **opencode**
- **Hermes Agent**
- **Gemini CLI**
- **Antigravity IDE**
- **Kiro**

Run `npx bhgraph` and pick your agent(s); see [Installation](/bhgraph/getting-started/installation/) for the non-interactive flags.

## Manual setup

If you'd rather wire it up yourself, install globally:

```bash
npm install -g bhgraph
```

Add the MCP server to `~/.claude.json`:

```json
{
  "mcpServers": {
    "bhgraph": {
      "type": "stdio",
      "command": "bhgraph",
      "args": ["serve", "--mcp"]
    }
  }
}
```

Optionally auto-allow BHGraph's tools in `~/.claude/settings.json`:

```json
{
  "permissions": {
    "allow": [
      "mcp__bhgraph__*"
    ]
  }
}
```

One wildcard auto-approves every BHGraph tool. The server lists a single tool by default — `bhgraph_explore` — but if you re-enable others via the `BHGRAPH_MCP_TOOLS` environment variable, they're already permitted with no prompt.

:::tip
Cursor launches MCP subprocesses with the wrong working directory. The installer handles this for you by injecting a `--path` argument; if you wire Cursor up by hand, pass the project path explicitly.
:::
