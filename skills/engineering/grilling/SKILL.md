---
name: grilling
description: The interview primitive. Rounds, the frontier, facts are the agent's job and decisions are yours. Model-invoked — the agent reaches for it when a plan or design has gaps. The reusable loop behind grill-me and grill-with-docs. Use directly when you want the interview with no wrapper around it.
disable-model-invocation: false
---

# Grilling

A technique for developing a design concept with an agent: the agent interviews the user Socratically, one decision at a time, proposing a recommended answer for each. Slows the rush to a finished plan — no handoff artifact is written until the concept stabilises.

The technique exists because agents fill gaps silently.

Asked to write a spec from a two-line prompt, the agent doesn't stop at the decisions you haven't made — it picks defaults and writes them in. The result looks complete, and the guesses are indistinguishable from the choices, so you discover them late: at review, or when the built feature handles an edge case in a way you never chose.

Grilling inverts this — instead of guessing, the agent has to ask.

It's a human-in-the-loop technique: your answers are the input. When a question can't be answered in conversation — you'd have to see the thing — switch to prototyping.

## How to grill

1. Read what you have (a prompt, a rough idea, a thread of conversation).
2. Identify the decisions that need to be made — the unknowns, the branching points, the trade-offs.
3. One decision at a time: state the question, propose a recommended answer, wait for the user.
4. Record each decision. Don't move to the next until the current one is settled.
5. Stop when the concept is stable — no open decisions remain. Then write the artifact.

## The frontier

The frontier is the set of decisions still open. At each round, work the highest-impact open question first. Don't skip ahead to the easy ones just because they're easy.

## Facts vs decisions

- **Facts** are the agent's job: research, read the code, check the constraints. Do this before asking the user.
- **Decisions** are the user's job: trade-offs, preferences, what to build, what to leave out. Ask the user.

Don't ask the user to do the agent's job. Don't decide the user's decisions yourself.

## When to stop

Stop when:
- Every decision on the frontier is settled.
- The artifact (spec, plan, design) would not change if you grilled another round.

If a question can't be answered in conversation — you'd have to see the thing, run it, feel it — switch to prototyping. Build the throwaway thing, learn from it, fold the answer back.

## Usage

"Grill it first — make it ask you about partial cancels, refunds, and timing before it commits anything to the doc. Cheaper to resolve in conversation than in code."

"It went straight to writing the spec and got the cancellation logic wrong."

## Boundaries

Grilling is a model-invoked skill. The agent reaches for it when a request is underspecified. It does not run on a schedule and does not self-start. The user can also invoke it directly via the wrapper skills (grill-me, grill-with-docs).
