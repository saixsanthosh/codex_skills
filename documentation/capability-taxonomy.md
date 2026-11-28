# Capability taxonomy

This map describes what the present Codex environment can guide or assist with, based on the 130 user-global skills, the separately managed system/plugin skills, and tool namespaces visible in the current desktop session. “Strong” means there are several directly relevant skills or workflows. It does not mean a desktop application, paid entitlement, package, or domain runtime is installed. “Partial” means guidance exists but implementation depends on tools or expertise not represented by a dedicated installed skill. Recheck availability for each project.

| Domain | Coverage | Relevant user-global skills / session tools | Known gap or boundary |
| --- | --- | --- | --- |
| 01 Creative direction and art direction | Strong | `frontend-design`, `frontend-design-direction`, `web-visual-direction`, `design-review`, `impeccable`, `scenario-inspiration` | Use a project brief and references; avoid treating examples as a finished direction. |
| 02 UI/UX and product design | Strong | `ui-design`, `accessibility`, `responsive-ui-qa`, `gestures`, `prototype`, `design-review`; Figma and Mobbin tools surfaced in session | Research and usability findings need real users or supplied evidence. |
| 03 Website design and frontend | Strong | `frontend-design`, `frontend-ui-engineering`, `nextjs`, `typescript`, `shadcn`, `webapp-testing`, `technical-seo-discovery` | Framework choice and dependencies remain project-specific. |
| 04 Web animation and motion | Strong | `animate`, `choreograph`, `animation-performance`, `product-motion-design`, `improve-animations`, `review-animations`, `remotion-*` | Browser inspection and reduced-motion validation still need to be performed in the project. |
| 05 Graphics and visual production | Strong | `imagegen`, `scenario-image`, `scenario-image-editing`, `scenario-brand-kit`, Adobe, Canva, Picsart, Magnific tools surfaced in session | Some tools may require account access, credits, or user-supplied assets. |
| 06 3D design and 3D art | Partial | `scenario-3d`, `threejs-*`, session 3D conversion tool, Remotion scene/3D plugin skills | Blender and other native 3D applications were not detected in the system audit; no Blender skill bundle was installed. |
| 07 Shaders, creative coding and realtime graphics | Partial | `threejs-web`, `threejs-performance`, Figma shader skill/tool surface, `web-visual-direction` | No dedicated GLSL/HLSL/WebGPU specialist skill or local shader runtime is recorded. WebGPU browser support must be checked per target. |
| 08 Video production and editing | Strong | `remotion-*`, `scenario-video`, `scenario-video-assembly`, Adobe and Runway tools, HeyGen skills/tools | Generation/editing may incur service limits or cost; confirm account and export rights before use. |
| 09 After Effects and motion graphics | Partial | `motion-design`, `animate-design`, `motion-graphics`, `edit-footage`, `motion-*` plugin skills | After Effects itself was not detected; workflows are transferable guidance, not an installed AE integration. |
| 10 Branding and identity | Strong | `scenario-brand-kit`, `visual-style`, `visual-styles`, `frontend-design-direction`, `copywriting`, `scenario-consistency` | Trademark clearance and font/image licensing require case-specific checks. |
| 11 Typography | Strong | `better-typography`, `critique-typography`, `adobe-fonts` skill/tool surface, MyFonts tool surface | A font search result is not a license; verify the exact family, weights, and intended use. |
| 12 Image generation and editing | Strong | `imagegen`, Scenario image/edit skills, Adobe Firefly and Magnific skill/tool surfaces, OpenArt/Picsart tools | Respect model terms, privacy, likeness, and usage rights; no model weights were downloaded. |
| 13 Audio and sound design | Partial | `scenario-audio`, `speech`, `transcribe`, Adobe audio cleanup, HeyGen voice skills | External processing may send media to a service; review sensitivity and consent before upload. |
| 14 GIS, maps and navigation | Partial | `geopandas`, `geomaster`, `remotion-maps`, MapLibre reference links | GIS Python packages and map services are not installed/configured by this library. Check data licenses, attribution, and sensitive-location handling. |
| 15 Figma and design-tool automation | Strong | Figma skill/tool surface, `frontend-design`, `figma-*` system/plugin skills, `tldraw` | Tool availability is session-dependent and does not establish account authorization for every operation. |
| 16 Creative presentations | Strong | `frontend-slides`, bundled `presentations` capability | PDF export helpers may install dependencies; inspect and authorize before using them. |
| 17 Creative marketing and advertising | Strong | `copywriting`, `competitors`, `competitor-profiling`, `cro`, `pricing`, `signup`; Adobe/HeyGen/Runway creative tools | Validate claims, audience research, and legal/brand constraints before publication. |
| 18 Game development | Partial | `scenario-game-assets`, `threejs-*`, `scenario-sprite-animation` | No Unity, Unreal, or Godot installation was detected; no engine-specific skill family is indexed. |
| 19 Architecture and spatial design | Partial | `scenario-3d`, `geomaster`, `geopandas`, `threejs-*` | No dedicated architectural CAD/BIM skill or CAD application was detected. Do not treat visual mockups as engineering documentation. |
| 20 AI agents and automation | Strong for planning; partial for execution | `multi-agent-coordinator`, `adversarial-review`, `argue`, `prompt-optimizer`, `find-skills`, `composio` | Agent delegation is task-dependent. The Composio CLI is unauthenticated; no scheduled automation or new MCP server was configured. |
| 21 Backend, database and full stack | Partial | `api-and-interface-design`, `nextjs`, `typescript`, `tanstack-query`, `zod`; Supabase tool surface | No dedicated broad backend/database skill family beyond these; connector operations require explicit project authorization. |
| 22 Testing and quality | Strong | `test-driven-development`, `property-based-testing`, `vitest`, `playwright-*`, `webapp-testing`, `find-bugs`, `code-review-and-quality`, `accessibility` | Testing is only complete when the project’s actual checks are run and results recorded. |
| 23 Research and intelligence | Partial | `find-skills`, `competitor-profiling`, `prompt-optimizer`, search service, GitHub tool surface | Research workflows require current source checking and explicit citations for consequential claims. |
| 24 Documentation and project management | Strong | `handoff`, `grill-me`, `multi-agent-coordinator`, `better-writing`, `pdf`, `documents`, `presentations` | Keep project-specific memory in the project; do not store secrets in reusable notes. |

## How to use this map

1. Identify the project's domain and whether it needs a local application, service account, or runtime.
2. Search `SKILL_INDEX.md` and read only the relevant skill instructions.
3. Select one matching workflow from `workflows/` and the relevant role card from `agents/roles/`.
4. Verify the actual tool surface in the active Codex session; this map is not an entitlement or installation check.
5. If a gap matters, research and audit a candidate before adding it. Record a “no dedicated skill” gap instead of claiming coverage.
