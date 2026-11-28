# Merge And Conflict Policy

Use this policy when integrating results from subagents, separate threads, or parallel worktrees.

## Acceptance Criteria

Accept a delegated result only when:

- It addresses the assigned objective.
- It stays within its declared scope.
- It does not revert user changes or unrelated work.
- It includes enough evidence to review the claim.
- It either passes validation or clearly explains why validation could not run.

Reject or revise a result when:

- It edits outside ownership without justification.
- It introduces broad formatting churn.
- It changes public behavior beyond the user request.
- It depends on unverified assumptions.
- It conflicts with a higher-priority instruction, repository convention, or security boundary.

## Conflict Resolution

Resolve conflicts in this order:

1. System, developer, and host tool instructions.
2. User request and latest user direction.
3. Repository tests, type checks, and documented contracts.
4. Existing local patterns.
5. Simpler implementation with lower blast radius.

If two agents propose incompatible approaches, compare:

- Which one better satisfies the original request.
- Which one has stronger evidence.
- Which one touches fewer shared interfaces.
- Which one is easier to validate and roll back.

Ask the user only when the remaining decision is product-level, irreversible, or outside the available evidence.

## Integration Checklist

Before final delivery:

- Inspect changed files or artifacts.
- Confirm no delegate left background processes or open sessions that matter.
- Run focused tests for each changed area.
- Run one integrated check when practical.
- Summarize accepted and rejected delegate contributions.

## Final Reporting

Report coordination without dumping raw transcripts.

Good:

```text
Used one explorer for test coverage and one reviewer for security. Integrated the test fixture update, rejected the broader auth refactor because it was outside scope, and verified with npm test.
```

Avoid:

```text
Agent A said..., Agent B said..., here are all prompts and intermediate messages...
```
