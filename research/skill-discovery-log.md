# Skill discovery and audit log

Date: 2026-11-28. Search sources included skills.sh, the Vercel Skills CLI/catalog, OpenAI skills and plugin repositories, Anthropic skills, GitHub, Scenario Labs, Trail of Bits, K-Dense scientific-agent-skills, Blender skill collections, and the user-named agent/debate repositories. Discovery was broad but is not an exhaustive crawl of the internet.

## Installed at pinned commits

| Skill | Source @ commit | License | Decision |
|---|---|---|---|
| prompt-optimizer | getsentry/skills @ a582c51ee29d0f35e6ac321340796f77d43da733 | Apache-2.0 | APPROVED |
| property-based-testing | trailofbits/skills @ 149d7b21f4067765b82e67029730b42d228ef4b4 | CC-BY-SA-4.0 | APPROVED |
| agentic-actions-auditor | trailofbits/skills @ 149d7b21f4067765b82e67029730b42d228ef4b4 | CC-BY-SA-4.0 | APPROVED WITH RESTRICTIONS |
| geopandas | K-Dense-AI/scientific-agent-skills @ c21d13b3cc2894680229ba9959a53281acb9200e | MIT | APPROVED WITH RESTRICTIONS |
| geomaster | K-Dense-AI/scientific-agent-skills @ c21d13b3cc2894680229ba9959a53281acb9200e | MIT | APPROVED WITH RESTRICTIONS |

Every installed skill bundle was inspected before install, copied globally with the supported Skills CLI, and mirrored with its complete upstream license. CLI telemetry was disabled. No candidate helper was executed and no runtime dependencies were installed.

## Not installed

- `TenWalk/multi-agent-coordinator-skill`: duplicate of the installed `multi-agent-coordinator`.
- `LetheChen/adversarial-review`: already installed and mirrored.
- `aroc/debate-skill`: REJECTED; invokes another model's CLI with broad autonomous flags, may send project context externally, leaves a response temp file, and assumes a POSIX shell.
- `getsentry/skill-scanner`: REJECTED; its secret detector emits source lines in JSON evidence and scans only shallow subsets; it also expects PyYAML.
- `scenario-labs/skills`: largely overlaps 14 installed Scenario skills; no bulk import. Scenario actions can have remote write or billing effects.
- `EL4CTEO/blender-skills`: not installed. The supplied installer recursively removes destination directories with matching names; recipes depend on sibling packs and many helpers were not exhaustively audited. Blender is not detected on this host.
- Anthropic `algorithmic-art` and `canvas-design`: not installed because their bundled templates hardcode Anthropic-branded creative direction and can override a project brief. No other Anthropic media skill was promoted based only on directory listing.
- GitHub `openai/skills` is deprecated according to its own README; current Codex examples are in `openai/plugins`. No unlicensed local-only content was redistributed.

## User-provided credentials

The attached request contains plaintext Higgsfield API credential values. They were not used, copied, or added to any repository. Rotate/revoke them because they were included in the attachment.

## Resource references reviewed for the completion pass

Primary/current references checked: W3C WCAG 2.2; MDN WebGPU API (limited availability note); Three.js documentation; Blender documentation; MapLibre GL JS documentation; MCP documentation and official registry; Openverse API; and Poly Haven license terms. Links and per-resource review boundaries are in `documentation/resource-and-mcp-inventory.md`. The design galleries, component catalogs, font/icon directories, and asset marketplaces listed there are discovery leads, not full repository/security/license audits. No resource was installed or connected in this pass.
