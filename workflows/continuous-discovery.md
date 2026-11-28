# Continuous resource discovery

This is a manual, repeatable review process. It does not schedule a job, auto-download content, or modify Codex configuration.

## Triggers

- A project has a documented capability gap.
- An upstream source announces a relevant security or license change.
- A quarterly library review is due.
- A user requests a new domain or skill.

## Review cycle

1. Write the gap and expected benefit before searching.
2. Search official directories, skills.sh, and primary repositories; search for actual skill files or source packages rather than topic pages.
3. Compare candidates to `SKILL_INDEX.md`, bundled system/plugin skills, and existing workflows to remove duplicates.
4. Pin the exact source commit/release and verify ownership, activity, compatibility, and full license terms.
5. Read the skill and every referenced file; inspect scripts, installation hooks, dependencies, permissions, network access, credential use, and data handling. Do not execute unknown code.
6. Record APPROVED, APPROVED WITH RESTRICTIONS, NEEDS REVIEW, REJECTED, DUPLICATE, or OBSOLETE, with evidence and review depth.
7. Install only a reviewed, useful skill. Keep suggested applications, packages, APIs, models, and MCPs out of scope unless separately authorized.
8. Update the index, manifest, audit, license notices, change log, and relevant workflows together.
9. Validate the installed directory and global skill lock, scan the staged diff for secrets/private data, then commit and push if authorized.

## Stop conditions

Stop evaluation if source ownership is uncertain, licensing is unclear, the bundle requires unexplained privileges, code is obfuscated, prompts ask to reveal secrets or ignore user/system constraints, or safe behavior depends on executing unknown code. Keep a rejected candidate out of the global skill root.
