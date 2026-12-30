---
title: Your First Graph
description: Build an index and run your first queries against it.
---

Once BHGraph is installed, building and exploring a graph takes a few commands.

## Index a project

```bash
cd your-project
bhgraph init
```

`bhgraph init` creates the `.bhgraph/` directory and builds the full graph in the same step — one command, done. From there a native file watcher keeps the index in sync on every change, so you rarely need to rebuild by hand. When you do want to:

```bash
bhgraph index          # full re-index
bhgraph sync           # incremental update of changed files
```

## Check it worked

```bash
bhgraph status
```

This reports the node/edge/file counts, the active SQLite backend, and the journal mode — a quick health check that the index is ready.

## Run a query

Reach for `bhgraph explore` first — a natural-language question or a bag of symbol names returns the relevant source plus the call paths between those symbols in a single shot (the same output the `bhgraph_explore` tool gives your agent):

```bash
bhgraph explore "how does login work"
```

For narrower, scriptable lookups there are focused commands:

```bash
bhgraph query UserService          # find symbols by name
bhgraph callers handleRequest      # what calls a function
bhgraph callees handleRequest      # what a function calls
bhgraph impact AuthMiddleware      # what a change would affect
```

These four each accept `--json` for machine-readable output. See the full [CLI reference](/BHgraph/reference/cli/).

## Hand it to your agent

With a `.bhgraph/` directory present and an agent configured (see [Installation](/BHgraph/getting-started/installation/)), your agent uses the [MCP tools](/BHgraph/reference/mcp-server/) automatically — no extra step.
