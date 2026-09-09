---
name: grill-me
description: Get relentlessly interviewed about a plan or design until every branch of the decision tree is resolved. Stateless — saves nothing locally, builds no CONTEXT.md. Use when you are NOT working in a working directory (sharpening a plan, a design, a piece of writing, anything with no repo under it). If you are in a working directory, use grill-with-docs instead.
disable-model-invocation: true
---

# Grill Me

The same relentless interview as grilling, but stateless. Use this when there's no repo to leave a paper trail in.

## When to use

- Sharpening a plan you're about to hand to an agent.
- Stress-testing a design before you commit to it.
- Working out what you actually want before asking an agent to build it.
- Anything with no repo under it.

## When NOT to use

- You're in a working directory with a repo. Use `grill-with-docs` instead — same interview, but it leaves a paper trail in `CONTEXT.md` and ADRs.
- The question needs a runnable answer (state, business logic, a UI you have to see). Switch to prototyping instead.

## How it works

1. The agent reads what you have — a prompt, a rough idea, a thread.
2. It identifies the open decisions.
3. One decision at a time: question, recommended answer, your call.
4. Record each decision as you go.
5. Stop when the concept is stable.

## What you get

A settled concept. Not a document — you can ask the agent to write one after, but the output of grill-me is clarity, not a file.

## Boundaries

Stateless. No files written. No context persisted. If you want the paper trail, use grill-with-docs.
