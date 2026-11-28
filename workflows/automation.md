# Automation

1. Describe the repeatable task, its inputs, outputs, owner, and failure cases.
2. Identify whether any step sends messages, spends money, changes access, deletes data, or publishes content.
3. Automate read-only and reversible steps first.
4. Use browser automation for task-scoped interactions; no persistent Record & Replay tool is available.
5. Add a human checkpoint before consequential or irreversible actions.
6. Keep credentials in approved secure storage; never record or log secrets.
7. Test with non-sensitive sample data and inspect logs.
8. Document how to stop, recover, and audit the automation.
