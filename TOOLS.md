# Tool setup status

## Composio CLI

- Binary: %USERPROFILE%/.composio/composio.exe
- Version verified: 0.6.4
- Authentication: incomplete (composio whoami returned unauthenticated)
- Native Codex plugin: not installed; its hook performs a detached daily plugin self-update.

To authenticate, run composio login in a terminal, complete the browser flow, then verify with composio whoami. Do not paste tokens or OAuth secrets into chat or commit them.

## Impeccable

The skill files are installed globally. The engine and hooks were not initialized. Codex hooks are unsupported on this Windows installation. Never use live Apply because its fallback can bypass Codex approvals and sandboxing.

