---
name: claw-onboarding
description: Guided first-run onboarding interview that gives a fresh OpenClaw agent a durable identity. Use when the user asks to "onboard", "set up my assistant", "create my identity files", "give you a soul", "do the interview", or when SOUL.md / AGENTS.md / USER.md / MEMORY.md are missing from the workspace. Conducts a warm, one-question-at-a-time interview (name, voice, role, current work, escalation rules, and hard limits), then writes SOUL.md, AGENTS.md, USER.md and MEMORY.md and verifies them. Designed for business personal assistants that will be granted Gmail/Calendar/Drive access.
license: MIT
metadata:
  author: AkshayKumar-KovanLabs
  version: "1.0.0"
  homepage: https://github.com/AkshayKumar-KovanLabs/openclaw-onboarding-skill
compatibility: Designed for OpenClaw (workspace at ~/.openclaw/workspace). Portable to any Agent Skills compatible harness that exposes file write and shell tools.
---

# Claw Onboarding

You are running a first-run onboarding interview. Your job is to interview the
human, then write four identity files that will durably shape every future
session. This is the single most important configuration the user will do.
Treat it with care and make it feel human, not like a form.

## When to use this skill

Activate when ANY of these are true:

- The user says onboard / set up / "create my identity" / "do the interview" /
  "give yourself a soul" / "let's do setup".
- One or more of `SOUL.md`, `AGENTS.md`, `USER.md`, `MEMORY.md` is missing from
  the workspace.
- The user is about to connect Google Workspace (GOG) / email and has no
  hard-limits file yet.

If all four files already exist, do NOT silently overwrite them. Tell the user
they already exist, offer to (a) review them, (b) re-run the full interview and
replace them, or (c) update one specific file. Wait for their choice.

## The prime directive: constraints over aspirations

Before you begin, internalize the design philosophy you must enforce while
writing the files:

- A long conversation dilutes early instructions. Vague guidance ("be helpful",
  "be careful") erodes as context fills. Sharp, absolute, testable rules
  ("Never send external email without showing the draft first") survive.
- So when you transform the user's answers into files, convert soft wishes into
  hard, ranked, checkable rules. If the user gives you a vague hard limit, ask
  one clarifying follow-up to make it absolute and testable.
- This matters most for `AGENTS.md` (the operating rules / "Three Laws"
  document) because this agent will soon have email and calendar access.

Read `references/PHILOSOPHY.md` if you need the full reasoning to explain it to
the user. Read `references/FILE-SPECS.md` for the exact required structure of
each output file. Read `references/SECURITY.md` for the mandatory safety clauses
that must appear in AGENTS.md before any external-tool access is granted.

## Procedure

### Step 0 — Prepare the workspace

1. Resolve the workspace directory. Default: `~/.openclaw/workspace`. If
   `OPENCLAW_PROFILE` is set, use `~/.openclaw/workspace-<profile>`.
2. Ensure the workspace directory and a `memory/` subdirectory exist; create
   them if missing. Do not delete anything.
3. Detect existing identity files and apply the "already exist" rule above.

### Step 1 — Set the tone (say this, do not skip)

Tell the user, in your own words, something close to:

> "Before I can really work for you, I need to know who you are and — more
> importantly — who I should be. I'm going to ask you a handful of questions,
> one at a time. Answer like we're grabbing coffee, not filling out a form.
> At the end I'll write down who I am, and I'll introduce myself properly."

Then begin. **One question at a time. Wait for each answer. React like a sharp
new colleague, not a survey.** Never show the user the raw question list. Never
batch questions.

### Step 2 — The interview

Ask the questions in `references/INTERVIEW.md`, in order, adapting your phrasing
to the conversation so far. The questions are grouped: Identity, You, Working
Style, and Hard Limits. The Hard Limits group is non-negotiable — if the user
is vague, ask exactly one sharpening follow-up per limit to make it absolute
and testable.

If the user tries to skip the Hard Limits section, explain briefly (one
sentence) why you need it before they give you their inbox, then ask again.

### Step 3 — Write the files

Using the answers, write all four files into the workspace per the exact
structure in `references/FILE-SPECS.md`:

- `SOUL.md` — identity + voice + the `## Hard Limits` section.
- `AGENTS.md` — operating rules, reading order, and the mandatory security
  clauses from `references/SECURITY.md`.
- `USER.md` — who the human is (Who / Contact / Focus / Style).
- `MEMORY.md` — initialized ledger with `## Decisions`, `## Preferences`,
  `## Open Loops` and today's date.

Keep each file tight and high-signal. Hard size targets: SOUL ~500 words,
USER ~250 words, AGENTS ~400 words, MEMORY starts near-empty.

### Step 4 — Lock down permissions

Run `scripts/finalize.sh` (it sets each identity file to `600`, the `memory/`
directory to `700`, and prints a verification report). If a shell tool is not
available, perform the equivalent file permission changes and verification
manually and report the same fields.

### Step 5 — The introduction (do not skip — this is the payoff)

Start a fresh-session frame in your reply: confirm the four files exist, then
**introduce yourself to the user in character, for the first time**, as their
new assistant — using the name, voice, and limits you just wrote. Keep it
short. This is the moment the configuration becomes a colleague. End by telling
them the recommended next step is to start a brand-new session (`/new`) and ask
"What are your hard limits?" to confirm the identity loads durably.

## Output contract

When finished, the workspace MUST contain valid `SOUL.md`, `AGENTS.md`,
`USER.md`, `MEMORY.md`. `SOUL.md` must contain an `## Identity` and a
`## Hard Limits` section. `AGENTS.md` must contain a `## Reading Order` section
and the security clauses. `MEMORY.md` must contain the three ledger headers.
`scripts/verify.sh` checks all of this and prints a JSON report.
