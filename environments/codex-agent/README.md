# Codex CLI Agent Environment

Set up and use OpenAI's Codex CLI as an AI coding agent for hackathon challenges.

## What is Codex CLI?

[Codex CLI](https://github.com/openai/codex) is OpenAI's command-line coding agent. It can:
- Read and understand your codebase
- Generate and edit code across files
- Execute shell commands (with approval)
- Work autonomously on multi-step tasks

## Installation

```bash
npm install -g @openai/codex
```

## Configuration

### API Key
Set your OpenAI API key:
```bash
# Windows (PowerShell)
$env:OPENAI_API_KEY = "sk-your-key-here"

# Mac/Linux
export OPENAI_API_KEY="sk-your-key-here"
```

### Approval Modes

Codex supports different autonomy levels:

| Mode | Description | Flag |
|------|-------------|------|
| **Suggest** | Shows changes, asks for approval | Default |
| **Auto-edit** | Applies file edits automatically, asks before commands | `--auto-edit` |
| **Full auto** | Runs everything (use with caution) | `--full-auto` |

## Quick Start

```bash
# Navigate to your challenge directory
cd challenges/01-copilot-cli-mastery

# Start Codex in interactive mode
codex

# Or give it a direct task
codex "Create an Express REST API with CRUD endpoints for a todo list"

# Auto-edit mode for faster iteration
codex --auto-edit "Add input validation to all API endpoints"
```

## Using with Hackathon Challenges

### Challenge 1 (CLI Mastery)
```bash
codex "Build a REST API with Express. Include: GET /items, POST /items, PUT /items/:id, DELETE /items/:id. Use TypeScript."
```

### Challenge 2 (Agent Builder)
```bash
codex "Review the .copilot/skills/ folder and create a new skill for automated API documentation"
```

### Any Challenge
```bash
# Explain existing code
codex "Explain the architecture of this project"

# Fix bugs
codex "Find and fix any bugs in src/"

# Add tests
codex "Write comprehensive tests for the API endpoints"
```

## Codex with SpecKit (Challenge 5)

If using `--ai-skills` mode, Codex treats SpecKit commands as skills:

```bash
# Initialize SpecKit for Codex
specify init --here --ai codex --ai-skills

# Then use skills like:
# $speckit-constitution
# $speckit-specify
# $speckit-plan
# $speckit-tasks
# $speckit-implement
```

## Tips

- Start with `suggest` mode to understand what Codex proposes before accepting
- Use `--auto-edit` once you're comfortable with its suggestions
- Codex works best with clear, specific instructions
- Break large tasks into smaller, focused requests
- Review generated code before moving to the next task
