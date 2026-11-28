# Local policy overlays

These behavior overrides are in %USERPROFILE%/.codex/AGENTS.md. Upstream skill files remain unchanged so their recorded folder hashes stay valid.

- Ask one clarification at a time. Skip grilling for straightforward tasks, even though upstream grilling asks a whole decision frontier at once.
- Inspect helper source before running it, even though webapp-testing says to run --help first.
- Never use Impeccable live Apply or any path that launches Codex with approvals or sandbox bypassed. Hooks are not enabled on this Windows host.
- MCP Builder must not send private data to remote evaluation or install optional dependencies without authorization.
- Frontend Slides must not install export dependencies or deploy/publish without authorization; do not serve untrusted HTML or sensitive folders.
- Composio authentication and each external integration action require user authorization. The auto-updating native plugin was not installed.
- Do not install recommended packages, engines, models, or applications unless the task explicitly authorizes them.

