# Troubleshooting

## Skill missing from Codex

- Confirm the directory is under %USERPROFILE%/.agents/skills/<skill-name>.
- Confirm it contains SKILL.md with name and description frontmatter.
- Run scripts/audit-global-skills.ps1.
- Refresh the Codex session if discovery metadata was loaded earlier.

## Skills CLI cannot discover a nested skill

- Inspect npx skills add --help.
- Use --full-depth and the exact name from SKILL_INDEX.md.
- Check the source path and immutable ref in MANIFEST.json.
- Do not overwrite an existing skill without comparing sources and hashes.

## Authentication required

Complete sign-in in the service's own browser/terminal flow. Never send tokens to chat or commit them. Verify status with the service's read-only identity command.

## Helper or workflow fails

Inspect the helper source, error output, working directory, and permissions. Do not install dependencies or retry a destructive/external operation blindly. Report which checks ran and which did not.

