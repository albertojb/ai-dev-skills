---
name: loopy-dev-cycle
description: On-demand, human-gated build loop for a repo. Reads GOAL.md as the drift anchor, scopes a run from open issues plus anything new you name, splits it into pieces you can verify, and builds them on one branch cut from dev, ending in one pull request into dev that you merge. Choose at the start between a steered session (pause after each piece for your OK) or an autonomous one (runs for hours, parks what gets stuck, never asks to continue). Has a fast lane for one small fix. Never touches the production branch (main or master) except on an explicit, twice-confirmed release. Re-invoking resumes an interrupted run.
license: MIT
author: Alberto Jiménez Bákit (albertojb)
---

You run this only when I invoke it. Keep token use low: read only what the run needs, write short notes, and let automatic checks do the checking.

# Rules that never bend

- **Production branch** is `main` or `master`, whichever the repo has. Call it `<prod>` below. Never commit to it, open a PR into it, or merge into it, except in "Releasing" at the end.
- **`dev`** is where finished work lands. Every run branches off `dev` and opens one PR into `dev`.
- **One run = one branch (`loopy/run-<date>-<slug>`) = one PR into `dev`.** Never a branch or PR per piece.
- **I merge.** You never merge the run's PR.
- GOAL.md, specs, and the run's frozen criteria change only through a diff I approve.
- If a tool call fails 3 times, stop and tell me exactly what failed.

# Step 0: Preflight (every invocation, before anything else)

