# Delegation Patterns

Use these patterns only when they match the task. Prefer fewer agents with better boundaries.

## Exploration Fanout

Use for unfamiliar codebases, large repositories, logs, or documents.

- Lead: Define the question and inspect the highest-risk path.
- Explorer A: Find architecture, entry points, and relevant files.
- Explorer B: Find tests, fixtures, and existing behavior.
- Explorer C: Find risks, edge cases, security boundaries, or migration constraints.

Expected output:

- Direct answer to the assigned question.
- File paths and line references where possible.
- Confidence level and unresolved questions.
- No code changes unless explicitly requested.

## Disjoint Implementation Slices

Use when changes can be separated by ownership.

Good splits:

- Backend API vs frontend UI vs tests.
- Parser implementation vs CLI wiring vs docs.
- Service A vs service B.
- Migration script vs validation tests.

Bad splits:

- Multiple workers editing the same component.
- One worker changing a public interface while another depends on guessing it.
- Workers sharing generated files, lockfiles, or broad formatting changes.

Expected output:

- Files changed.
- Behavior changed.
- Tests run.
- Known integration assumptions.

## Independent Review Passes

Use when correctness matters or the change is risky.

Suggested reviewers:

- Correctness reviewer: logic, edge cases, regressions.
- Security reviewer: trust boundaries, injection, authz/authn, secrets, unsafe IO.
- Test reviewer: missing coverage, brittle tests, fixtures, CI risk.
- Product reviewer: user-facing behavior, copy, accessibility, workflow coherence.

Expected output:

- Findings first, ordered by severity.
- Evidence and reproduction steps.
- No speculative issues without concrete impact.

## Research Comparison

Use when the task requires choosing among options.

Assign each agent one approach or source family. Ask for:

- Best case.
- Failure modes.
- Cost and operational burden.
- Evidence quality.
- Recommendation with confidence.

Lead agent compares tradeoffs and makes the final recommendation.

## Thread-Based Collaboration

Use separate threads when work needs isolation, long-lived context, or independent worktrees.

Good uses:

- Create one thread per implementation branch.
- Create one thread for research while the lead continues code work.
- Create one review thread that inspects a prepared diff.

Include in each thread prompt:

- The parent objective.
- The exact deliverable.
- Repository or artifact scope.
- Whether the thread may edit files.
- The handoff artifact, such as branch, commit, patch path, worktree path, file path, thread URL, or report-only.
- How the result should be reported back.

Do not assume separate threads can see each other's state unless the host environment explicitly supports it.
