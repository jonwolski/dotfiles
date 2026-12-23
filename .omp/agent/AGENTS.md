# Subagent routing

Superpowers skills (subagent-driven-development, requesting-code-review) and ad-hoc task calls name a model tier; in omp, choose the agent for that tier. Models are bound to agents in config.yml; never name a model.

| Superpowers tier | omp agent |
|---|---|
| Cheapest | `task` (implementer), `sonic` (single-file mechanical fix), `scout` (read-only search) |
| Standard / mid | `implementer-mid`, `reviewer` |
| Most capable | `final-reviewer` |

- `task` gets only plan tasks whose plan text contains the complete code to write (transcription plus tests), or single-file mechanical work. Everything else — prose-described tasks, multi-file/integration work, debugging — goes to `implementer-mid`.
- Every per-task review and scoped re-review goes to `reviewer`, never to `task` or `scout`.
- BLOCKED from `task` because the task needs more reasoning, or fix-loop rounds 4-5: dispatch `implementer-mid`.
- The final whole-branch review goes to `final-reviewer`.
- Treat `scout` reports as leads to verify, not conclusions.
