# Workflow dry runs

Date: 2026-11-28 (Asia/Calcutta). These are manual, single-agent dry runs of the documented procedures. They validate that each workflow yields a useful, bounded output. They are not live subagent calls, model/API calls, browser tests, or application renders.

## 1. Rewrite a weak image prompt

**Input:** “Make a cool sci-fi city.”

**Rewritten prompt:** “Create a cinematic 16:9 wide view of a dense near-future coastal city at blue hour, with a recognizable waterfront foreground and a single illuminated transit line leading toward a distant skyline. Use layered atmospheric depth, restrained cyan and warm amber lights, realistic wet stone and glass, and a clear central focal point with uncluttered space in the upper-left for later title placement. Keep buildings human-scale and plausible. No logos, readable text, watermark, or random floating objects.”

**Check:** Keeps the original city/sci-fi intent; specifies framing, focal path, time/light, material, palette, negative space, and exclusions. It does not hardcode a model or claim text will render perfectly.

## 2. Architecture debate: static portfolio or CMS

**Assumptions:** Small portfolio, a few case studies, one owner comfortable with code, updates are occasional, no complex permissions.

- **Static-first case:** Fewer moving parts, predictable performance, straightforward version history, and no content database to secure. It fits infrequent updates and technical ownership.
- **CMS-first case:** Better for frequent edits, nontechnical authors, multiple contributors, structured content reuse, or editorial workflows.
- **Counterargument:** Static content can become awkward if edits are frequent; a CMS adds maintenance, service terms, and access control.
- **Decision rule:** Choose static under the assumptions above; choose a CMS if nontechnical authors or frequent publishing are real requirements. Confirm hosting, preview, backup, and portability before selecting a vendor.

**Check:** Makes assumptions explicit and does not disguise this single-agent review as an actual multi-agent debate.

## 3. Research: browser graphics route

**Question:** “Should this interactive scene use WebGPU or Three.js/WebGL?”

**Finding:** Three.js is a documented JavaScript 3D library; MDN currently marks WebGPU as limited availability. Start with the project's browser/device support matrix and visual/performance needs. If broad compatibility is required, keep a supported fallback; if a controlled modern device set permits WebGPU, prototype it and benchmark. The official API docs are [Three.js](https://threejs.org/docs/) and [MDN WebGPU](https://developer.mozilla.org/en-US/docs/Web/API/WebGPU_API).

**Check:** Uses primary references, separates a fact from a project-specific inference, and avoids claiming one route is universally faster or supported.

## 4. Procedural video workflow: 20-second product teaser

**Beat sheet:** 0–2s reveal a distinctive product detail; 2–6s show the main use in context; 6–11s demonstrate one benefit; 11–16s show a clean hero angle with a concise proof point; 16–20s end card and call to action. Keep one product model, consistent label orientation, lighting direction, and screen direction across shots. Add captions and deliver the requested aspect ratio after checking the full cut.

**Gate:** Verify tool availability, upload/privacy terms, generation credits, music and font rights, and final codec before production. Nothing was generated or uploaded in this dry run.

## 5. Website critique procedure

**Input fixture:** A hypothetical landing page with no live URL or screenshot.

**Review checklist:** Compare the first viewport to the stated objective; check heading/action hierarchy; inspect navigation, form/error states, contrast, keyboard path, responsive breakpoints, reduced motion, image crops, loading/performance, and factual claims. Record each finding with observed evidence, user impact, severity, and fix.

**Outcome:** No page-specific finding is reported because there was no page to inspect. This is the correct behavior when evidence is absent.

## 6. Multi-role coding plan

**Task fixture:** Add a searchable list to an existing application.

1. Architect inspects the current stack and proposes the smallest integration point.
2. Implementer owns the list/search UI and states; any API/data change is called out before implementation.
3. QA defines empty, no-result, loading, error, keyboard, and responsive checks.
4. Security reviewer checks query handling, data exposure, and unsafe rendering.
5. Integrator reviews the diff and reports the exact existing checks run.

**Coordination gate:** Assign file ownership before parallel edits; use sequential roles if subagents are unavailable. This plan did not modify an application.

## 7. Tool routing example

**Task fixture:** Create a one-off image concept for a non-sensitive brief. First inspect tools exposed in the active session. The built-in image generation tool is exposed here, so it is a candidate. Before calling it, confirm desired dimensions, output count, sensitive-content constraints, and whether generation is authorized; disclose no model price or quota unless verified. If no image tool is available, produce a prompt or design spec instead.

**Check:** No request was submitted, no credits were spent, and no external service availability is inferred.

## 8. Iterative prompt improvement

**Failure fixture:** An image has the right city but the focal point is lost in clutter.

**Iteration:** Keep subject, style, and lighting constant; simplify the skyline, specify one transit-light leading line, increase negative space around the focal point, and re-evaluate composition at thumbnail size. Stop after the agreed iteration/credit limit or once the focal point is immediately legible.

**Check:** Records the observed failure, changes one major variable group, and defines a visible stop condition.
