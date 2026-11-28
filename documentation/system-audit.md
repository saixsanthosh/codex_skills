# System audit

Audit date: 2026-11-28 (Asia/Calcutta)

## Environment

- Microsoft Windows 11 Home Single Language, build 26300.
- Codex desktop package `26.1120.6357.0`; bundled CLI reports `codex-cli 0.171.0-alpha.13.2`.
- User-global skill root: `C:\Users\saisa\.agents\skills`.
- Codex user instructions: `C:\Users\saisa\.codex\AGENTS.md`.
- Codex user config exists at `C:\Users\saisa\.codex\config.toml`; observed MCP config identifiers were `node_repl` and its nested `env` table. Values were not copied to this report.
- Codex plugin cache contains 165 `SKILL.md` files; those system/plugin skills are managed separately from the 130 user-global skills cataloged here.

## Tooling signals

- Git 2.56.0; repository remote `https://github.com/saixsanthosh/codex_skills.git`; remote main matched local commit `a32b1a5aa175e769815c59e67dddc0b6bc8e44ff` at the start of this documentation completion pass.
- GitHub CLI 2.104.0 is installed, but `gh auth status` is unauthenticated. Public Git fetch works; push status is reported after the current commit check.
- Node.js 24.20.0 / npm 11.19.0; Python 3.13.17 / pip 26.2.2. pnpm is present in the Codex runtime. Docker and uv are not on PATH; yarn is not on PATH.
- Blender and ComfyUI were not found on PATH, in Start apps, or in the checked uninstall registry entries. This is an inventory signal, not proof no portable copy exists elsewhere.
- No matching Blender, ComfyUI, Adobe, Figma, DaVinci Resolve, Unity, Unreal, Godot, GIMP, or Inkscape app entry was found in the checked app inventories.

## Skill inventory

The Skills CLI listed 130 user-global skill folders after installation; each source and commit is recorded in `MANIFEST.json`. 106 are mirrored with license notices and 24 remain local-only because redistribution terms are not verified. Desktop, Downloads, and Documents scans found no `SKILL.md` files or skill-named folders to recover; see `desktop-cleanup-report.md`.

No model, application, package, MCP server, API key, or service configuration was added in this continuation. Credentials from the attached brief were not used or copied.

## Limits

This report is a scoped skills/tooling audit, not a complete forensic inventory of every installed application, scheduled task, process, startup entry, or project directory. Existing config values and credential stores were not printed.
