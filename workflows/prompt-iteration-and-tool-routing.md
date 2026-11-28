# Prompt iteration and tool routing

## Route by capability, not brand name

For each request, identify required modality, input/output format, quality bar, latency, privacy, current tool availability, credits/cost, licensing, and target hardware. Select only a tool actually exposed or installed for this task. If none fits, say which capability is missing and offer a no-install fallback. Never silently spend money, submit sensitive input, or claim a model is available without checking.

## Prompt improvement loop

1. Record the original request and must-keep intent.
2. Identify ambiguities that materially affect the output; ask one short question only when needed.
3. Rewrite with objective, context, required details, constraints, output shape, and evaluation criteria.
4. Keep separate prompt versions for distinct tool families where their input formats differ.
5. Generate a bounded sample/first pass.
6. Score against task-specific criteria, record the largest failure, and change one high-impact variable.
7. Stop when criteria are met, improvement plateaus, budget is reached, or user approval is needed.
8. Save the final prompt and only the reusable learning; do not store private data or credentials.

## Evaluation criteria

| Task | Criteria |
| --- | --- |
| Image/video | Brief adherence, composition, subject continuity, lighting, motion, text accuracy, artifact level, rights, cost |
| Website/code | Requirements, behavior, security, architecture, accessibility, responsive quality, performance, maintainability |
| Research | Source quality, freshness, claim coverage, contradiction handling, confidence, reproducibility |
| Document/design | Audience fit, hierarchy, factual accuracy, legibility, consistency, export compliance |
