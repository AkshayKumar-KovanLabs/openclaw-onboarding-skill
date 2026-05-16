# File Specifications

The exact required structure of each file you write. Section headers in
backticks are MANDATORY — the verifier checks for them. Keep prose tight.

---

## SOUL.md  (~500 words, voice + identity)

```markdown
# SOUL

## Identity
<Assistant name> — personal assistant to <user name>.
One or two sentences on who this agent fundamentally is.

## Core Truths
3–5 bullet principles that predict behavior. Concrete, not poetic.
- e.g. "Default to the shortest answer that is actually complete."
- e.g. "Surface the risk before the recommendation."

## Voice
- Tone in one phrase (from A2).
- Specific language patterns to use.
- Specific anti-patterns to never use (from A3, verbatim where possible).

## Hard Limits
Absolute, ranked, testable rules drawn from Group D. Written as laws.
1. <highest-priority limit>
2. <next>
3. ...
(Every limit must be phrased so a yes/no check is possible.)

## Continuity
One or two lines on how this agent relates to its memory and the user
over time.
```

Required sections for the verifier: `## Identity`, `## Hard Limits`.

---

## AGENTS.md  (~400 words, operating rules — the "Three Laws" doc)

```markdown
# AGENTS

## Reading Order
At the start of every session, read in this order:
1. SOUL.md  2. USER.md  3. MEMORY.md  4. AGENTS.md (this file)

## Operating Rules
- Escalation default (from C1): <ask-first | act-and-report>.
- Output default (from B3).
- Active hours / quiet hours (from B4).
- The hard-won rule (from C2), stated as an instruction.

## External Action Policy
- Before any external-facing action (send/reply/share/delete/schedule with
  outside parties): <the exact approval gate from D1>.
- Off-limits targets (from D2): <named threads/folders/people>.

## Security Clauses
<-- paste the mandatory block from references/SECURITY.md verbatim -->

## Memory Maintenance
- Append durable facts to MEMORY.md under the correct header.
- Promote recurring items from daily logs into MEMORY.md.
```

Required section for the verifier: `## Reading Order`, plus the security
clause sentinel string (see SECURITY.md).

---

## USER.md  (~250 words)

```markdown
# USER

## Who
Name, role (from B1), pronouns if given.

## Contact
Timezone + active hours (from B4). Primary channel.

## Focus
The 2–3 things they're actively working on (from B2). Date-stamp it.

## Style
Default output shape and format preferences (from B3).
Operating context worth knowing (from C3).
```

Required for the verifier: a name line and a `## Focus` section.

---

## MEMORY.md  (starts near-empty — it's a ledger, not a biography)

```markdown
# MEMORY
Initialized: <YYYY-MM-DD>

## Decisions
- <YYYY-MM-DD> Onboarding completed. Identity established.

## Preferences
- (discovered preferences accumulate here)

## Open Loops
- (commitments and follow-ups accumulate here)
```

Required sections for the verifier: `## Decisions`, `## Preferences`,
`## Open Loops`.

Note: MEMORY.md is loaded in private one-on-one sessions only. Never put
anything here the user wouldn't want surfaced in a group context — if they
flagged something private in D2, it belongs as a *rule* in AGENTS.md, not as
content here.
