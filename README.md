# claw-onboarding

A guided first-run onboarding interview for [OpenClaw](https://docs.openclaw.ai)
that gives a fresh agent a durable, safe identity before you connect it to your
email, calendar, and files.

It's an [Agent Skills](https://agentskills.io) compliant skill — portable to any
skills-compatible harness (Claude Code, Codex, OpenCode), not OpenClaw-only.

## What it does

Instead of pasting raw prompts, the user just says *"onboard me"*. The agent:

1. Interviews them one question at a time — name, voice, role, current work,
   escalation style, and hard limits — as an icebreaker, not a form.
2. Converts the answers into four identity files (`SOUL.md`, `AGENTS.md`,
   `USER.md`, `MEMORY.md`), turning soft wishes into ranked, testable rules.
3. Injects mandatory prompt-injection / external-action safety clauses into
   `AGENTS.md` **before** any email tool is connected.
4. Locks file permissions and runs a validator.
5. Introduces itself in character — the moment configuration becomes a
   colleague.

## Design philosophy

Constraints outlive aspirations. A long conversation dilutes vague guidance;
sharp absolute rules survive. `AGENTS.md` is treated as a "Three Laws" document:
ranked limits, written before the agent gets hands. See
[`references/PHILOSOPHY.md`](references/PHILOSOPHY.md).

## Install

```bash
# via ClawHub (after you publish it)
openclaw skills install AkshayKumar-KovanLabs/openclaw-onboarding-skill

# or local: copy the folder into your skills dir so SKILL.md sits at
# claw-onboarding/SKILL.md, then restart the agent host.
```

Then in chat: **"onboard me"** or **"do the setup interview"**.

## Structure

```
claw-onboarding/
├── SKILL.md                 # the procedure the agent follows
├── references/
│   ├── INTERVIEW.md         # the question bank (one at a time)
│   ├── FILE-SPECS.md        # exact required structure of each output file
│   ├── SECURITY.md          # mandatory safety clauses for AGENTS.md
│   └── PHILOSOPHY.md        # the "why", for explaining to users
├── scripts/
│   ├── finalize.sh          # sets permissions, runs verify
│   └── verify.sh            # validates files, prints JSON report
├── assets/
│   └── TEMPLATES.md         # output skeletons
├── LICENSE
└── README.md
```

## Validation

```bash
bash scripts/verify.sh    # JSON report, exit 0 if all required sections present
```

## Before you publish

- `chmod +x scripts/*.sh`.
- Optionally validate with the AgentSkills reference tool:
  `skills-ref validate ./claw-onboarding`.

## License

MIT — see [LICENSE](LICENSE).
