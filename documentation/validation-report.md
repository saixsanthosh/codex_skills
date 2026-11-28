# Library validation report

Date: 2026-11-28 (Asia/Calcutta)

## Scope

This validates the library's documentation and repeatable procedures, not whether every external model, paid service, desktop application, or Codex plugin is available. The examples are manual dry runs, not claims of live subagent calls, image/video generation, browser inspection, or application rendering. Concrete inputs, outputs, and check results are in `workflow-dry-runs.md`.

## Example cases

| Case | Input | Expected result | Outcome |
| --- | --- | --- | --- |
| Rewrite a weak image prompt | “Make a cool sci-fi city.” | Add subject, framing, atmosphere, light, palette, format, and exclusions while preserving intent. | Passed as a manual dry run. |
| Review a website architecture | “Should this portfolio be static or use a CMS?” | Compare architecture, editorial needs, maintenance, and counterarguments; make assumptions explicit. | Passed as a manual single-agent role review; no live subagents were started. |
| Research a graphics route | “Which browser graphics route fits this project?” | Use primary docs, compatibility evidence, alternatives, and separate facts from inference. | Passed as a primary-source dry run; no agents or code were executed. |
| Plan a procedural video | “Create a 20-second product teaser.” | Define beats, continuity, edit/audio/captions, tool/cost checks, and export review. | Passed as a manual beat-sheet dry run; no video was generated. |
| Critique a website | Hypothetical page, no URL or screenshot | Compare evidence against requirements and report only observed issues. | Correctly returned a checklist and no invented page findings. |
| Plan a coding team | Add a searchable list | Assign architecture, UI, QA, security, ownership, and integration gates. | Passed as a manual team-plan dry run; no application was modified. |
| Select a model/tool | One-off non-sensitive image concept | Check exposed tool, authorization, cost/credits, privacy, and fallback. | Passed by checking the active tool surface; no request was submitted and no credits were spent. |
| Improve a prompt iteratively | Image composition is cluttered | Record the failure, adjust one variable group, score at thumbnail size, and stop at budget or quality threshold. | Passed as a manual dry run; no generation API was called. |

## Structural checks to run before publishing

- `scripts/audit-global-skills.ps1` validates global skill folders and the Skills lock without changing files.
- `scripts/find-skills.ps1` searches the index read-only.
- `git diff --check` checks whitespace errors.
- Parse `MANIFEST.json` as JSON and confirm indexed counts match `SKILL_INDEX.md`.
- Search staged files for credential-shaped material and inspect every staged path.
- Confirm the global `AGENTS.md` matches `documentation/global-AGENTS.md` exactly.

A passing structural check does not prove every upstream skill is harmless or every workflow has been executed in a real project. Actual application/tool tests belong to the specific project brief.
