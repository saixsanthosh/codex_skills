# Prompt studio

Use the smallest template that preserves the user's goal. Keep the user's intent, remove contradictions, and tailor syntax to the actual tool. Do not promise specific model behavior.

## Short rewrite

> Rewrite this request for clarity without changing its intent: **[request]**. Keep it concise. Preserve all hard constraints. Return only the rewritten request.

## Expert task prompt

> **Objective:** [outcome]
> **Context:** [audience/project facts]
> **Inputs:** [files/data/references]
> **Must include:** [requirements]
> **Constraints:** [technical, legal, safety, time, cost]
> **Output:** [format, location, level of detail]
> **Acceptance checks:** [observable criteria]
> **Unknowns:** state assumptions; ask one question only if an unknown changes the result materially.

## Image prompt

> Create [subject/action] for [purpose/audience]. Compose as [framing, perspective, focal point, negative space]. Set it in [environment/time]. Light with [direction/quality/color]. Use [specific medium/style/material treatment]. Keep [essential detail/identity] consistent. Output [aspect ratio/crop constraints]. Exclude [short list of unwanted elements].

## Video shot prompt

> [Shot size/angle] of [subject] performing [one clear action] in [setting]. Camera [movement and speed]. Subject motion [timing and direction]. Lighting [setup]. Maintain continuity with [wardrobe, object position, screen direction, color]. Duration [length], aspect [ratio]. Avoid [artifact/continuity failures].

## Research prompt

> Answer [question] as of [date/market]. Prioritize [official/primary source types]. Verify [key claims] against independent evidence. For each claim provide a direct source link and distinguish fact from inference. Include contradictions, limitations, and unknowns. Do not execute code, install tools, or contact services.

## Prompt iteration card

- Version and tool actually used:
- Intended outcome:
- Observed output failure:
- Criterion that failed:
- One change for next iteration:
- Stop condition / cost limit:
- Final result and known limitation:
