# Alberto's Hermes Skill Inventory
# Persisted: 2026-09-09
# Source of truth: albertojb/claude-skills + albertojb/ai-dev-skills on GitHub

## Installed in ~/.hermes/skills/ (Hermes app + CLI)

### Personal skills (GitHub-synced)
- **alberto-writing** — Alberto's personal writing style guide. ASD-STE100 conversation mode + WSJ editorial voice output mode. Syncs from albertojb/claude-skills once per session; embedded fallback rules included.
  - Source: https://github.com/albertojb/claude-skills/blob/main/alberto-writing/SKILL.md
  - Installed: 2026-09-09

- **cowork-loader** — Load Claude.ai data export (conversations, projects, memory, design chats) into a Hermes session from ~/Work/claude-backup (clone of albertojb/claude-backup).
  - Source: https://github.com/albertojb/claude-skills/blob/main/cowork-loader/SKILL.md
  - Installed: 2026-09-09

### Dev workflow skills (GitHub-synced)
- **loopy-dev-cycle** — Human-gated dev cycle. One run = one branch off dev = one PR into dev. Two gates: plan approval + merge. Never touches master.
  - Source: https://github.com/albertojb/ai-dev-skills/blob/dev/loopy-dev-cycle/SKILL.md
  - Installed: 2026-09-09

- **seed-project-charter** — One-time project kickoff. Interviews to define goal + core decision, writes GOAL.md + ROADMAP.md + /specs, sets up dev/master branch model for loopy.
  - Source: https://github.com/albertojb/ai-dev-skills/blob/dev/seed-project-charter/SKILL.md
  - Installed: 2026-09-09

## GitHub source repos (canonical)

- `albertojb/claude-skills` (private) — alberto-writing, cowork-loader, copilot, custom-instructions
- `albertojb/ai-dev-skills` (public) — loopy-dev-cycle, seed-project-charter

## MCP servers configured (awaiting Hermes restart)

- **aj-memory** — aj-mcp-memory-server-sail.zocomputer.io, Bearer token. 6 tools: add_memory, search_memory, list_memories, get_memory, update_memory, delete_memory.
- **github** — local Docker MCP server via gh auth token.
- **cloudflare** — remote mcp.cloudflare.com.

## Models configured (Hermes CLI + app)

- Default: glm-5.3-flash (Cheaper Inference, $0.0705/$0.235 per 1M tokens)
- 16 model aliases: cinfc1, gpt-5.6-luna (CINFC1/omniroute-sail), plus 14 Cheaper Inference models.
- Keys in ~/.hermes/.env: CINFC1_API_KEY, CHEAPER_INFERENCE_API_KEY, OMNIROUTE_API_KEY, AJ_MCP_TOKEN.

## To persist in aj-memory (after Hermes restart)

Run these once the MCP tools are loaded:
1. add_memory: "Hermes skill inventory: alberto-writing, cowork-loader, loopy-dev-cycle, seed-project-charter installed in ~/.hermes/skills/. GitHub sources: albertojb/claude-skills, albertojb/ai-dev-skills."
2. add_memory: "Hermes MCP servers: aj-memory (Bearer), github (Docker+gh), cloudflare (remote). All enabled."
3. add_memory: "Hermes models: default glm-5.3-flash, 16 aliases (CINFC1 + Cheaper Inference). Keys in ~/.hermes/.env."
