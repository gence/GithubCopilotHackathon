# Claude Code Agent Environment

Set up and use Anthropic's Claude Code CLI as an AI coding agent for hackathon challenges.

## What is Claude Code?

[Claude Code](https://docs.anthropic.com/en/docs/claude-code) is Anthropic's agentic coding tool. It can:
- Understand entire codebases through context analysis
- Edit files, create new files, and refactor code
- Run terminal commands and interpret output
- Use MCP servers for external tool integration
- Work autonomously on complex multi-file tasks

## Installation

```bash
npm install -g @anthropic-ai/claude-code
```

## Configuration

### API Key
```bash
# Windows (PowerShell)
$env:ANTHROPIC_API_KEY = "sk-ant-your-key-here"

# Mac/Linux
export ANTHROPIC_API_KEY="sk-ant-your-key-here"
```

### Project Configuration

This hackathon repo includes a `CLAUDE.md` at the root, which Claude Code reads automatically for project context. It also includes `.claude/settings.json` with MCP server configurations.

## Quick Start

```bash
# Navigate to your challenge directory
cd challenges/02-custom-agent-builder

# Start Claude Code interactively
claude

# Or give it a direct task
claude "Create a custom Copilot skill that helps developers write API documentation"

# Continue a conversation
claude --continue
```

## Key Features for the Hackathon

### Multi-file Editing
Claude Code excels at coordinated changes across many files:
```bash
claude "Refactor the Express app to use a clean architecture pattern with separate routes, controllers, and services"
```

### MCP Integration
Claude Code uses MCP servers defined in `.claude/settings.json`:
```bash
claude "Use the GitHub MCP server to list open issues in this repository"
claude "Use Playwright to test the login flow of our web app"
```

### Planning Mode
Ask Claude to plan before implementing:
```bash
claude "Plan the architecture for a Copilot Extension that manages GitHub issues. Don't implement yet, just create the plan."
```

## Using with Hackathon Challenges

### Challenge 2 (Agent Builder)
```bash
claude "Create a comprehensive Copilot agent configuration with skills for code review, documentation generation, and security auditing. Use MCP servers for GitHub and Playwright integration."
```

### Challenge 3 (SDK App)
```bash
claude "Build a Copilot Extension server using the @copilot-extensions/preview-sdk package. Implement streaming responses and a tool that queries the GitHub API."
```

### Challenge 5 (SpecKit)
Claude Code has native SpecKit support:
```bash
# Initialize SpecKit for Claude
specify init --here --ai claude

# Then use slash commands in Claude:
# /speckit.constitution
# /speckit.specify
# /speckit.plan
# /speckit.tasks
# /speckit.implement
```

## Claude Code Settings

The `.claude/settings.json` in this repo configures:
- **Permissions**: Read, Write, Edit, Bash access
- **MCP Servers**: GitHub, Playwright, MarkItDown

## Tips

- Claude Code reads `CLAUDE.md` automatically — it already knows this is a hackathon
- Use `/clear` to reset context if Claude gets confused
- Claude Code handles large codebases well — don't hesitate to ask about project-wide patterns
- The `--continue` flag resumes your last conversation
- Ask Claude to explain its reasoning: "Why did you choose this approach?"