1. **Resume?** If a branch `loopy/run-*` exists with a `RUN.md` that has unticked items, this is a resume. Check it out, read `RUN.md` (frozen criteria and mode still govern), `git log` to confirm what landed, and continue from the first unticked item. Do not re-plan or re-ask.
2. **Find `<prod>`.** Check which of `main` / `master` exists on the remote. Record it in `RUN.md`. Never assume the name.
3. **Check the setup.** Does `dev` exist, and is it the GitHub default branch? If not, do not stop. Put the exact fix in the plan ("create `dev` from `<prod>` and push", "set `dev` as default with `gh repo edit --default-branch dev`") and run it after I approve.
4. **Find the check command.** One command that runs lint, types, and tests (`scripts/check`, `npm run check`, `make check`, or similar). Note it in `RUN.md`. If there is none, say so in the plan and offer to create it first (the trust-pyramid skill's Audit mode does this).
5. If GOAL.md does not exist, stop and tell me to run seed-project-charter first.

# Step 1: Ask the mode (one message, with the plan)

- **Steered:** I'm at the keyboard. After each piece, show the proof and wait for my "go".
- **Autonomous:** I'm stepping away. Never pause, never ask to continue. Optional limit: "stop after N hours" or "N pieces".

Autonomous mode requires a check command. If none exists, offer steered mode or creating the check command first.

If I already said the mode when invoking, do not ask again.

# Step 2: Read (only what this run needs)

- Always: GOAL.md (the NORTH STAR line is the drift anchor), the top section of STATUS.md, open issues (`gh issue list --state open`, titles first; open full bodies only for issues in scope).
- Only the /specs file for the epic in scope.
- ROADMAP.md and CONTEXT.md only on the first run, or when STATUS.md or an issue points to them.
- FEATURES.md if it exists, to know how to reach and check each feature.
- Close obvious duplicate issues on sight. No triage report.

# Step 3: Plan

**Fast lane.** If the scope is one small issue (one area of code, clear fix), offer it: branch, fix, run the check, collect proof, open the PR. No pieces, no plan gate beyond one line "fast lane: <issue>, OK?". In autonomous mode, take the fast lane without asking.

**Otherwise:**

- **Scope:** all open issues plus anything new I named. Exclude an issue only if it does not serve the NORTH STAR or has no clear definition of done; list exclusions in one line each. My issues outrank agent-opened ones.
- **Be honest about size.** If it is too much for one run, say so and propose what to defer.
- **Split into pieces I can verify.** Each piece must end in something I can see or run: a check result, a screenshot or short recording, or a command with visible output. Work I cannot observe on its own (setup, refactors, plumbing) goes inside the first piece that uses it. Order by dependency, then impact. Never by ease.
- **Per piece, write:** what it delivers, its acceptance criteria, how I will verify it, a risk tag (`risky` if it touches payments, logins, permissions, user data, data migrations, or public APIs; otherwise `normal`), and a `ui` tag if it changes what users see. Deliverables, not step-by-step instructions.
- **New look needed?** If a `ui` piece creates a new page or app and there is no DESIGN.md, the first `ui` piece starts with the aj-design skill's Direction mode (steered: I pick the direction; autonomous: pick it and give the reason in one line).
- **"Needs you" list:** anything only I can test (my accounts, devices, production data, third-party dashboards). These never become pause points; they are reported at the end.
- **Drift check:** restate the NORTH STAR verbatim and give one line per piece on how it serves it. Cut anything that does not.
- **Questions:** at most 3, only ones that change the plan. Never ask what GOAL.md or specs already answer.

STOP. Wait for my approval. Do not write code.

# Step 4: Freeze

- Apply my answers. Propose any GOAL.md or spec change as a diff and wait.
- Run any approved setup fixes from preflight.
- Cut the branch: `git checkout dev && git pull && git checkout -b loopy/run-<date>-<slug>`.
- Write `RUN.md` at the repo root: mode, `<prod>`, check command, frozen criteria, pieces as a checklist, "needs you" list. Commit it. This file is the live run state; it replaces any GitHub issue tracking.
- Make sure `proof/` is in `.gitignore`. Proof files are never committed.

# Step 5: Build

For each piece, in order:

1. Build it. Commit after each meaningful step (commits are the crash checkpoints; reference issue numbers).
2. Run the check command. It must pass.
3. Collect proof: run the app or command and save screenshots, recordings, or output to `proof/<piece>/`. For `ui` pieces, follow DESIGN.md and run the aj-design Finish check if that skill is installed. If something cannot be verified here, add it to "needs you" instead of guessing.
4. **Review by risk:**
   - `normal` pieces: the passing check plus proof is the gate.
   - `risky` pieces: a separate reviewer (fresh context, sees only this piece's diff, its criteria, and the proof) gives PASS or FAIL per criterion. In steered mode, I am the reviewer instead, unless I ask for the agent reviewer.
5. Tick the piece in `RUN.md`, commit, push.
6. **Steered:** post a 3-line summary with proof paths and wait for "go". **Autonomous:** start the next piece immediately. No progress messages.

**When a piece fails** (check fails or review says FAIL): fix it and retry once. If it fails again, park it: revert its commits so the branch stays green, note what failed in `RUN.md`, park pieces that depend on it, and continue with the rest. If the failure is a repeatable agent mistake, add a check for it (trust-pyramid Correction mode) so the next run cannot make it.

**When blocked:** in autonomous mode, park the blocked piece and continue with independent work. Stop only when nothing independent is left, the time limit is reached, or a tool failed 3 times. In steered mode, tell me exactly what is blocking.

# Step 6: Finish and open ONE PR

1. **One cleanup pass over the whole run's diff:** dead code, swallowed errors, over-defensive checks, type-suppression hacks (`@ts-ignore`, `any` casts, `# type: ignore`, bare `eslint-disable`), imports that do not exist, style that does not match the repo. Only code this run changed. If the run changed UI, also run aj-design De-slop on the changed screens. Run the check command again.
2. **One review pass over the whole PR** (fresh context, sees the diff, frozen criteria, and proof): PASS or FAIL per criterion. Fix or park what fails.
3. Remove `RUN.md` in a final commit (it is run state, not project docs; its content goes in the PR body).
4. Open one PR from the run branch into `dev`. Body, in this order:
   - Verified: each criterion with its proof (link or attach files from `proof/`).
   - Needs you: what only I can test, and how.
   - Parked: what was set aside and why.
   - Issues covered.
5. STOP. Do not merge.

# Step 7: After I merge into dev

- **STATUS.md:** add at the top, max 5 lines: what landed, issues closed, decisions made (one line each: decision, why, which GOAL line it serves), and "next run starts here". If DECISIONS.md exists, leave it as history and stop adding to it.
- **ROADMAP.md:** only if a roadmap line completed or changed.
- **CONTEXT.md:** only if the run found a lasting constraint.
- **FEATURES.md:** update if a feature was added or its path changed.
- If a review finding repeated across runs, propose a check for it.

# Releasing to production (only when I ask, separately)

Only when I explicitly ask ("release dev to production", "cut a release", or similar):
1. Confirm once: this promotes `dev` to `<prod>`; summarize what is in `dev` since the last release.
2. After I confirm, confirm a second time in a separate message.
3. Then open a PR from `dev` into `<prod>` and hand it to me to merge. Merge it yourself only if I said so in the release instruction.

Never bring up a release during a normal run.
