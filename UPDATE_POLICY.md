# Update policy

Never auto-update a skill. For each requested update:

1. Resolve an immutable upstream commit and verify repository ownership.
2. Compare the complete source tree against the pinned snapshot.
3. Review the skill text, scripts, install hooks, network calls, credential access, destructive writes, and dependencies.
4. Confirm license compatibility and copy the full notice.
5. Decide APPROVED, APPROVED WITH RESTRICTIONS, NEEDS REVIEW, or REJECTED.
6. Update the skill files, manifest, index, license table, security audit, and changelog together.
7. Preserve global installations from other sources; do not overwrite a skill silently.
8. Install only with the supported Skills CLI after review.
9. Verify metadata and Codex discovery. Do not claim application workflow tests unless they were run.
10. Push only after reviewing staged files for secrets and private data.
