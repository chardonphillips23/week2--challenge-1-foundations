# Week 2 foundations notes

Project path: ~/codeplatoon/w2-foundations
Why a harness matters (one sentence): A project harness keeps agent rules, skills, and hooks versioned inside the repo so the setup is repeatable and reviewable instead of trapped in chat history.
Skill name: check-local-stack
Hook name:
Permission rules I set: Denied File reads for .env, .env.*, and ~/.ssh, and kept risky terminal commands on Ask/Deny. Deny is checked before Allow so a broad Allow rule can never accidentally override a hard safety block.
Real-world use for a skill: Running a repeatable pre-merge release checklist or verifying a teammate's local dev environment.
Real-world use for a hook:

## Lesson 2 Results
- Prompt used: /check-local-stack
- Followed skill steps: Yes, it checked Python (3.13.13), psql (17.12), and pg_isready on port 5432, summarized what was ready, and did not install packages.
- Failed commands: None.
- Why a file-backed skill beats pasting into chat: A file-backed skill lives in Git so everyone on the team gets consistent, repeatable agent behavior instead of losing instructions in chat history.
