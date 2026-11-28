# Decision debate workflow

Use when there are two or more credible options and the consequences matter. Do not invoke for routine choices. This process can be done with actual subagents when available and useful, or sequentially as separate reasoning passes.

1. Write the decision, constraints, success criteria, reversibility, and decision owner.
2. Ask each side to make its strongest case using the same criteria and known evidence.
3. Ask an adversarial reviewer to find failure cases, hidden costs, and evidence that would change the recommendation.
4. Verify consequential factual claims against primary sources; label assumptions and unknowns.
5. Compare options in a short table: fit, cost/maintenance, risk, reversibility, and evidence confidence.
6. Recommend an option and explain what new evidence would reverse the choice.
7. Stop after one challenge/revision round unless a material contradiction remains.

Do not call external model CLIs or transmit project context to another provider unless the user authorizes that exact transfer. The installed `argue` skill is only for user-requested debates; no multi-provider debate service is configured by these docs.
