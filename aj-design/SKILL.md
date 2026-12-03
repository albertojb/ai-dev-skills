---
name: aj-design
description: Remove AI design slop from a user interface and keep it beautiful. Use when building a new page or app screen, when a UI looks generic or "AI-made", when reviewing UI an agent produced, or before shipping any UI change. Bans the usual tells (eyebrow labels, chip and badge clutter, mixed fonts, gradient text, glow, card grids, emoji icons), picks one direction from real references instead of one-shotting, and turns the bans into automatic checks. Built for solo builders. Short, cheap to run, works with any agent.
license: MIT
compatibility: Tool-agnostic. Needs read, edit, shell, and a way to screenshot a page (any headless browser). Works with Claude Code, Copilot CLI, Zo, or pasted into any agent's instructions.
metadata:
  author: albertojb
---

# AJ Design

Goal: the page looks like one person with taste made it for this product. Fewer elements, each one deliberate.

Pick the mode that fits. Run one at a time.

- **Direction:** new page or app, or a redesign. Find the look before building.
- **De-slop:** existing UI looks generic. Find the tells and fix them.
- **Finish check:** before shipping any UI change. Fast.

## The slop list (refuse these unless the brief asks for one by name)

Labels and clutter:
1. **Eyebrows.** Small uppercase label above a heading ("FEATURES", "WHY US"). Delete it. The heading does the job.
2. **Chip and badge clutter.** Pills used as decoration, tags on every card, "New" or "AI-powered" badges, a row of chips under a hero. Chips are only for things the user can filter, select, or for a real status. Max one row per view.
3. **Section numbers** (01 / 02 / 03) when the order means nothing.
4. **Stat bars and hero metrics** ("10x faster", "99.9%") with no real source.
5. **Two or more buttons of equal weight.** One primary action per view.

Type:
6. **Font mixing.** Max two families: one for headings, one for text. One family is often better. Monospace only for code, numbers in tables, or measurements, never as a "techy" costume.
7. **Default fonts by habit** (Inter, system sans, Arial Black as a display face) when nobody chose them.
8. **Gradient text.** Use weight or size for emphasis.

Surfaces:
9. **Purple-blue gradients, glows, blobs, glass blur** as decoration.
10. **Card grids of icon + heading + text** as the page structure. Nested cards, always wrong.
11. **Colored left borders** on cards or callouts.
12. **Emoji or unicode symbols as icons.** Use one icon library, one stroke weight.
13. **Default component-library look** (same radius, same gray, same font as every other AI app). Change radius, colors, and type so it looks like this product.

Motion and content:
14. **Everything animates.** One standout moment per page (an animated hero, or one interactive background). The rest is quiet.
15. **Placeholder copy** (lorem ipsum, "Streamline your workflow", fake testimonials). Use the product's real words.

## What makes it beautiful (the positive rules)

- **One focal point per screen.** One headline, one main button. Everything else is quieter.
- **Spacing does the grouping.** Tight inside a group, generous between groups, more space above a heading than below it.
- **Clear type scale.** Few sizes, obvious steps. Body text 16px or larger, lines 60 to 75 characters wide.
- **One accent color.** Neutrals carry the page; the accent marks what to click.
- **Real content and real states.** Real text, real data shapes, plus empty, loading, error, and hover states.
- **Contrast.** Text at least 4.5:1 against its background.
- **Use proven parts, then style them.** Do not hand-build what libraries already do well (see Libraries).

## Mode: Direction (new page or redesign)

Cast wide, then narrow. Do not one-shot.

1. **Brief, four things** (ask me for anything missing, max 3 questions):
   - **Aesthetic:** the family of look (editorial, quiet minimal, brutalist, warm product, and so on).
   - **References:** screenshots or live URLs I like. Match the feel, never copy content. If `design/references/` exists, use it.
   - **Intent:** what this is, for whom, and the one action they should take.
   - **Guardrails:** the slop list above, plus my own always and never rules.
2. **Three directions on one page.** Build three clearly different versions side by side (or five if I ask). Screenshot them. I pick one. In autonomous runs, pick the one that best fits intent and references, and say why in one line.
3. **Three variants of the winner**, varying layout only. I pick one.
4. **Tweak panel.** Add a small dev-only panel with live controls for heading font, sizes, accent color, radius, spacing, and motion. I tune by eye instead of asking for more full versions. Remove it before shipping, or keep it behind a dev flag.
5. **Write DESIGN.md**, max 30 lines: fonts, colors, radius, spacing scale, the one standout moment, the guardrails. This is the source of truth for later work. Keep it short; long design docs make every page look the same.

## Mode: De-slop (existing UI)

1. Screenshot the page (desktop and mobile).
2. Run `scripts/design-guards.sh` (copied from `references/design-guards.sh`; needs ripgrep) and look at the screenshot against the slop list. List every hit: element, rule number, fix.
3. Fix them in one batch. Remove before you add: most fixes are deletions.
4. Screenshot again. Show before and after side by side.
5. One check round only. If something still looks off, say what and stop; do not loop.

## Mode: Finish check (before shipping UI)

- Design guards pass.
- Screenshot desktop and mobile. Check: one focal point, nothing from the slop list, contrast, no text overflow, states present.
- Save screenshots to `proof/` (not committed).

## Libraries (use proven parts, style them as yours)

Name the library in the prompt so the agent uses it instead of hand-building.

| Need | Use | Why |
|---|---|---|
| Buttons, inputs, dialogs, menus, tabs | shadcn/ui, Base UI, or Radix | Keyboard, focus, and accessibility done right. Restyle radius, color, type. |
| Toasts | Sonner | Stacking and timing that hand-built toasts get wrong. |
| Mobile bottom drawers | Vaul | Real drag-to-close. |
| Command menu (Cmd+K) | cmdk | Keyboard navigation that works. |
| Animated numbers | NumberFlow | Prices and counts that tick instead of jump. |
| One standout effect | Magic UI, Aceternity, 21st.dev | Pick one effect for the whole page. |
| AI product screens | Beautiful UI | Streaming text, approval cards, diff views. |

Check `package.json` first. If the project already uses a library for that job, keep it. Install with the library's CLI or registry so the code lives in the project and can be edited.

## Make the bans automatic (pairs with trust-pyramid)

The slop list should not depend on anyone remembering it. Copy `references/design-guards.sh` to `scripts/design-guards.sh` and call it from the project's check command. When the agent repeats a design mistake the guards miss, add a pattern for it (trust-pyramid Correction mode).

## Going deeper

For heavy design work (live in-browser editing, motion design, full audits, design systems), use the `impeccable` skill if installed. AJ Design is the short version for everyday building.

## Credits

Built from these sources, rewritten in my words:
- **impeccable** by Paul Bakaus ([pbakaus/impeccable](https://github.com/pbakaus/impeccable), Apache 2.0): the slop-pattern idea, the eyebrow ban, one authored motion moment, bounded check rounds.
- **Chase AI**, "Turn Claude Into A Design GENIUS In 3 Simple Steps" (https://www.youtube.com/watch?v=7FU98O0JLHs): taste library, the four-part brief, wide-then-narrow (five, then three, then one), the tweak panel, short design docs.
- **Griffin Wooldridge**, "UI Libraries for Claude Code (Ban the AI Look)" (https://www.youtube.com/watch?v=zsCGS-Yzjnw): foundations, specialists and designed components, restyling the default library look, one standout per page, naming libraries in the prompt.
- **Emil Kowalski** ([emilkowalski/skills](https://github.com/emilkowalski/skills), MIT): author of Sonner, Vaul, and the pick-ui-library skill behind the library table.
