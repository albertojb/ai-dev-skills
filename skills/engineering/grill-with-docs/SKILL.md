---
name: grill-with-docs
description: A relentless interview to sharpen a plan or design, which also creates docs (ADRs and glossary) as we go. Use when working in a working directory — it's stateful, retaining what it learns in CONTEXT.md and ADRs. The better of the two grill entry points whenever a repo is there to leave it in.
disable-model-invocation: true
---

# Grill With Docs

The same relentless interview as grilling and grill-me, but stateful — it leaves a paper trail.

## When to use

- You're in a working directory with a repo.
- You want the interview AND a durable record of what was decided.
- You're sharpening an idea that's going to become a build.

## What it produces

- `CONTEXT.md` — glossary of terms, decisions, and domain model, kept clean by the domain-modeling discipline.
- ADRs — architecture decision records for hard-to-reverse decisions.
- A settled concept, ready to hand to to-spec → to-tickets → implement.

## How it works

1. Read what you have.
2. Identify the open decisions — the frontier.
3. One decision at a time: question, recommended answer, your call.
4. Record each decision in CONTEXT.md. Promote hard-to-reverse ones to ADRs.
5. Sharpen the domain language as you go — challenge fuzzy terms, resolve overloaded words.
6. Stop when the concept is stable.

## The paper trail

Every decision gets written down. Not as a transcript — as a clean record: what was decided, why, and what the alternatives were. This is what makes grill-with-docs strictly better than grill-me when a repo is available — the same interview, plus something future you (and future agents) can read.

## Boundaries

Stateful. Writes to the working directory. Requires a repo. If there's no working directory, use grill-me.
