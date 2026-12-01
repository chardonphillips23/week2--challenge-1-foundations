# Week 2 Foundations: Skills, Hooks, and Permissions

## What Is a Skill?
A skill is a reusable set of workflow instructions stored in a `SKILL.md` file with YAML frontmatter that guides the AI agent through a specific task—such as checking local environment readiness—in a consistent order.

## What Is a Hook?
A hook is a deterministic script bound to a lifecycle event like `PreToolUse` that runs automatically when a matching tool is called. For `run_command`, it reads JSON input, checks the command against safety rules, and returns an allow or deny decision.

## How Permissions (`allow`, `ask`, `deny`) Work When Rules Conflict
Deny rules take priority over allow and ask rules so blocked commands or sensitive paths cannot be executed even if a broader allow rule exists. Actions that are not denied either run automatically (`allow`) or prompt for approval (`ask`).
