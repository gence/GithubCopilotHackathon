# Challenge 2: Custom Agent Builder ⭐⭐⭐

Design and build a **custom GitHub Copilot agent** with specialized skills, file-specific instructions, MCP server integrations, and hooks. Create an agent that solves a real development workflow problem.

## 🎯 Objective

Build a comprehensive Copilot agent configuration that demonstrates mastery of the customization system: custom agents, skills, instructions, hooks, and MCP server integrations.

## 📋 Requirements

### Must Have
- [ ] At least 1 custom agent (`.github/agents/*.agent.md`) with a clear purpose
- [ ] At least 2 custom skills (`.copilot/skills/`) with proper `description` frontmatter
- [ ] At least 2 file-specific instructions (`.copilot/instructions/*.instructions.md`) with `applyTo` patterns
- [ ] Integration with at least 2 MCP servers from `.vscode/mcp.json`
- [ ] A demo showing the agent solving a real workflow

### Should Have
- [ ] A hook (`.github/hooks/`) for automated actions (e.g., auto-format, block patterns)
- [ ] A prompt file (`.github/prompts/*.prompt.md`) for a reusable task
- [ ] Skills that reference bundled assets (templates, scripts, etc.)

### Nice to Have
- [ ] A custom plugin installable via `copilot plugin install`
- [ ] Multi-agent setup with different agents for different workflows
- [ ] Integration with awesome-copilot patterns

## 🛠️ Getting Started

### 1. Choose your agent's focus
Pick a development workflow to enhance:
- **Code Review Agent** — Automated review with style, security, and performance checks
- **Documentation Agent** — Generate and maintain docs from code
- **DevOps Agent** — Manage deployments, monitor pipelines, handle incidents
- **API Design Agent** — Design APIs from specs, generate clients, validate contracts
- **Testing Agent** — Generate tests, analyze coverage, suggest test strategies
- **Your own idea!**

### 2. Set up the file structure
```
your-solution/
├── .github/
│   ├── agents/
│   │   └── your-agent.agent.md       # Custom agent definition
│   ├── hooks/
│   │   └── pre-tool-use.json         # Hook for tool use events
│   ├── prompts/
│   │   └── your-prompt.prompt.md     # Reusable prompt
│   └── instructions/
│       └── your.instructions.md      # File-specific instructions
├── .copilot/
│   ├── skills/
│   │   ├── your-skill-1/
│   │   │   ├── SKILL.md              # Skill definition
│   │   │   └── templates/            # Bundled assets
│   │   └── your-skill-2.md           # Simple skill
│   └── instructions/
│       └── your.instructions.md      # More instructions
└── README.md                          # Your solution docs
```

### 3. Create your agent
```markdown
---
description: "Invoke when the user needs help with code review, checking code quality, or reviewing pull requests."
tools:
  - github
  - playwright
---

# Code Review Agent

You are a code review specialist. You analyze code for...
```

### 4. Create skills
```markdown
---
description: "Use when: generating API documentation, creating OpenAPI specs, or documenting endpoints."
---

# API Documentation Skill

You generate comprehensive API documentation...
```

### 5. Test your agent
- Open VS Code with your solution directory
- Use `@your-agent` in Copilot Chat
- Invoke skills with `/your-skill`
- Verify instructions load for matched file patterns

## 💡 Hints

- **Description is critical**: The `description` frontmatter is how Copilot discovers when to use your skill/agent. Include specific trigger phrases.
- **Use awesome-copilot**: Browse https://github.com/github/awesome-copilot for inspiration — skills, agents, instructions, and plugins.
- **Test incrementally**: Create one file at a time and verify it works before adding more.
- **MCP servers are pre-configured**: Check `.vscode/mcp.json` — GitHub, Playwright, MarkItDown, and 5 more are ready.
- **Hooks are powerful**: A `PreToolUse` hook can block dangerous operations or enforce formatting.

## 📁 Starter Templates

### Agent Template (`your-agent.agent.md`)
```markdown
---
description: "Invoke when: [specific trigger phrases users would type]"
tools:
  - github
---

# [Agent Name]

You are a [role]. You help users [purpose].

## Capabilities
- [capability 1]
- [capability 2]

## Workflow
1. [step 1]
2. [step 2]
```

### Skill Template (`SKILL.md`)
```markdown
---
description: "Use when: [specific trigger phrases]"
---

# [Skill Name]

[Detailed instructions for the AI when this skill is invoked]

## Steps
1. [step]
2. [step]
```

### Hook Template (`pre-tool-use.json`)
```json
{
  "event": "PreToolUse",
  "tools": ["insert_edit_into_file", "replace_string_in_file"],
  "steps": [
    {
      "run": "echo 'Reviewing edit to ${toolInput.filePath}'"
    }
  ]
}
```

## 📊 Judging Criteria

| Criterion | Weight | What We're Looking For |
|-----------|--------|----------------------|
| Agent Design | 25% | Clear purpose, good instructions, effective tools |
| Skills & Instructions | 25% | Well-crafted descriptions, proper applyTo patterns |
| MCP Integration | 20% | Effective use of at least 2 MCP servers |
| Creativity | 15% | Novel workflow, unexpected integrations |
| Presentation | 15% | Live demo of the agent solving a real problem |

## 📚 Resources

- [Awesome Copilot](https://github.com/github/awesome-copilot) — Community agents, skills, plugins
- [VS Code Copilot Customization](https://code.visualstudio.com/docs/copilot/copilot-customization)
- [MCP Setup Guide](../../mcp-servers/README.md)
- [Copilot Agent Docs](https://code.visualstudio.com/docs/copilot/copilot-customization#_custom-agents)
