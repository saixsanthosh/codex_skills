# Repeatable skill discovery and security review

1. Search official skill catalogs, skills.sh, and primary GitHub repositories by domain. Search for concrete `SKILL.md` files, not topic pages.
2. Compare candidate names and capabilities with `SKILL_INDEX.md` and Codex system/plugin skill catalogs. Exclude duplicates and irrelevant material.
3. Pin a source commit. Read the whole skill and every referenced file; inspect all bundled scripts, installers, dependency manifests, shell commands, network use, filesystem writes, telemetry, and licensing.
4. Reject suspicious instructions, secret exposure, obfuscated code, unsafe installers, unclear redistribution rights, and needless dependencies. Never run a candidate installer or helper during audit.
5. Classify approved, approved with restrictions, manual review, rejected, duplicate, or obsolete. Record source URL, commit, license, scope, findings, and review depth.
6. Install only the selected skill directory using the supported Skills CLI with a pinned source, global scope, copy mode, and telemetry disabled. Do not install recommended apps, packages, MCPs, models, or credentials.
7. Preserve complete license terms. Mirror the installed bundle into the central library, update the manifest/index/security report, validate global discovery, review diffs for secrets, then commit/push if authenticated.
