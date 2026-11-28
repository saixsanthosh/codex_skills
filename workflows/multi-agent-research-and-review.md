# Multi-agent research and review workflow

Use this only for work large enough to benefit from independent tracks. If the host cannot create subagents, run the same roles sequentially and label each perspective.

1. **Scope:** write one question, decision, constraints, required output, time/cost limit, and what counts as sufficient evidence.
2. **Assign distinct tracks:** official docs; repositories/ecosystem; examples/alternatives; risks/security; independent verification. Give each track bounded questions to prevent duplicate work.
3. **Research:** prioritize primary sources, pin repositories/versions, capture source links and dates, and mark facts vs inference.
4. **Challenge:** ask a separate reviewer to search for counterexamples, version changes, hidden costs, license limits, security issues, and unsupported claims.
5. **Synthesize:** resolve disagreement against sources; preserve unresolved conflicts; state confidence and evidence gaps.
6. **Review actions:** before any install, data transfer, external account action, deployment, or destructive change, inspect the exact action and its effects. The research process does not grant execution permission.
7. **Deliver:** concise conclusion, evidence links, recommendation, risks, rejected alternatives, and refresh trigger/date.

## Role prompts

- **Official-source researcher:** Find vendor/specification/documentation evidence and current limits.
- **Repository researcher:** Inspect owner, activity, pinned release, license, code/install hooks, and compatibility.
- **Alternative researcher:** Compare credible alternatives against the same requirements.
- **Security reviewer:** Trace permissions, commands, network/data paths, credentials, persistence, and destructive effects without running unknown code.
- **Verifier:** Independently check the most consequential claims and search for disconfirming evidence.
- **Lead analyst:** Synthesize only after receiving evidence; flag missing responses and uncertainty.
