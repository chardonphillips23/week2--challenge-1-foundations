---
name: env-setup
description: Check local engineering tooling, repository layout, environment file safety, and test readiness for Week 2 work.
---

# Local Environment Setup Check

Follow these steps in order:

1. **Verify directory & git state:** Confirm the current working directory, active branch, and `git status`.
2. **Check core CLI tools:** Check versions for `python3`, `git`, and any project package or database tools present in the workspace without printing secret values.
3. **Inspect environment files safely:** Check whether `.env` or `.env.example` exists, confirm `.env` is ignored by Git, and never output secret key values.
4. **Summarize readiness:** Report what is ready, list any missing tools or configuration gaps, and suggest concrete next steps.
