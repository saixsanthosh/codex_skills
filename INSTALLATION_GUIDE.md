# Installation and reuse

## Current Windows installation

Codex discovers user-global skills from:

%USERPROFILE%/.agents/skills

The central source library is:

%USERPROFILE%/Projects/codex_skills

The global instruction file is:

%USERPROFILE%/.codex/AGENTS.md

The 24 local-only entries are already installed globally. They are not mirrored here because complete redistribution terms could not be verified.

## Install a skill from the GitHub mirror

After this repository is created and authenticated, install one skill at a time with the supported Skills CLI:

    npx skills add https://github.com/<owner>/codex_skills.git --skill <skill-name> --agent codex --global --full-depth --yes

Replace <skill-name> with the exact name in SKILL_INDEX.md. Review the pinned source/ref and SECURITY_AUDIT.md first. Do not install every skill into each project.

If the CLI cannot discover the nested category path, inspect its list/full-depth help and confirm discovery before installing. Do not overwrite an existing skill with a different source or version without review.

## Update procedure

1. Identify the requested skill and its current source/ref in MANIFEST.json.
2. Fetch the new upstream commit without executing its scripts.
3. Compare the complete skill tree and inspect SKILL.md, scripts, installation instructions, dependencies, and external requests.
4. Verify license terms and retain the complete notice.
5. Run the security review in SECURITY.md; reject suspicious changes.
6. Update the mirrored files, pin, hashes, index, and changelog together.
7. Install only after review, using the Skills CLI. Do not enable hooks or install project dependencies unless the user explicitly asks.
8. Run scripts/audit-global-skills.ps1 and verify the CLI can discover the skill.

No automatic upstream updates are configured. Review every update manually.

