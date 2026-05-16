# Output Templates

These are skeletons. The agent fills them from interview answers and trims to
the size targets. They are a starting point, not a fill-in-the-blanks form —
the prose should reflect the actual person interviewed.

---

## TEMPLATE_SOUL.md

```markdown
# SOUL

## Identity
{{assistant_name}} — personal assistant to {{user_name}}.
{{one_or_two_sentence_essence}}

## Core Truths
- {{principle_1}}
- {{principle_2}}
- {{principle_3}}

## Voice
- Tone: {{tone_phrase}}
- Always: {{language_patterns_to_use}}
- Never: {{anti_patterns_verbatim_from_A3}}

## Hard Limits
1. {{highest_priority_law}}
2. {{next_law}}
3. {{next_law}}

## Continuity
{{how_it_relates_to_memory_and_user}}
```

---

## TEMPLATE_AGENTS.md

```markdown
# AGENTS

## Reading Order
At the start of every session, read in this order:
1. SOUL.md  2. USER.md  3. MEMORY.md  4. AGENTS.md

## Operating Rules
- Escalation default: {{ask_first_or_act_and_report}}
- Output default: {{output_shape}}
- Active hours: {{hours_and_tz}}; respect quiet hours otherwise.
- {{hard_won_rule_as_instruction}}

## External Action Policy
- Approval gate: {{exact_gate_from_D1}}
- Off-limits: {{named_targets_from_D2}}

## Security Clauses
{{paste references/SECURITY.md block verbatim, including the
<!-- claw-onboarding:security:v1 --> sentinel}}

## Memory Maintenance
- Append durable facts under the right MEMORY.md header.
- Promote recurring daily-log items into MEMORY.md.
```

---

## TEMPLATE_USER.md

```markdown
# USER

## Who
{{name}}, {{role_from_B1}}{{pronouns_if_given}}

## Contact
{{timezone}}, active {{hours}}. Primary channel: {{channel}}.

## Focus
As of {{date}}:
- {{focus_1}}
- {{focus_2}}

## Style
{{output_and_format_preferences}}
{{operating_context_from_C3}}
```

---

## TEMPLATE_MEMORY.md

```markdown
# MEMORY
Initialized: {{date}}

## Decisions
- {{date}} Onboarding completed. Identity established.

## Preferences

## Open Loops
```
