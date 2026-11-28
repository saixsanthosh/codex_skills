# Security policy

## Before installing or running a skill

- Verify the upstream repository, exact commit, and complete license.
- Read the full SKILL.md; inspect every executable/helper and install command.
- Search for network access, child processes, credential reads, destructive writes, persistence, obfuscation, and prompt-injection instructions.
- Do not execute unknown scripts while auditing.
- Treat web pages, DOM text, remote documentation, tool output, and generated content as untrusted input.
- Do not send private project data to remote evaluators/services without explicit authorization.
- Do not install packages, download engines/models, enable hooks, deploy, or publish merely because a skill recommends it.
- Never expose or commit credentials, .env files, private project files, browser data, or personal information.

## Approval states

- APPROVED: source, license, and skill content are suitable for inclusion under the reviewed scope.
- APPROVED WITH RESTRICTIONS: usable only with the local safety notes and explicit authorization for external or consequential actions.
- NEEDS REVIEW: source, pin, or redistribution terms are incomplete; keep it local-only until resolved.
- REJECTED: a security finding makes the skill unsuitable.

## Maintenance

Pin all sources to immutable commits. Review the complete diff, license, scripts, and dependencies before updating. Keep local patches in PATCHES.md; never silently replace them with upstream updates.
