# GitHub Copilot Hackathon — Claude Code Configuration

This is a hackathon environment for exploring GitHub Copilot features including CLI, SDK, agents, planning mode, and MCP servers.

## Project Context

- This is a **hackathon starter kit**, not a production application
- Contains 5 challenges across different Copilot feature areas
- Multi-language: TypeScript/JavaScript, C#/.NET, Python
- Pre-configured MCP servers in `.vscode/mcp.json`
- Team-based AI dev with Squad and SpecKit

## Coding Guidelines

- Write clean, readable code with meaningful variable names
- Include brief comments for non-obvious logic
- Follow language-specific conventions in `.copilot/instructions/`
- Use TypeScript strict mode for TS projects
- Use type hints for Python projects
- Handle errors at system boundaries (user input, external APIs)

## MCP Servers Available

The following MCP servers are configured and available:
- **GitHub** — repo operations, issues, PRs
- **Azure** — Azure resource management
- **Playwright** — browser automation
- **MarkItDown** — document conversion
- **Learn** — Microsoft Learn docs
- **Work IQ** — workforce intelligence
- **Jira (on-prem)** — Jira Server (requires JIRA_URL)
- **Azure DevOps Server (on-prem)** — ADO Server (requires AZDO_URL)

## Key Directories

- `challenges/` — 5 hackathon challenges with instructions
- `environments/` — Pre-configured dev environments
- `mcp-servers/` — MCP server documentation
- `.copilot/skills/` — Copilot skills
- `.copilot/instructions/` — Language coding conventions

## When Helping Participants

- Guide them through challenge requirements step-by-step
- Suggest using MCP servers when relevant to their task
- Reference awesome-copilot (https://github.com/github/awesome-copilot) for examples
- Encourage using Copilot CLI planning mode for architecture decisions
- For Squad challenges, reference https://github.com/bradygaster/squad
- For SpecKit challenges, reference https://github.com/github/spec-kit
