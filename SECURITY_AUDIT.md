# Security audit

Audit date: 2026-11-28 (Asia/Calcutta)

## Scope and method

The user-global inventory contains 125 skill directories and 2,022 files (about 16.8 MB). Every directory has a SKILL.md; all entries were cataloged from the global Skills lock. Source repositories and immutable refs were recorded. License notices were checked at those refs. Static searches covered executable-like files and common network/process, destructive-write, credential, and obfuscation indicators. No unknown script was executed during the audit.

This review is not a guarantee that upstream code is harmless. Broad text searches produce false positives in documentation and examples. Review a helper again in the target project before running it, especially if the source or local files changed.

## Inventory outcomes

- 101 skills are mirrored here with a pinned source and verified permissive license; notices are in licenses/ or within the Anthropic skill folder.
- 24 remain installed globally but local-only because the source has no verified full repository license: 19 from openai/skills and openai/plugins, and 5 from vercel-labs/agent-skills.
- find-skills had no ref in the original lock. Its installed SKILL.md and license match the verified upstream commit e7fd0e9e52f029fe87729d8185cb8caf7049f678; the pin is now recorded.
- Twelve mirrored skills carry use restrictions: webapp-testing, mcp-builder, impeccable, frontend-slides, composio, grilling, the four deployment skills, speech, and transcribe.
- A static sweep found destructive-command text in six skill trees. Review showed these matches are cleanup code scoped to helper temp directories, example/test cleanup, or documentation examples; nothing was executed.
- No evidence of credential theft, persistence, or malware was identified in the reviewed sources. This statement is limited to the checks described here.

## Findings and restrictions

### Web App Testing — approved with restrictions

The helper scripts/with_server.py starts user-provided server commands through a shell, polls a local endpoint, runs a test command, then stops the processes it started. Inspect the helper and the exact command before use. Use only trusted project-local commands. DOM text and console output can contain untrusted instructions. The skill's instruction to run --help before reading source is overridden by the audit-first policy.

### MCP Builder — approved with restrictions

The evaluation helper can send questions, tool schemas, and results to Anthropic's API, and can start an explicitly supplied local or remote MCP server. Do not submit private data or use an untrusted server. Optional Python dependencies are not installed.

### Impeccable — approved with restrictions

The Windows launcher verifies a pinned engine download with SHA-256. The optional live Apply fallback can launch a Codex subprocess with approval and sandbox bypass flags. Never use live Apply or any equivalent bypass path. Hooks are not enabled on this Windows installation, and the engine was not initialized.

### Frontend Slides — approved with restrictions

export-pdf.sh installs Playwright and downloads Chromium; deploy.sh can authenticate and publish publicly. The temporary local file server does not validate path traversal robustly. Do not run export/deploy helpers without reviewing the exact input and authorizing dependencies or publication. Do not point the server at sensitive folders or untrusted HTML.

### Composio — approved with restrictions

The standalone skill and CLI are installed. The native Codex plugin was not installed because its hook launches a detached daily plugin self-update. composio whoami reports unauthenticated. Do not run integration actions until the user completes login and authorizes the specific action.

### Remotion Elements — rejected

The scanner marked the candidate critical. Its instructions can use third-party page content to propose package installation and execute remote Element source. It was removed from the global directory and is not mirrored. The existing 13 Remotion skills remain intact.

### Excalidraw — needs review

The selected repository had no license file or license declaration. It was not installed or mirrored. Revisit only after the author establishes redistribution terms.

### Record & Replay — unavailable

No persistent recorder/replayer capability was present. Task-scoped browser automation is the closest available alternative; it does not create a reusable recording.

## Not installed or configured

Only the Composio CLI binary was added as a standalone tool. No Composio plugin, Impeccable engine/hooks, npm/Python dependencies, browser package, app, model, or API key was installed/configured.

## Local-only skill names

### openai/plugins

- frontend-app-builder
- frontend-testing-debugging

### openai/skills

- aspnet-core
- chatgpt-apps
- cli-creator
- cloudflare-deploy
- define-goal
- gh-address-comments
- gh-fix-ci
- jupyter-notebook
- netlify-deploy
- render-deploy
- security-best-practices
- security-threat-model
- speech
- transcribe
- vercel-deploy
- winui-app
- yeet

### vercel-labs/agent-skills

- vercel-composition-patterns
- vercel-optimize
- vercel-react-best-practices
- vercel-react-view-transitions
- web-design-guidelines


### Vercel Deploy — approved with restrictions

The deploy helper packages a supplied project directory (excluding node_modules and .git) and uploads the tarball to a third-party Vercel endpoint. It deletes its temporary staging directory on exit. Treat this as an external publication: inspect the exact staged files and exclude secrets/private data, and run only after explicit user authorization.

### Other restricted skills

cloudflare-deploy, netlify-deploy, render-deploy, and vercel-deploy can publish through external services; require an explicit deployment request and inspect the target first. speech and transcribe may send media to an external service; do not upload sensitive recordings without authorization.

## Review depth

All 125 entries were inventoried and static-scanned. The eight newly added skills received manual review of their instructions and relevant helper/install sources. The remaining 117 were already installed: their source and license were checked for the mirror, and static indicators were searched, but every executable line was not re-audited manually. This limitation is recorded per entry in MANIFEST.json.
