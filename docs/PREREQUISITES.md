# ✅ Prerequisites

Everything you need to participate in the GitHub Copilot Hackathon.

## Required Software

### Core Tools

| Tool | Version | Installation | Verify |
|------|---------|-------------|--------|
| **VS Code** | Latest | [Download](https://code.visualstudio.com/) | `code --version` |
| **GitHub Copilot Extension** | Latest | VS Code Extensions Marketplace | Check Extensions panel |
| **GitHub Copilot Chat Extension** | Latest | VS Code Extensions Marketplace | Check Extensions panel |
| **Git** | 2.40+ | [Download](https://git-scm.com/downloads) | `git --version` |
| **GitHub CLI** | 2.40+ | [Download](https://cli.github.com/) | `gh --version` |
| **Node.js** | 20+ | [Download](https://nodejs.org/) | `node --version` |
| **Python** | 3.11+ | [Download](https://www.python.org/downloads/) | `python --version` |
| **.NET SDK** | 8.0+ | [Download](https://dotnet.microsoft.com/download) | `dotnet --version` |
| **Docker Desktop** | Latest | [Download](https://www.docker.com/products/docker-desktop/) | `docker --version` |

### GitHub Copilot CLI

```bash
# Install via GitHub CLI extension
gh extension install github/gh-copilot

# Verify
gh copilot --version
```

### Optional — Agent CLIs

These are needed for specific challenges:

| Tool | Challenges | Installation |
|------|-----------|-------------|
| **Claude Code CLI** | Challenge 2, 5 | `npm install -g @anthropic-ai/claude-code` |
| **Codex CLI** | Challenge 2 | `npm install -g @openai/codex` |
| **uv** (Python) | Challenge 5 (SpecKit) | `pip install uv` or [Download](https://docs.astral.sh/uv/) |
| **Squad CLI** | Challenge 4 | `npm install -g @bradygaster/squad-cli` |
| **Specify CLI** | Challenge 5 | `uv tool install specify-cli --from git+https://github.com/github/spec-kit.git` |

## Required Accounts & Tokens

### GitHub Account

You need a GitHub account with **GitHub Copilot access** (Enterprise, Business, or Pro plan).

```bash
# Authenticate GitHub CLI
gh auth login

# Verify Copilot access
gh copilot suggest "hello world in python"
```

### API Tokens

Create and store these tokens before the hackathon:

| Token | Purpose | How to Get |
|-------|---------|-----------|
| **GitHub PAT** | MCP GitHub server, SDK apps | [Create token](https://github.com/settings/tokens) — scopes: `repo`, `read:org` |
| **Jira Token** (optional) | Jira MCP server | Your Jira Server admin panel |
| **Azure DevOps PAT** (optional) | ADO MCP server | Your Azure DevOps Server → Personal Access Tokens |

Store tokens in a `.env` file (never commit this):

```bash
# .env (add to .gitignore!)
GITHUB_TOKEN=ghp_your_token_here
JIRA_URL=https://your-jira-server.example.com
JIRA_TOKEN=your_jira_token
AZDO_URL=https://your-ado-server.example.com
AZDO_PAT=your_ado_pat
```

## Automated Setup

Run the setup script to verify everything:

```powershell
# Windows
.\scripts\setup.ps1

# Mac/Linux
./scripts/setup.sh
```

The script will check all prerequisites and print a readiness report.

## Network Requirements

- Internet access for GitHub Copilot, npm/pip packages, and Docker images
- If behind a corporate proxy, ensure these domains are accessible:
  - `github.com`, `api.github.com`
  - `copilot-proxy.githubusercontent.com`
  - `registry.npmjs.org`
  - `pypi.org`
  - `mcr.microsoft.com` (for Docker images)

## Troubleshooting

### Copilot not responding in VS Code
1. Check you're signed in: `Ctrl+Shift+P` → "GitHub Copilot: Sign In"
2. Verify your license: `gh copilot status`
3. Check VS Code output: `Ctrl+Shift+U` → select "GitHub Copilot"

### Copilot CLI not found
```bash
gh extension install github/gh-copilot
gh extension upgrade gh-copilot
```

### MCP servers not showing in Copilot Chat
1. Ensure `.vscode/mcp.json` exists and is valid JSON
2. Reload VS Code: `Ctrl+Shift+P` → "Developer: Reload Window"
3. Check MCP server logs in the Output panel

### Docker issues
```bash
docker ps  # Should show no errors
docker pull mcr.microsoft.com/playwright:latest  # Test pull
```
