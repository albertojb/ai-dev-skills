# AI Dev Skills

Agent skills for building a product with AI agents when you are the only person on it. You decide what to build and you approve what ships; the agent does the rest. Works with Claude Code, GitHub Copilot CLI, Zo Computer, and any agent that reads `SKILL.md` files.

## What they do

- **seed-project-charter** (run once, at the start): interviews you to pin down the goal, the main decision the project drives, and one number that shows it is working (for example, first paying customer). Writes `GOAL.md`, a draft `ROADMAP.md`, the first `/specs`, a one-command check, and sets up the `dev` branch.
- **loopy-dev-cycle** (run whenever you want work done): reads `GOAL.md`, picks up open issues plus anything new you name, and splits the work into pieces you can check yourself (each one ends in a screenshot, recording, or visible result). You choose how it runs:
  - **Steered:** you are at the keyboard. It shows proof after each piece and waits for your OK.
  - **Autonomous:** you step away for hours. It never stops to ask, sets aside anything that gets stuck, and keeps going.
  - **Fast lane:** for one small fix, it skips the planning step.

  Every run ends in one pull request into `dev`, with a "needs you" list of things only you can test. You merge it. It never touches your live branch (`main` or `master`) unless you ask for a release, and then it confirms twice.
- **aj-design** (run when building or reviewing any UI): removes AI design slop (eyebrow labels, chip clutter, mixed fonts, gradient text, glow, card grids, emoji icons) and keeps the page beautiful. Three modes: Direction (pick a look from real references: three options, then three variants, then a live tweak panel), De-slop (fix an existing page), and Finish check (before shipping). Comes with a script that catches the common slop automatically.
- **skills/engineering/** (grilling suite by Matt Pocock): copies of interview skills that stress-test a plan before building. Install them from [mattpocock/skills](https://github.com/mattpocock/skills) instead, so you get his updates.

## How they fit with trust-pyramid

[trust-pyramid](https://github.com/albertojb/trust-pyramid) is a separate skill, based on Lauren Tan's (poteto) talk "All Code Is Slop (Except Mine)". Its idea: when the AI makes a mistake, turn the fix into an automatic check instead of another written instruction.

The three skills work together like this:

1. **Kickoff.** `seed-project-charter` sets the goal and the success number, and creates one "check everything" command. If trust-pyramid is installed, its Audit mode sets that command up.
2. **Building.** `loopy-dev-cycle` runs that command after every piece and collects proof. The automatic checks do most of the reviewing, so a second AI reviewer is only used for risky work (payments, logins, user data). This keeps runs cheap.
3. **Learning.** When the AI repeats a mistake, trust-pyramid's Correction mode adds a check for it, so the next run cannot make it again.
4. **Design.** For anything users see, loopy uses aj-design: Direction mode for a new look, a Finish check on each UI piece, and its design guards inside the check command.
5. **Stepping away.** Autonomous mode only runs when the check command exists, because nothing else would catch mistakes while you are gone.

Without trust-pyramid, loopy still works. It just needs some check command, which the kickoff creates.

## Files these skills keep in your repo

| File | What it is | Who writes it |
|---|---|---|
| `GOAL.md` | Goal, main decision, success number. Changes only with your OK. | kickoff |
| `ROADMAP.md` | Ordered list of big pieces of work. | kickoff, updated when it changes |
| `/specs` | What "done" means for the current piece of work. | kickoff, then per epic |
| `STATUS.md` | Short log: what landed, decisions, where the next run starts. | loopy, after each merge |
| `FEATURES.md` | Each feature, how to reach it, what correct looks like. | kickoff, loopy |
| `DESIGN.md` | The chosen look in 30 lines max: fonts, colors, radius, spacing, guardrails. | aj-design |
| `RUN.md` | Live state of a run in progress (lets it resume after a crash). Removed before the PR. | loopy |
| `proof/` | Screenshots and outputs. Never committed. | loopy |

## Install

**Any agent, one command** (needs Node):

```
npx skills add albertojb/ai-dev-skills --skill loopy-dev-cycle --skill seed-project-charter --skill aj-design
npx skills add albertojb/trust-pyramid
```

Update later with `npx skills update`. Or copy the folders by hand:

**Claude Code:** copy each folder into `.claude/skills/` (per project) or `~/.claude/skills/` (global). Invoke with `/seed-project-charter`, `/loopy-dev-cycle`, and `/aj-design`.

**GitHub Copilot CLI:** copy each folder into `~/.copilot/skills/` (personal, all projects; on Windows `%USERPROFILE%\.copilot\skills\`) or `.github/skills/` (one repo). In a session, run `/skills reload`, then `/skills list` to confirm.

**Windows notes:** the check scripts (`design-guards.sh`, trust-pyramid's `guards.sh`) are bash scripts. Run them with Git Bash, which comes with Git for Windows. They also need ripgrep (`rg`). Loopy uses the `gh` CLI, logged in to the account that owns the repo.

**Zo Computer:** copy each folder into `Skills/`.

**Other agents:** paste the `SKILL.md` into your agent's instructions, or point to it from `AGENTS.md`.

## License

The skills here (`seed-project-charter`, `loopy-dev-cycle`, `aj-design`) are released under the MIT License, attribution preserved. See `LICENSE`. The grilling suite in `skills/engineering/` keeps its original author's license.

## Credits

- The cleanup checklist in `loopy-dev-cycle` was adapted from `code-degunker`, a code-review skill from Zo Computer Skills (https://www.zo.computer/skills/code-degunker). It is self-contained; no separate install needed.
- The trust-pyramid pairing follows Lauren Tan's ([@poteto](https://github.com/poteto)) talk "All Code Is Slop (Except Mine)": https://www.youtube.com/watch?v=O_zcc6Xl12g
- `aj-design` is rewritten from: impeccable by Paul Bakaus (https://github.com/pbakaus/impeccable, Apache 2.0); Chase AI's "Turn Claude Into A Design GENIUS In 3 Simple Steps" (https://www.youtube.com/watch?v=7FU98O0JLHs); Griffin Wooldridge's "UI Libraries for Claude Code (Ban the AI Look)" (https://www.youtube.com/watch?v=zsCGS-Yzjnw); and Emil Kowalski's skills (https://github.com/emilkowalski/skills, MIT). No text copied.
- The grilling suite is by Matt Pocock (https://github.com/mattpocock/skills).

## Notes

- `GOAL.md` is read-only to the build loop. It changes only through a diff you approve.
- You merge every pull request. Turn on branch protection for your live branch in GitHub settings so this is enforced, not just promised.
