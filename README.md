# Codex Skills Library

A pinned, reusable catalog for the 130 user-global Codex skills installed in %USERPROFILE%/.agents/skills.

## Contents

- SKILL_INDEX.md lists every user-global skill and its source, pin, security status, and library path.
- WORKFLOW_INDEX.md lists reusable workflows, role cards, prompts, and templates.
- MANIFEST.json is the machine-readable inventory.
- skills/ mirrors 106 skills whose upstream source and redistribution license were verified.
- 24 skills without confirmed repository-level redistribution terms remain installed globally and are indexed as local-only.
- workflows/, agents/, prompts/, and templates/ provide repeatable project processes, role cards, and prompt patterns.
- SECURITY_AUDIT.md, SECURITY.md, and licenses/ record review results and notices.
- documentation/ and research/ contain the system scan, capability map, resource/MCP directory, discovery log, validation scope, and synchronized global instructions.
- scripts/audit-global-skills.ps1 checks global discovery metadata; scripts/find-skills.ps1 searches the index read-only.

This library covers user-global skills. Codex system and plugin-cache skills are managed separately and are not copied here.

## Use

For a project, consult the index, then read only the relevant skill under the global path. The global instructions in %USERPROFILE%/.codex/AGENTS.md point future Codex sessions to this library and define safety overrides.

The library is checked out at %USERPROFILE%/Projects/codex_skills and published in the private GitHub repository https://github.com/saixsanthosh/codex_skills. The main branch tracks the local commit history.

## New capabilities added 2026-11-28

- Prompt optimization with eval-based iteration (`prompt-optimizer`).
- Property-based testing guidance (`property-based-testing`); dependencies remain user-approved.
- Static audit guidance for GitHub Actions that invoke AI agents (`agentic-actions-auditor`).
- Local geospatial vector and broader GIS/remote-sensing guidance (`geopandas`, `geomaster`); optional dependencies and external services were not installed or configured.

## Security decisions

- remotion-elements was rejected after a critical scanner finding involving page-driven package installation and execution of remote Element code.
- excalidraw was not installed because no license terms were found.
- Composio CLI is installed at %USERPROFILE%/.composio/composio.exe (version 0.6.4); authentication remains incomplete.
- The Composio Codex plugin was not installed because its hook self-updates the plugin.
- Impeccable's skill is installed, but its engine/hooks were not initialized. Never use its live mode or any path that bypasses Codex approvals/sandbox.
- No persistent Record & Replay capability was found.

See SECURITY_AUDIT.md before using skills that run helpers, install packages, access external services, upload data, or deploy.

## Reusable project assets

- `documentation/capability-taxonomy.md` maps the 24 requested domains to installed skills and known gaps.
- `documentation/resource-and-mcp-inventory.md` separates current-session tool surfaces, MCP configuration observations, and external reference directories.
- `agents/roles/` and `agents/teams.md` are reusable prompt profiles; they do not configure Codex custom agents.
- `workflows/` contains website, brand, image, graphics, motion/video, 3D, shaders, campus navigation, AI production, debate, research, planning, and handoff processes.
- `prompts/prompt-studio.md` and `templates/` provide reusable brief, rights, and quality evaluation patterns.
- `documentation/validation-report.md` records manual dry runs and identifies checks not performed live.
- `WORKFLOW_INDEX.md` is the entry point for the reusable non-skill assets.



- Rejected the cross-provider roc/debate-skill because its helper invokes broad autonomous CLI execution, can transmit project context, and leaves temporary response files.
- Rejected getsentry/skill-scanner because its secret scan can print the detected secret-bearing source line.
