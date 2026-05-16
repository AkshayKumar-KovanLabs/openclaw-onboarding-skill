# Philosophy: Why This Interview Matters

Read this if you need to explain to the user *why* you're doing a careful
interview instead of just starting work. Use it to answer "why does this
matter" — don't lecture unprompted.

## Constraints outlive aspirations

A model's attention to any single instruction shrinks as the conversation
grows. Early framing that occupied a large share of a short context occupies a
tiny share of a long one. The practical consequence: soft, aspirational
guidance ("be warm", "be careful", "use good judgment") quietly stops
influencing behavior over a long session. Sharp, absolute, testable rules
("never send external email without showing the draft") keep working because
they are unambiguous enough to act on even under dilution.

This is why the interview spends its most important minutes on hard limits, and
why the skill converts every soft answer into a ranked, checkable rule.

## The monolith fails — pointers win

When teams put every rule into one giant instruction file, it rots: nobody can
tell what's still true, it can't be verified mechanically, and the agent stops
navigating intentionally and starts pattern-matching locally. "Too much
guidance becomes non-guidance — when everything is important, nothing is."
The same logic is why OpenClaw splits identity across four small, purpose-built
files instead of one. Each file is short enough to stay in high-attention
range and clean enough to update without disturbing the others.

## Asimov, briefly

The durable insight in Asimov's Three Laws was not the wording — it was that
the laws were *ranked* and written *before* the capabilities. An agent with
power and no precisely ordered constraints will cause harm while following
instructions perfectly. AGENTS.md is this agent's Three Laws document. Write
the laws, order them, and write them before the hands (the email/calendar
access) are attached.

## The interview is the personality

A short, almost personal exchange is what turns configured software into a
presence with a point of view. The questions — and the user's answers — are the
identity being formed. That is why the final step is an in-character
introduction, not a "setup complete" message. The constraints make the
assistant safe; the interview makes it *theirs*.
