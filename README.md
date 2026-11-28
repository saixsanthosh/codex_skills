# Codex Skills Library

A pinned, reusable catalog for the 125 user-global Codex skills installed in %USERPROFILE%/.agents/skills.

## Contents

- SKILL_INDEX.md lists every user-global skill and its source, pin, security status, and library path.
- MANIFEST.json is the machine-readable inventory.
- skills/ mirrors 101 skills whose upstream source and redistribution license were verified.
- 24 skills without confirmed repository-level redistribution terms remain installed globally and are indexed as local-only.
- workflows/ and templates/ provide repeatable project processes.
- SECURITY_AUDIT.md, SECURITY.md, and licenses/ record review results and notices.
- scripts/audit-global-skills.ps1 checks local discovery metadata without changing files or using the network.

This library covers user-global skills. Codex system and plugin-cache skills are managed separately and are not copied here.

## Use

For a project, consult the index, then read only the relevant skill under the global path. The global instructions in %USERPROFILE%/.codex/AGENTS.md point future Codex sessions to this library and define safety overrides.

The library is checked out at %USERPROFILE%/Projects/codex_skills and published in the private GitHub repository https://github.com/saixsanthosh/codex_skills. The main branch tracks the local commit history.

## Security decisions

- remotion-elements was rejected after a critical scanner finding involving page-driven package installation and execution of remote Element code.
- excalidraw was not installed because no license terms were found.
- Composio CLI is installed at %USERPROFILE%/.composio/composio.exe (version 0.6.4); authentication remains incomplete.
- The Composio Codex plugin was not installed because its hook self-updates the plugin.
- Impeccable's skill is installed, but its engine/hooks were not initialized. Never use its live mode or any path that bypasses Codex approvals/sandbox.
- No persistent Record & Replay capability was found.

See SECURITY_AUDIT.md before using skills that run helpers, install packages, access external services, upload data, or deploy.


