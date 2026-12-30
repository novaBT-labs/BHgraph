---
title: CLI
description: Every BHGraph command and the flags it accepts.
---

```bash
bhgraph                         # Run interactive installer
bhgraph install                 # Run installer (explicit)
bhgraph uninstall               # Remove BHGraph from your agents (inverse of install)
bhgraph init [path]             # Initialize a project + build its graph (one step)
bhgraph uninit [path]           # Remove BHGraph from a project (--force to skip prompt)
bhgraph index [path]            # Full re-index from scratch (--force, --quiet, --verbose)
bhgraph sync [path]             # Incremental update (--quiet)
bhgraph status [path]           # Show statistics (--json)
bhgraph unlock [path]           # Remove a stale lock file that's blocking indexing
bhgraph query <search>          # Search symbols (--kind, --limit, --json)
bhgraph explore <query>         # Relevant symbols' source + call paths in one shot (same output as the bhgraph_explore MCP tool)
bhgraph node <symbol|file>      # One symbol's source + callers, or read a file with line numbers (same output as bhgraph_node)
bhgraph files [path]            # Show file structure (--format, --filter, --pattern, --max-depth, --json)
bhgraph callers <symbol>        # Find what calls a function/method (--limit, --json)
bhgraph callees <symbol>        # Find what a function/method calls (--limit, --json)
bhgraph impact <symbol>         # Analyze what code is affected by changing a symbol (--depth, --json)
bhgraph affected [files...]     # Find test files affected by changes (see below)
bhgraph daemon                  # Manage background daemons — pick one to stop (alias: daemons)
bhgraph telemetry [on|off]      # Show or change anonymous usage telemetry
bhgraph upgrade [version]       # Update to the latest release (--check, --force)
bhgraph version                 # Print the installed version (also -v, --version)
bhgraph help [command]          # Show help, optionally for one command
```

The MCP server (`bhgraph serve --mcp`) is launched automatically by your agent — you don't run it by hand. See [MCP Server](/BHgraph/reference/mcp-server/).

## init, index, and sync

`bhgraph init` creates the local `.bhgraph/` directory **and** builds the full graph in one step. (The old `-i`/`--index` flag is now a no-op, accepted only so existing scripts don't break.) After that the file watcher keeps the graph current automatically — `index` (a full rebuild from scratch) and `sync` (an incremental update) are only needed when the watcher is disabled or you're scripting against the index outside an agent session.

## Query commands

`query`, `callers`, `callees`, and `impact` all accept `--json` for machine-readable output.

```bash
bhgraph query UserService --kind class --limit 10
bhgraph callers handleRequest --json
bhgraph impact AuthMiddleware --depth 3
```

`explore` and `node` are the CLI faces of the `bhgraph_explore` and `bhgraph_node` MCP tools — same output — so subagents and non-MCP harnesses can reach the graph from a shell.

## affected

Traces import dependencies transitively to find which test files are affected by changed source files. See [Affected Tests in CI](/BHgraph/guides/affected-tests/) for options and a CI example.
