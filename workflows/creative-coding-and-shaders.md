# Creative coding and shader workflow

1. Translate the visual idea into a controllable system: inputs, parameters, motion, interaction, color space, and output target.
2. Choose the host first (Canvas, SVG, WebGL, WebGPU, Three.js, or another verified runtime). Confirm browser/device support and project dependencies before implementation.
3. Make a small static prototype; validate coordinate space, color, scale, and readability before animation or complexity.
4. Add motion/interaction in separable steps. Keep a reduced-motion or non-GPU fallback when the effect is part of an interface.
5. Profile realistic target devices; cap iterations, texture resolution, and expensive fragment work; check resource cleanup and context loss behavior.
6. Review output at target sizes and check keyboard/assistive access if the canvas conveys information or controls.
7. Record algorithm, parameters, target API/version, performance observations, and fallback.

This repository has no dedicated GLSL/HLSL skill or shader runtime recorded. Use the official WebGPU/Three.js references in `documentation/resource-and-mcp-inventory.md`; verify all API claims against the target version.
