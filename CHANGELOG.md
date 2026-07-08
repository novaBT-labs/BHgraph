# Changelog

All notable changes to BHgraph are documented here. Each entry also ships as
a [GitHub Release](https://github.com/BharanitharanKR/BHgraph/releases) tagged
`vX.Y.Z`, which is where most people will look.

This project follows [Keep a Changelog](https://keepachangelog.com/en/1.1.0/)
and adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [Unreleased]


## [1.0.0] - 2026-07-08

### New Features

- Initial release of BHgraph — a local-first code intelligence tool that turns any codebase into a queryable knowledge graph for AI coding agents. Index a project with `bhgraph init` + `bhgraph index`, then connect it to Claude Code, Cursor, Codex, or opencode with `bhgraph install`.
- Supports 20+ languages via tree-sitter, framework-aware resolution (Express, Laravel, Rails, FastAPI, Django, Flask, Spring, Gin, Axum, ASP.NET, Vapor, React Router, SvelteKit, Vue/Nuxt), and MCP tools (`bhgraph_explore`, `bhgraph_node`) for agent-driven code navigation.
- Telemetry is disabled by default.

BHgraph is based on the MIT-licensed CodeGraph by Colby Mchenry.
[1.0.0]: https://github.com/BharanitharanKR/BHgraph/releases/tag/v1.0.0
