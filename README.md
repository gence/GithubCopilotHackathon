# 🚀 GitHub Copilot Hackathon

Welcome to the **GitHub Copilot Hackathon** — a 1-day, hands-on event exploring the latest features of GitHub Copilot including CLI, SDK, Planning Mode, Codex/Claude Code agents, MCP servers, and team-based AI development.

## 🎯 Quick Start

1. **Check prerequisites**: See [docs/PREREQUISITES.md](docs/PREREQUISITES.md) for required tools and accounts
2. **Run setup**: Execute `scripts/setup.ps1` (Windows) or `scripts/setup.sh` (Mac/Linux)
3. **Review the agenda**: See [docs/AGENDA.md](docs/AGENDA.md)
4. **Pick a challenge**: Browse [docs/CHALLENGES.md](docs/CHALLENGES.md) and choose one with your team

## 📁 Repository Structure

```
GithubHackathon/
├── .copilot/              # Copilot skills & instructions
│   ├── skills/            # On-demand Copilot skills
│   └── instructions/      # Language-specific coding conventions
├── .github/               # GitHub Copilot repo-level config
│   └── copilot-instructions.md
├── .claude/               # Claude Code agent config
├── .vscode/               # VS Code workspace settings & MCP servers
│   └── mcp.json           # Pre-configured MCP servers (8 total)
├── docs/                  # Hackathon documentation
│   ├── AGENDA.md          # Full-day schedule
│   ├── PREREQUISITES.md   # Setup requirements
│   └── CHALLENGES.md      # Challenge overview
├── challenges/            # 5 hackathon challenges
│   ├── 01-copilot-cli-mastery/
│   ├── 02-custom-agent-builder/
│   ├── 03-copilot-sdk-app/
│   ├── 04-squad-team-orchestration/
│   └── 05-speckit-driven-development/
├── environments/          # Pre-configured environments
│   ├── copilot-cli/       # CLI walkthrough & exercises
│   ├── copilot-sdk/       # SDK starter project (Express server)
│   ├── codex-agent/       # Codex CLI setup
│   └── claude-agent/      # Claude Code setup
├── mcp-servers/           # MCP server documentation & setup
├── scripts/               # Automated setup scripts
├── CLAUDE.md              # Claude Code project config
└── README.md              # This file
```

## 🧰 What's Included

### Environments
- **Copilot CLI** — Walkthrough of `explain`, `suggest`, `ask`, and planning mode
- **Copilot SDK** — Standalone Express server template for building Copilot Extensions
- **Codex Agent** — OpenAI Codex CLI agent configuration and workflows
- **Claude Code Agent** — Anthropic Claude Code CLI agent configuration

### Pre-configured MCP Servers (8)
All configured in `.vscode/mcp.json` — ready to use in VS Code:

| Server | Purpose |
|--------|---------|
| GitHub | Repository operations, issues, PRs |
| Azure | Azure resource management |
| Playwright | Browser automation and testing |
| MarkItDown | Document conversion to Markdown |
| Learn | Microsoft Learn documentation |
| Work IQ | Workforce intelligence |
| Jira (on-prem) | Jira Server integration |
| Azure DevOps Server (on-prem) | ADO Server integration |

### Copilot Customization
- **Skills** — `hackathon-helper`, `code-reviewer`, `mcp-setup-guide`
- **Instructions** — TypeScript, Python, C# coding conventions
- **Agent configs** — `.github/copilot-instructions.md`, `CLAUDE.md`

### Team & Spec-Based AI Development
- **[Squad](https://github.com/bradygaster/squad)** — Multi-agent orchestration with coordinated AI specialists
- **[SpecKit](https://github.com/github/spec-kit)** — Spec-Driven Development with the Specify CLI

## 📚 Resources

- [Awesome GitHub Copilot](https://github.com/github/awesome-copilot) — Community agents, skills, instructions, and plugins
- [GitHub Copilot Documentation](https://docs.github.com/copilot)
- [VS Code Copilot Customization](https://code.visualstudio.com/docs/copilot/copilot-customization)
- [Squad Repository](https://github.com/bradygaster/squad) — Multi-agent AI teams
- [SpecKit Repository](https://github.com/github/spec-kit) — Spec-Driven Development toolkit
- [How Squad Runs Coordinated AI Agents](https://github.blog/ai-and-ml/github-copilot/how-squad-runs-coordinated-ai-agents-inside-your-repository/)

## 🏆 Challenges

| # | Challenge | Difficulty | Focus Area |
|---|-----------|------------|------------|
| 1 | [Copilot CLI Mastery](challenges/01-copilot-cli-mastery/) | ⭐⭐ | CLI, Planning Mode |
| 2 | [Custom Agent Builder](challenges/02-custom-agent-builder/) | ⭐⭐⭐ | Skills, Instructions, MCP |
| 3 | [Copilot SDK App](challenges/03-copilot-sdk-app/) | ⭐⭐⭐ | SDK, Extensions, Tools |
| 4 | [Squad Team Orchestration](challenges/04-squad-team-orchestration/) | ⭐⭐⭐⭐ | Multi-Agent, Coordination |
| 5 | [SpecKit Spec-Driven Dev](challenges/05-speckit-driven-development/) | ⭐⭐⭐ | Spec-Driven, Full Lifecycle |

## 📋 License

This hackathon content is provided for educational purposes. See individual tool licenses for their respective terms.
