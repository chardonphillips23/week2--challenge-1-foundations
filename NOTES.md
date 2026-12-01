# Week 2 Foundations Notes

## Skill Run (`env-setup`)
- **Prompt / command used:** `Use the env-setup skill to check my local environment readiness in this repo.`
- **Summary of what the agent did:** Checked `/Users/cjphillipspc/codeplatoon/w2-foundations` and git status, checked `python3` and `git` versions, inspected `.env`/`.env.example` presence and ignore status without exposing secret values, and summarized readiness.
- **Tool call approvals:** [State whether you approved any prompts—e.g., "Approved read/command tool calls prompted by Antigravity."]

## Hook Tests (`PreToolUse` on `run_command`)
- **Denied command attempt:** Tried running a destructive `rm` command via the agent; the hook returned a deny decision (`{"decision":"deny","reason":"Blocked destructive rm command by PreToolUse hook."}`) and prevented execution.
- **Allowed safe command:** Ran `python3 --version` (or `ls`) through the agent; the hook returned `allow` and the command completed normally.
- **Dry-run stdin output:**
  - `rm -rf /tmp/test` -> `{"decision":"deny","reason":"Blocked destructive rm command by PreToolUse hook."}`
  - `python3 --version` -> `{"decision":"allow","reason":"Command passed safety check."}`

## Permissions
- **Deny:** Destructive `rm` shell commands (via `PreToolUse` hook) and reading/exposing `.env` or secret files.
- **Ask:** Git push/remote or state-changing commands where confirmation is helpful.
- **Allow:** Workspace file inspection/edits and safe read/version commands (such as `ls`, `git status`, `python3 --version`).
- **Deny-first evaluation:** When permission rules conflict, `deny` always wins first so restricted operations and sensitive files are blocked regardless of any matching `allow` or `ask` rule.

## Detection pass

Slop: none

Drift: none

Hallucination: none

One fix I would make next time: [Add one concrete improvement, e.g., "Tighten the command matcher so chained commands like 'ls && rm -rf foo' are also caught cleanly."]
